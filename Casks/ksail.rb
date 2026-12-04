cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.3"
  sha256 arm:          "84cb7a2c9420355e0beff37aaf318872ce54c159dd35fd54add33a0c5b591b12",
         arm64_linux:  "2cc6cc14dd52225138bfa97130feb12bbfa4e68ca168e2bfbb43844b289ea1a3",
         x86_64_linux: "576deadc2b6ea73e19ec3601f50420dc4bc0431a7e849239114f585cb4fbd7fa"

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
