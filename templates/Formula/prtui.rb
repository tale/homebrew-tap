class Prtui < Formula
  desc "Terminal UI for reviewing GitHub and GitLab changes"
  homepage "https://github.com/tale/prtui"
  version "{{version}}"
  license "MIT"

  head do
    url "https://github.com/tale/prtui.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/tale/prtui/releases/download/{{tag}}/prtui-{{tag}}-aarch64-apple-darwin.tar.gz"
      sha256 "{{sha256 prtui-{{tag}}-aarch64-apple-darwin.tar.gz}}"
    end
    on_intel do
      url "https://github.com/tale/prtui/releases/download/{{tag}}/prtui-{{tag}}-x86_64-apple-darwin.tar.gz"
      sha256 "{{sha256 prtui-{{tag}}-x86_64-apple-darwin.tar.gz}}"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tale/prtui/releases/download/{{tag}}/prtui-{{tag}}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "{{sha256 prtui-{{tag}}-aarch64-unknown-linux-gnu.tar.gz}}"
    end
    on_intel do
      url "https://github.com/tale/prtui/releases/download/{{tag}}/prtui-{{tag}}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "{{sha256 prtui-{{tag}}-x86_64-unknown-linux-gnu.tar.gz}}"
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
