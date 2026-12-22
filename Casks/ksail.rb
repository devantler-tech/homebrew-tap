# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.220.2"
  sha256 arm:          "61b2b89326d12af1fe8fca1ee48882d517b342f62d56e16c312ec6ce9a1cfb76",
         arm64_linux:  "57162496f4a17c9f9b8f1e7b0ff97e11e2af6b78e52cefe7ad5b59c23b775b9e",
         x86_64_linux: "46adc5b6a7dbc1be866a4194b6770f7b5597491fec45f44d0ab940b057c74e10"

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
