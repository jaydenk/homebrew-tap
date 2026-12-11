class Mdpreview < Formula
  desc "View Markdown and tick its checklists in the terminal"
  homepage "https://github.com/jaydenk/mdPreview"
  url "https://github.com/jaydenk/mdPreview/releases/download/v0.2.0/mdpreview-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "34286944f0f9b339b4a104328da2382a582d88582547e9faaff293fe0c817b6f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    bin.install "mdpreview"
    man1.install "mdpreview.1"
    bash_completion.install "completions/mdpreview.bash" => "mdpreview"
    zsh_completion.install "completions/_mdpreview"
    fish_completion.install "completions/mdpreview.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdpreview --version")
  end
end
