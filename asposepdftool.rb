class Asposepdftool < Formula
  desc "Aspose.PDF CLI App"
  homepage "https://github.com/aspose-pdf/asposepdftool"
  version "26.12.0"
  license :cannot_represent # This tool is distributed under a custom license. See LICENSE.txt in the repository for details.

  livecheck do
    url :stable
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aspose-pdf/asposepdftool/releases/download/v#{version}/asposepdftool_macos_arm64.tar.bz2"
      sha256 "cb4e1a917f03821dd27d58d6dc3cd6bbf6cffaafe6bfc10feb95565331aae90f"
    else
      url "https://github.com/aspose-pdf/asposepdftool/releases/download/v#{version}/asposepdftool_macos_x86_64.tar.bz2"
      sha256 "df1f70ebc83511fbdeacb8f57fb4223bae57b2893f7bd6a2b2b81ccbc373489c"
    end
  end

  def install
    bin.install "asposepdftool"
  end

  test do
    system "#{bin}/asposepdftool", "--version"
  end
end
