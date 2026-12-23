# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.221.1"
  sha256 arm:          "96bc945734dc67aa05bbf372141cf3f7b6a6391cd0cb557903de7011f12ebc50",
         arm64_linux:  "b68d6c916f20152cb0f5e484ca6c4a6c4dc0cf1eed99c8bd79f0cd21b5bc6ec4",
         x86_64_linux: "b4a9cac13cfd3119bf0be207750c72a4c9af33fbce46e77c9e226f456fd3b76d"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/devantler-tech/ksail/releases/download/v#{version}/ksail_#{version}_#{os}_#{arch}.tar.gz"
  name "ksail"
  desc "CLI tool to manage Kubernetes clusters and workloads"
  homepage "https://ksail.devantler.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "ksail"
  bash_completion "completions/ksail.bash"
  zsh_completion "completions/ksail.zsh"
  fish_completion "completions/ksail.fish"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/ksail"]
    end
  end

  zap :not_required
end
