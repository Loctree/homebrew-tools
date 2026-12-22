class Loct < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.3"
  license "BUSL-1.1"

  conflicts_with "loctree", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.3/loctree-0.17.3-aarch64-apple-darwin.tar.gz"
      sha256 "a69b177f3a3b9fa26cfa16f30bd7b0519d56f0b674b5eac5ac06038d2bbc6a52"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.3/loctree-0.17.3-x86_64-apple-darwin.tar.gz"
      sha256 "c5ba3994e4c4000a1d1f4b1148cb5ca05850237c8d27700de6a0c1d7afc8c6ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.3/loctree-0.17.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6de61fba941a6165d5e747b6ded02fa08234663a05171d677394157b5f0adb94"
    end
  end

  def install
    root = Dir.exist?("bin") ? Pathname.new("bin") : Pathname.new(".")
    %w[loct loctree loctree-mcp loctree-lsp].each do |exe|
      candidate = root/exe
      bin.install candidate if candidate.exist?
    end
  end

  def caveats
    <<~EOS
      The loctree/tools tap is deprecated. Use the maintained tap instead:
        brew install loctree/tap/loct
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loct --version")

    (testpath/"test.js").write("export const answer = 42;\n")
    output = shell_output("#{bin}/loct #{testpath}")
    assert_match "test.js", output
  end
end
