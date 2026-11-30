class Flecha < Formula
  desc "Programming language, toolchain, and language server"
  homepage "https://github.com/segfaultcafe/flecha"
  url "https://github.com/segfaultcafe/flecha/releases/download/v0.4.0/flecha-distribution-metadata-0.4.0.tar.gz"
  sha256 "a03d1eef74b6a8b8940ca82e044ccd4de81cb991dfa00c84a1a6ccc6e0701704"
  license "MIT"

  on_linux do
    depends_on arch: :x86_64
    depends_on "llvm"
  end

  resource "bundle" do
    on_linux do
      url "https://github.com/segfaultcafe/flecha/releases/download/v0.4.0/flecha-0.4.0-linux-x86_64.tar.gz"
      sha256 "a05c0d8ea5bdb64d613597e3de1ba65374ab6032f82170ddc9b7f854e589da50"
    end

    on_arm do
      on_macos do
        url "https://github.com/segfaultcafe/flecha/releases/download/v0.4.0/flecha-0.4.0-macos-arm64.tar.gz"
        sha256 "1c79fb14d76c3808d703df2fdf4de15efae28e1ebfc4042d5f9b47e8befcab3c"
      end
    end

    on_intel do
      on_macos do
        url "https://github.com/segfaultcafe/flecha/releases/download/v0.4.0/flecha-0.4.0-macos-x86_64.tar.gz"
        sha256 "27c2df65e0eb8e7625199cf2be385ce082a28f2639494024deaf733f73ad150f"
      end
    end
  end

  def install
    resource("bundle").stage do
      prefix.install Dir["*"]
    end
  end

  test do
    assert_equal "flecha #{version}\n", shell_output("#{bin}/flecha --version")
    assert_equal "longbow #{version}\n", shell_output("#{bin}/longbow --version")
    assert_predicate bin/"flecha-lsp", :executable?

    (testpath/"main.fl").write <<~FLECHA
      module main;

      i32 main() {
          return 0;
      }
    FLECHA
    system bin/"flecha", "build", testpath/"main.fl", "--root", testpath,
           "-o", testpath/"flecha-smoke"
    system testpath/"flecha-smoke"
  end
end
