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
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.0/ampul-5.0.0-macos-arm64.tar.xz"
      sha256 "15640d6a0deafba09d207868ba33befc3deec958774859e38dbbf6fda5cb8eea"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.0/ampul-5.0.0-macos-x64.tar.xz"
      sha256 "4951322c44827c7c147c3e22933e84b04583edd440a5121adf3d5a00b04bcfc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.0/ampul-5.0.0-linux-arm64.tar.xz"
      sha256 "39659d67753e2aa70b8f4698961bb04d8c4f911b16e147916facb67471f5d57b"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/ampul/releases/download/v5.0.0/ampul-5.0.0-linux-x64.tar.xz"
      sha256 "80d80a2a8a5cf29bc1dae72ddd46e7e32f266a0f2e172e57977aa5cdcaa9ffb9"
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
