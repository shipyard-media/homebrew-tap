class Planloop < Formula
  desc "Agent loop and local daemon that plans each task, then works it step by step"
  homepage "https://github.com/shipyard-media/planloop"
  url "https://github.com/shipyard-media/planloop/archive/refs/tags/v0.1.0.tar.gz"
  # PLACEHOLDER: v0.1.0 is not tagged yet. After the tag exists, replace this with
  #   curl -sL https://github.com/shipyard-media/planloop/archive/refs/tags/v0.1.0.tar.gz | shasum -a 256
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "Apache-2.0"
  head "https://github.com/shipyard-media/planloop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/planloop-cli")
    system "cargo", "install", *std_cargo_args(path: "crates/planloopd")
  end

  test do
    assert_match(/^planloop \d+\.\d+\.\d+/, shell_output("#{bin}/planloop --version"))
    assert_match(/^planloopd \d+\.\d+\.\d+/, shell_output("#{bin}/planloopd --version"))

    ENV["PLANLOOP_HOME"] = (testpath/"Planloop").to_s
    system bin/"planloop", "init"
    assert_path_exists testpath/"Planloop/config.yaml"
    system bin/"planloop", "validate", "config", testpath/"Planloop/config.yaml"
  end
end
