# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.12"
  sha256 arm:          "4c5b5ea45324337abbe710110d6fa3cef2d208dd4bcb7f755241b68a445dcdf9",
         arm64_linux:  "3f389d24b7e96b16b2909f5908e2c25fd5d42e92d162c6d54f493712e2be2122",
         x86_64_linux: "ed3694474db1c0d4a2a5d0bb82614ca938c797ac130ca53c3296d857664b37e9"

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
