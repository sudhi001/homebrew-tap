class Indus < Formula
  desc "Scriptable client for the Indus Appstore (PhonePe) developer API"
  homepage "https://github.com/sudhi001/indus"
  url "https://github.com/sudhi001/indus/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "fb48a5a1995ef3132e6a8e3c2fd64df64a096c6b8156dd23954940905663ac84"
  license "MIT"
  head "https://github.com/sudhi001/indus.git", branch: "main"

  depends_on "rust" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "dbus"
  end

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"indus", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/indus --version")

    ENV["INDUS_CONFIG"] = (testpath/"config.toml").to_s
    output = shell_output("#{bin}/indus apps details --package com.example.app 2>&1", 1)
    assert_match "indus auth login", output
  end
end
