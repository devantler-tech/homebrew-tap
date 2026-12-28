# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.114"
  sha256 arm:          "e1d5b7a6982b6e94af8781625f9a20df78c60cc85e66abb11fe28b5399f5c9cb",
         arm64_linux:  "99ae60793db20aa7de2bf3fce148cc4530e54986f25422d0cb9cbf755d32d4f1",
         x86_64_linux: "933f9c5b8c1798c2991111e78372104be7d409efceb6e36d8abd3b59c3a1ad66"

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
