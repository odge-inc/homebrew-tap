class Bojit < Formula
  desc "Helper for bojit: runs its AI on your own Claude Code"
  homepage "https://bojit.odge.io"
  url "https://github.com/odge-inc/homebrew-tap/releases/download/v0.8.8/bojit-0.8.8.mjs"
  sha256 "929d5387a3bb6f9d7149d467540d50be8db6a24f87b7b981e668132aa2180b72"
  version "0.8.8"
  license :cannot_represent
  depends_on "node"

  def install
    libexec.install "bojit-0.8.8.mjs" => "bojit.mjs"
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
