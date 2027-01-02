# frozen_string_literal: true

cask "bookkeeper" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.0"
  sha256 arm:          "827cda674f33eaf198d441581fca9c8b5d64b9fde53d00a108b072bf3a366b2a",
         intel:        "6b240576990a1649e8aba4a1e3d8ef2991c30b50e5f5aecb815153e0611a19e0",
         arm64_linux:  "b10346534b25d0f02e7ad6dd43d2766de580e12da95c120b8f9a00382ff312a5",
         x86_64_linux: "9605a84d85edc3bbc46126d2932f80f18aa4fc26f109a0b16bc0490117b69c95"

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
