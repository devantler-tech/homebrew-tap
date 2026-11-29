cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.57"
  sha256 arm:          "251317be6df4c0e334015e6b706acfc2f8660613c2b93b9ca269befe259f5441",
         arm64_linux:  "539780f2f6d29f7c3986e6f2fa7b85a5e866fd23bd540789f012bd7b80266746",
         x86_64_linux: "cf3bf855611820ff2e20c2ef68f780f0e2680c11b79e7e68886bc9559110c073"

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
