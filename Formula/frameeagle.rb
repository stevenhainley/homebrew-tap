class Frameeagle < Formula
  desc "C++20 Wi-Fi Trust Score, CVE-2024-3661 VPN-bypass, and split-truth verifier"
  homepage "https://github.com/stevenhainley/frameeagle"
  url "https://github.com/stevenhainley/frameeagle/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6337b42a4e504f020bc184ac1ca33b29d6c4b43dfc52fb35907bfa836e572031"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "openssl@3"
  uses_from_macos "curl"
  uses_from_macos "libpcap"

  def install
    args = %W[
      -DFRAMEEAGLE_BUILD_TESTS=OFF
      -DOPENSSL_ROOT_DIR=#{formula_opt_include("openssl@3")}/..
    ]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"

    (libexec/"bin").install "build/frameeagle"
    (libexec/"ui/fonts").install Dir["ui/fonts/*.ttf"]
    pkgshare.install "siem"
    bin.write_exec_script libexec/"bin/frameeagle"
  end

  def caveats
    <<~EOS
      Quick start (no root required for active split-truth & route verification):
        frameeagle score
        frameeagle test
        frameeagle watch
        frameeagle hud --port 7684

      Wazuh & Sigma SIEM rules are installed at:
        #{pkgshare}/siem
    EOS
  end

  test do
    ENV["HOME"] = testpath
    output = shell_output("#{bin}/frameeagle test")
    assert_match "INTERCEPTED", output
    verify = shell_output("#{bin}/frameeagle audit --verify")
    assert_match "OK: verified", verify
  end
end
