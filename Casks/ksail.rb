# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.14"
  sha256 arm:          "7a6a4c3446706dc6ed105dc30d1d9c9adf30650e0acdce163f88b4fa390e3a1e",
         arm64_linux:  "acbd74933332fc6c0643050ec65a532e1b59dcc5819958a022d32fcf29d1681a",
         x86_64_linux: "8f7d5ad045ab077ac75e2f470f90cef48daf3081eb1cb0bd1ce172e9cb0667ec"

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
