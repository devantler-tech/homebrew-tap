# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.221.0"
  sha256 arm:          "9995eb26e04dcffb78f6094c953aeee539f9cbbd1f1f7731026157308bc5f398",
         arm64_linux:  "783133f325caaef8c9b287bc401813ac23b49c46109f3b417799251f377e4c50",
         x86_64_linux: "f63365dcbce5c92ae627d5672e13d8e8e1aedcdf0906b81bddad4f602cc5fc75"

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
