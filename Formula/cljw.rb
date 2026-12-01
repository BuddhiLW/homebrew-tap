class Cljw < Formula
  desc "JVM-free Clojure runtime in Zig, with a WebAssembly FFI"
  homepage "https://github.com/BuddhiLW/ClojureWasm"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/BuddhiLW/ClojureWasm/releases/download/v1.15.9/cljw-macos-aarch64.tar.gz"
      sha256 "2ec7f1503bf56abe17a0a4c9ccc3d50830ab8309b9cd8bd2b6f9173c61fb2688"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BuddhiLW/ClojureWasm/releases/download/v1.15.9/cljw-linux-x86_64.tar.gz"
      sha256 "5e78d365f7fa171eb3e8deef4bb255c8b548843ab23b2c340b79de160e2ee4db"
    end
  end

  def install
    bin.install "cljw"
  end

  test do
    assert_equal "3", shell_output("#{bin}/cljw -e '(+ 1 2)'").strip
    assert_match "1.15.9", shell_output("#{bin}/cljw --version")
  end
end
