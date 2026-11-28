class DuckyguardCli < Formula
  desc "Headless CLI for DuckyGuard policy management, OCSF export, and audit verification"
  homepage "https://github.com/stevenhainley/duckyguard"
  url "https://github.com/stevenhainley/duckyguard/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "d45b8e865249ec8edb59917f5b87a746a36336e3fd5f7d5ee75d8120a6c41ba3"
  license "MIT"

  depends_on :macos
  uses_from_macos "python"

  def install
    libexec.install "src/duckyguard"
    libexec.install "bench"

    (bin/"duckyguard").write <<~SH
      #!/bin/bash
      export PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}"
      exec /usr/bin/python3 -m duckyguard.cli "$@"
    SH
    chmod 0755, bin/"duckyguard"
  end

  def caveats
    <<~EOS
      `duckyguard-cli` installs the headless inspection, policy, and SIEM CLI:
        duckyguard status
        duckyguard devices --json
        duckyguard lockdown on
        duckyguard audit --verify
        duckyguard incidents --json
        duckyguard export <id> --format ocsf
        duckyguard selftest

      To install the macOS menu-bar protection app (`DuckyGuard.app`):
        brew install --cask stevenhainley/tap/duckyguard
    EOS
  end

  test do
    ENV["HOME"] = testpath
    system bin/"duckyguard", "selftest"
    output = shell_output("#{bin}/duckyguard audit --verify")
    assert_match "\"ok\": true", output
  end
end
