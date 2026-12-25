# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.26"
  sha256 arm:          "b025cfe1d492d99601f04025d54401eb30687172dc108e9429ad5b96d52613b3",
         arm64_linux:  "36c396592d78b30ec27e8ae9ada11e1c230f0fe9a1431eef82e2d0825385de17",
         x86_64_linux: "8fa2dcb6fe87dff27d5764f16f2a1d03b1b096ea7c797483ecd5ca23120fd381"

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
