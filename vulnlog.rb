class Vulnlog < Formula
  desc "Supply chain security, as code: track SCA vulnerability findings"
  homepage "https://github.com/vulnlog/vulnlog"
  license "Apache-2.0"
  version "0.20.0"

  if Hardware::CPU.arm?
    url "https://github.com/vulnlog/vulnlog/releases/download/v0.20.0/vulnlog-macos-aarch64.zip"
    sha256 "fd063e1cf1876f5f07d5a7c08d80df5d7b8742fcbbbb9591577b70d78ecaadae"
  else
    url "https://github.com/vulnlog/vulnlog/releases/download/v0.20.0/vulnlog-0.20.0.zip"
    sha256 "19d4617405fbcc2fc0a238e843290e2bb022c0d68f26993e574f0663e6cb89dd"
    depends_on "openjdk@21"
  end

  def install
    if Hardware::CPU.arm?
      bin.install "vulnlog"
    else
      libexec.install Dir["vulnlog-#{version}/*"]
      (bin/"vulnlog").write_env_script libexec/"bin/vulnlog",
        JAVA_HOME: Language::Java.java_home("21")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vulnlog --version")
  end
end
