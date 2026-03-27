class Simstream < Formula
  desc "Stream iOS Simulator to remote devices"
  homepage "https://github.com/danbotservice/infiniteloop"
  url "https://github.com/danbotservice/infiniteloop.git", tag: "v1.0.0"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on :macos, ">= :sonoma"

  def install
    cd "SimStream" do
      system "swift", "build", "-c", "release", "--disable-sandbox"
      bin.install ".build/release/simstream"
    end
  end

  test do
    assert_match "simstream 1.0.0", shell_output("#{bin}/simstream version")
  end
end
