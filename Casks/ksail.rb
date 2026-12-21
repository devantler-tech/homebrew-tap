# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.2"
  sha256 arm:          "0fe185a4bd4fbe59bd2490d057b4980674bcc55819a0ba0d0420b3d7bc947a2e",
         arm64_linux:  "301d55341786edc124d86f72c6384e194c0cd6164386fb5dbb4f0e54a3040df7",
         x86_64_linux: "4df16f1102bfa5ea74b1dc6ac352de1243813aa2cc483413a998e12f7a9d07dd"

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
