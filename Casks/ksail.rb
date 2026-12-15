# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.4"
  sha256 arm:          "58ee9a8305abf717e833e76b832dd4016976aae2acc2d2f25f4f49c41a7d65a4",
         arm64_linux:  "41bbc3a524dbd1056fc9444a7d5d4a0c777e0e0b1d23c99dc37e8c0272658207",
         x86_64_linux: "517c943c1bfd4da4668bc2b0e079b4fb3e84741e323f49ae333573e728445d0f"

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
