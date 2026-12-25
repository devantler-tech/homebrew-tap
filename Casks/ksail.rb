# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.27"
  sha256 arm:          "848545597ead7c47397f581dd2931ae5a73711bc9acdc28b84b3cad61bc913ed",
         arm64_linux:  "ddc9a4fa8be631e5076cd8297f8c9bfb288442e5443db8944c5557fdbefd982a",
         x86_64_linux: "da58bb6b97a210d014f4d1fa67d1fd12412ce4ce545079028a87a7ff23f9ed25"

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
