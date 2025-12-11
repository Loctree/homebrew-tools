class Loctree < Formula
  desc "Language-aware codebase analyzer for dead exports and circular imports"
  homepage "https://github.com/Loctree/Loctree"
  url "https://crates.io/api/v1/crates/loctree/0.6.10/download"
  sha256 "b97228ccf82ed224c2ccdf43010baab280cb0cc7a29004928bcf430472727d7e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"test.ts").write <<~EOS
      export function hello() {
        return "world";
      }
    EOS

    output = shell_output("#{bin}/loctree #{testpath}")
    assert_match "test.ts", output

    assert_match version.to_s, shell_output("#{bin}/loctree --version")
  end
end
