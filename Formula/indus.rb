class Indus < Formula
  desc "Scriptable client for the Indus Appstore (PhonePe) developer API"
  homepage "https://github.com/sudhi001/indus"
  url "https://github.com/sudhi001/indus/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0a773cb1720b38d3d5dd68ca56df49feb897aa1c9a68915e8a45d7f486fc1c85"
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
