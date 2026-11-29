class Indus < Formula
  desc "Scriptable client for the Indus Appstore (PhonePe) developer API"
  homepage "https://github.com/sudhi001/indus"
  url "https://github.com/sudhi001/indus/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "9e2429310a65360ae49ce73d986319fd523a91067b04d6557bafc57e7f2f0c6d"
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
