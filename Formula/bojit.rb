class Bojit < Formula
  desc "Helper for bojit: runs its AI on your own Claude Code"
  homepage "https://bojit.odge.io"
  url "https://github.com/odge-inc/homebrew-tap/releases/download/v0.8.3/bojit-0.8.3.mjs"
  sha256 "f2663a183e9f69e87260d6fbea3af31be4e484cd463ebe234323bc9dddf0c9f0"
  version "0.8.3"
  license :cannot_represent
  depends_on "node"

  def install
    libexec.install "bojit-0.8.3.mjs" => "bojit.mjs"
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
