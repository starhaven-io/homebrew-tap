cask "pinprick" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.37.0"
  sha256 arm:          "9816728cb8cb0136fcd794c2420cc5ca48b7dd7f2d1d0d4fd530ba645ce3076e",
         arm64_linux:  "3cdb12f7f7c921f6b7f0189833fe65bf0d3b30c9720456b2c0129288dbf567f2",
         x86_64_linux: "c6d493897215964e4c0cb994b1eaff8adddf30c7c6963915d27cae2e16099250"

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
