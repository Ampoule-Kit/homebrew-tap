class Ampul < Formula
  desc "Portable, containerized developer environments, one command away"
  homepage "https://github.com/Ampoule-Kit/ampul"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.1/ampul-5.0.1-macos-arm64.tar.xz"
      sha256 "7203366bb3208d4d9d38a44c27a9507aaceac79e69f16e47712275be86bc1d3d"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.1/ampul-5.0.1-macos-x64.tar.xz"
      sha256 "8cc36d36f339339ced26611410dd25e6071c3c60ef913986fb81b0352a122b02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.1/ampul-5.0.1-linux-arm64.tar.xz"
      sha256 "7b8f1113efda34c5004ec0418aed71c76348c199a1ab0fbd8ef2e25b479355e5"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.1/ampul-5.0.1-linux-x64.tar.xz"
      sha256 "ea838cf8882c4021daea2a031bb712c65d6f39157b0d786f16b2cee1fbe16361"
    end
  end

  def install
    bin.install "ampul"
  end

  def caveats
    <<~EOS
      ampul needs a container runtime: Apple container, Podman or Docker.
      Download the module catalog, then check that your machine is ready:
        ampul update
        ampul doctor
    EOS
  end

  test do
    assert_equal "ampul #{version}", shell_output("#{bin}/ampul --version").strip
  end
end
