class Loctree < Formula
  desc "Structural code intelligence for AI agents — scan once, query everything"
  homepage "https://github.com/Loctree/Loctree"
  url "https://crates.io/api/v1/crates/loctree/0.8.16/download"
  sha256 "888e92efb82d051d421830210132ed387d0cd27ebbd9fef858438ff726215426"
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

    output = shell_output("#{bin}/loct #{testpath}")
    assert_match "test.ts", output

    assert_match version.to_s, shell_output("#{bin}/loct --version")
  end
end
