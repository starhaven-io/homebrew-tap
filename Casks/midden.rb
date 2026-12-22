cask "midden" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.9.5"
  sha256 arm:          "69d37b4f6b3eab054d860d283b4717f4d71426affd1403c8e791863683703365",
         arm64_linux:  "975ecf7dd301716c261d083c5e66f38fe23da5087bfdfd6f20aab80c9551e77e",
         x86_64_linux: "c6594ca0d5b48823383779e09cbf83622797c2cfb3e51c123d2c80cf81714dab"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/starhaven-io/midden/releases/download/v#{version}/midden-#{version}-#{arch}-#{os}.tar.gz"
  name "midden"
  desc "Resolve, audit, visualize, and clean coding-agent context and state"
  homepage "https://github.com/starhaven-io/midden"

  binary "midden"
  generate_completions_from_executable "midden", "completions"
end
