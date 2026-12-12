class Musterbook < Formula
  desc "Agent memory, skills and routines as plain Markdown, with an MCP server"
  homepage "https://github.com/shipyard-media/musterbook"
  url "https://github.com/shipyard-media/musterbook/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0fcbf282f27733559c3e9dab586c5b8006a90cf7486d958b3d96622e974867d3"
  license "Apache-2.0"
  head "https://github.com/shipyard-media/musterbook.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "musterbook #{version}", shell_output("#{bin}/musterbook --version")

    ENV["MUSTERBOOK_HOME"] = (testpath/"store").to_s
    ENV["MUSTERBOOK_CACHE"] = (testpath/"cache").to_s
    system bin/"musterbook", "init"
    assert_path_exists testpath/"store/memory"
    system bin/"musterbook", "add", "memory", "Prefers short answers", "--body", "Lead with the answer."
    assert_match "Prefers short answers", shell_output("#{bin}/musterbook search short")
  end
end
