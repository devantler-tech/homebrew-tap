# frozen_string_literal: true

cask "bookkeeper" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.5.6"
  sha256 arm:          "d88382d6985a91b4fd3659b9005eb2f8fe6439b73fd6931173b7313b2c78ae9e",
         intel:        "d8fd8f96795e379f18fe583d074800fa96a19972029a3e15399cbc0de4327e1f",
         arm64_linux:  "98a18acb29858b957f3f42b982e1974b1ac9da257659d84a4eb779d9f68a053f",
         x86_64_linux: "4c39667b8d7c93aa17d84390f14a0b1a077fa3bd954afc436b61619b1ba5120f"

  url "https://github.com/devantler-tech/bookkeeper/releases/download/v#{version}/bookkeeper_#{version}_#{os}_#{arch}.tar.gz"
  name "Bookkeeper"
  desc "CLI for sending supplier invoices to Numina"
  homepage "https://github.com/devantler-tech/bookkeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "bookkeeper"

  zap :not_required
end
