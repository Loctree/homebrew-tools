class Loctree < Formula
  desc "Language-aware codebase analyzer for dead exports and circular imports"
  homepage "https://github.com/Loctree/Loctree"
  url "https://crates.io/api/v1/crates/loctree/0.8.4/download"
  sha256 "41d34dbe2ddd748bb0bca4b1b24db7897bd3a49a523f5bfa68d84f67c47dfd0d"
  license any_of: ["MIT", "Apache-2.0"]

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
