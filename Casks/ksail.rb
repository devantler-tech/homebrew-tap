cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.52"
  sha256 arm:          "b2330a9cb610d9d65646c480369db30c7d7d6690b0864c80698dc489e3a01085",
         arm64_linux:  "adb3f70c30567cb71ad7da3cdc31ae824dece994ea974fb38b6b13e7f197be2f",
         x86_64_linux: "2e133cb82d2ddd27b8e682f37ea4e0355b76bff606b1a4a330d918bcacadc779"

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
