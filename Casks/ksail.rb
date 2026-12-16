# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.10"
  sha256 arm:          "33bdec54b96b3acd2c1d5cb92613355f62c2fb06a0709cbaa31ea577675b77bd",
         arm64_linux:  "889f411bd6cf6a9fb534df877bc91d9cee64c40ff6a29eb0177b226c210c5af6",
         x86_64_linux: "520458c25e15bd0c03732ccc68da997f9f52f037e40a010564050561b5de25a5"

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
