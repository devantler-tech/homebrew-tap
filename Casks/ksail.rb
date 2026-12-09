cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.30"
  sha256 arm:          "e8cedd6ab12d1003c23f66c8d0912ec1c4c24223b3792d0c8dfae9a40f819fef",
         arm64_linux:  "357dea8747fd4c63024dd39a21bc2267db89bb5312e13ae0b8b9e75de2827485",
         x86_64_linux: "6ce6adcbd72d33f9071cd3ae72b571d23f6fe616195d840fa307013399d08a90"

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
