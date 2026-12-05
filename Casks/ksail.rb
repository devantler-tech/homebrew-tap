cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.14"
  sha256 arm:          "68c7c71eca951bbe615f5ec6256a56cd49da911682f0f7b534c2eb95a6921f55",
         arm64_linux:  "3d92cb7be615e97d5fcbf220b3a7ab40bf9b9158cbd848dafd917d05e1b3cbcf",
         x86_64_linux: "9bd59397d800a7615157c0cb0abb00dab6962a80b145e358459e98603e4f1778"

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
