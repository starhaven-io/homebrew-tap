cask "pinprick" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.37.1"
  sha256 arm:          "4dbe235b770866d7223da3e2f868b25f1cf5c8b7b27c9ce6d19b8b179cec6d0a",
         arm64_linux:  "21d2e73776b1c1ec61ef212c635329832aa8f6872e1ac73d3c0f35ed049ee214",
         x86_64_linux: "506a8b9c379de8d440c3fb61ad98c3315719ef71608f295bdb772c671470adef"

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
