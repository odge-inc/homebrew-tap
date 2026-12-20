class Bojit < Formula
  desc "Helper for bojit: runs its AI on your own Claude Code"
  homepage "https://bojit.odge.io"
  url "https://github.com/odge-inc/homebrew-tap/releases/download/v0.11.2/bojit-0.11.2.mjs"
  sha256 "4b7745d1180e7d4b52b353b4850f69aeb62778069532b47e33673691664e68fc"
  version "0.11.2"
  license :cannot_represent
  depends_on "node"

  def install
    libexec.install "bojit-0.11.2.mjs" => "bojit.mjs"
    (bin/"bojit").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{opt_libexec}/bojit.mjs" "$@"
    SH
  end

  service do
    run [opt_bin/"bojit", "run"]
    keep_alive true
    log_path var/"log/bojit.log"
    error_log_path var/"log/bojit.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bojit --version")
  end
end
