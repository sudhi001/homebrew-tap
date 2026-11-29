class Indus < Formula
  desc "Scriptable client for the Indus Appstore (PhonePe) developer API"
  homepage "https://github.com/sudhi001/indus"
  url "https://github.com/sudhi001/indus/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "93ba94ef2385148b4c3a7b7e241a699907ecb2c01c3323f453f77cdca9fb13af"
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
