class Kavach < Formula
  desc "Run AI-written code with only the permissions you approve"
  homepage "https://github.com/PRAVEENCHOURASIA01/kavach"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/PRAVEENCHOURASIA01/kavach/releases/download/v0.3.0/kavach-aarch64-apple-darwin.tar.gz"
      sha256 "49d4d3a0714a3ddde65b3ece034c6e0e0022046287c082502c2b4748cef0de6f"
    end
    on_intel do
      url "https://github.com/PRAVEENCHOURASIA01/kavach/releases/download/v0.3.0/kavach-x86_64-apple-darwin.tar.gz"
      sha256 "66273ee4be2416dd3b715e24166f0993317cb47ff749a77742e838fc8837369d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PRAVEENCHOURASIA01/kavach/releases/download/v0.3.0/kavach-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3149e6ddc6fdb4ee54defaf7ff502418b787954db0bd9e713fec4474a7cb8be6"
    end
    on_intel do
      url "https://github.com/PRAVEENCHOURASIA01/kavach/releases/download/v0.3.0/kavach-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4fec57af940ac2024dc160a192c9dde0f2ad4bda795ade6f05eeac2b0a82ced6"
    end
  end

  def install
    bin.install "kavach", "kavach-agent", "kavach-mcp"
  end

  test do
    assert_equal "kavach #{version}\n", shell_output("#{bin}/kavach --version")
    (testpath/"kavach.toml").write <<~TOML
      [package]
      name = "brew-test"

      [permissions]
      stdout = true
    TOML
    (testpath/"main.kv").write <<~KAVACH
      fn main() -> Unit needs stdout {
          stdout.println("hello from kavach");
      }
    KAVACH
    assert_equal "hello from kavach\n", shell_output("#{bin}/kavach run main.kv")
  end
end
