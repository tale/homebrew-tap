class Prtui < Formula
  desc "Terminal UI for reviewing GitHub and GitLab changes"
  homepage "https://github.com/tale/prtui"
  version "0.6.0"
  license "MIT"

  head do
    url "https://github.com/tale/prtui.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/tale/prtui/releases/download/v0.6.0/prtui-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3594f83cee09dc59fea501af52dc0f3bdc38d8795fcfcdcdd825ac923769f8a1"
    end
    on_intel do
      url "https://github.com/tale/prtui/releases/download/v0.6.0/prtui-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "0de8ec0bef4617a1178b470c0536d26f27fb9f7b0f0a981aba7627d0a7e02625"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tale/prtui/releases/download/v0.6.0/prtui-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3a90e081615f2128d1bc86609fee8c7ceee7ab57bb060c44c317c93071b1d21"
    end
    on_intel do
      url "https://github.com/tale/prtui/releases/download/v0.6.0/prtui-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5152e114c27966a51fd289a1d3b1ac5c6f4b98597e7d65b0c529db85ac73bd0"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/prtui")
    else
      bin.install "prtui"
    end
  end

  def caveats
    <<~EOS
      For GitHub reviews, install gh and run gh auth login.
      For GitLab reviews, install glab and run glab auth login --hostname HOST.
      Local diffs only require Git.
    EOS
  end

  test do
    assert_match(/\Aprtui \d+\.\d+\.\d+/, shell_output("#{bin}/prtui --version"))
  end
end
