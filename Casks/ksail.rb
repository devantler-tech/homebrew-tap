# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.92"
  sha256 arm:          "1cb3dc26ee6cb98f2b8f6d9de679e45fb68fd112487cfbeec91db4eb041119f2",
         arm64_linux:  "03ffc8841fb9a5a24f07ee189443ca85ecb01f916c457699084a19901a16b60c",
         x86_64_linux: "75ae6a11e5ccf93290a4b3497bf935d2d87d5e47b3ecbea3227b0ecf685a439e"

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
