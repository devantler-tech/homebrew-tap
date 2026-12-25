# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.21"
  sha256 arm:          "2d5651ceb41246c40e560e32814ccd7064d072c1af20a02267be3d458df2e395",
         arm64_linux:  "01ac949b735c8ea2ea5436a9ba56d4a5b72036c3440d3e85c74c734db3f37df0",
         x86_64_linux: "dbaa8b00eee611cb2dd07c7ebe27f557e7deb03268e55972ec757ec1b67d2d87"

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
