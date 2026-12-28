#!/usr/bin/env ruby
# frozen_string_literal: true

# Points every formula in Formula/ at the latest GitHub release of its project.
# The checksums come from the SHA256SUMS file of that release. Needs the `gh` command.
#
# Usage: scripts/update-formulae.rb [formula...]

require "json"
require "open3"

Encoding.default_external = Encoding::UTF_8

ROOT = File.expand_path("..", __dir__)
URL = %r{^\s*url "https://github\.com/(?<repo>[^/"]+/[^/"]+)/releases/download/(?<tag>[^/"]+)/(?<file>[^/"]+)"$}

def gh_api(*args)
  output, status = Open3.capture2("gh", "api", *args)
  abort "gh api #{args.join(" ")} failed" unless status.success?
  output
end

def latest_release(repo)
  release = JSON.parse(gh_api("repos/#{repo}/releases/latest"))
  sums = release["assets"].find { |asset| asset["name"].match?(/\ASHA256SUMS(\.txt)?\z/) }
  abort "#{repo} #{release["tag_name"]} has no SHA256SUMS file" unless sums

  text = gh_api("-H", "Accept: application/octet-stream", "repos/#{repo}/releases/assets/#{sums["id"]}")
  checksums = text.scan(/^(\h{64}) [ *](\S+)$/).to_h { |sha, file| [file, sha] }
  [release["tag_name"], checksums]
end

def update(path)
  name = File.basename(path, ".rb")
  old = File.read(path)
  first_url = old.match(URL) or abort "#{name}: no GitHub release URL"
  old_version = first_url[:tag][/\d.*/]
  tag, checksums = latest_release(first_url[:repo])

  # A tag is the version, with the same text before it in every release, such as "v".
  version = tag.delete_prefix(first_url[:tag].delete_suffix(old_version))
  abort "#{name}: the latest release has an unexpected tag, #{tag}" unless version.match?(/\A\d+(\.\d+)+\z/)
  if Gem::Version.new(version) < Gem::Version.new(old_version)
    puts "#{name}: the latest release is #{version}, older than #{old_version}. A withdrawn release?"
  end

  file = nil
  lines = old.lines.map do |line|
    if (url = line.match(URL))
      file = url[:file].sub(old_version, version)
      line.sub("/#{url[:tag]}/#{url[:file]}", "/#{tag}/#{file}")
    elsif line.match?(/^\s*sha256 "/)
      sha = checksums[file] or abort "#{name}: #{tag} has no checksum for #{file}"
      line.sub(/"\h*"/, %Q("#{sha}"))
    else
      line
    end
  end
  new = lines.join
  if version == old_version && new == old
    puts "#{name}: #{version} is up to date"
    return
  end

  revision = old[/^  revision (\d+)$/, 1].to_i
  new = new.sub(/^  revision \d+\n/, "")
  if version == old_version
    # The files of a release were replaced. A new revision makes `brew upgrade` install them.
    new = new.sub(/^  license .*\n/) { |license| "#{license}  revision #{revision + 1}\n" }
    puts "#{name}: #{version} was built again (revision #{revision + 1})"
  else
    puts "#{name}: #{old_version} -> #{version}"
  end
  File.write(path, new)
end

names = ARGV.empty? ? Dir["#{ROOT}/Formula/*.rb"].map { |path| File.basename(path, ".rb") }.sort : ARGV
names.each { |name| update("#{ROOT}/Formula/#{name}.rb") }
