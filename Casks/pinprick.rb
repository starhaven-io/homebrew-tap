cask "pinprick" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.36.0"
  sha256 arm:          "d659d6dc970a931ba8aa95ef27b661d460ed92a0b841528ff8d8e3df60936b33",
         arm64_linux:  "713b7ddf303aead2596867c42a8fa2b22199d622308c007c2003307653395ba2",
         x86_64_linux: "1e8c5d3a4c0cb58cfb34c98c36353a59d3f66f1e8b81bc220bc06517a8b93954"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/starhaven-io/pinprick/releases/download/v#{version}/pinprick-#{version}-#{arch}-#{os}.tar.gz"
  name "pinprick"
  desc "GitHub Actions supply chain security tool"
  homepage "https://pinprick.rs/"

  binary "pinprick"
  generate_completions_from_executable "pinprick", "completions"

  zap trash: [
    "~/.cache/pinprick",
    "~/.config/pinprick",
  ]
end
