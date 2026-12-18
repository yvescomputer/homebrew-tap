class SenjiCollector < Formula
  desc "Local Grok Bot & ChatGPT transcript exporter and Senji importer"
  homepage "https://senji.bot/migrate/grok-bot"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yvescomputer/homebrew-tap/releases/download/collector-v0.1.0/senji-collector_0.1.0_darwin_arm64.tar.gz"
      sha256 "58a7c36f994353dedcd3e040778c624bb1cd54acfe4820484ee480e49f74fdd3"
    else
      url "https://github.com/yvescomputer/homebrew-tap/releases/download/collector-v0.1.0/senji-collector_0.1.0_darwin_amd64.tar.gz"
      sha256 "f65fbdb0cc3e06ff34614568e5ab22883d24028ea5f9c6fc5d154ecafdde20c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yvescomputer/homebrew-tap/releases/download/collector-v0.1.0/senji-collector_0.1.0_linux_arm64.tar.gz"
      sha256 "df90a683eaf62d52dfc413617b2ace41a3f758852887eff3c18816ce862b9850"
    else
      url "https://github.com/yvescomputer/homebrew-tap/releases/download/collector-v0.1.0/senji-collector_0.1.0_linux_amd64.tar.gz"
      sha256 "5555d128000ef7cd582b5b3f7d11b173f58815588bbae9ee5fc118d6fbd0e4b4"
    end
  end

  def install
    bin.install "senji-collector"
    doc.install "README.md" if File.exist?("README.md")
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE")
  end

  def caveats
    <<~EOS
      Export local Grok Bot or ChatGPT history to Markdown/JSON offline:
        senji-collector --export-dir ./senji-export

      Or open the local browser UI to transfer directly into Senji Cloud:
        senji-collector
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/senji-collector --version")
  end
end
