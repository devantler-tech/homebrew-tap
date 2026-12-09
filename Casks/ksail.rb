cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.33"
  sha256 arm:          "1ede7f36b93c08843372b5ee243f97629dbab2cd3f7de7deca89cab7571d862f",
         arm64_linux:  "b007363a4e395854fcb7c2b22259f57e8db35df78f8177c0840e064c1b67fac9",
         x86_64_linux: "66e97ba7eb24b6067c5b896af73d44ea6af259f962c6fde1a438c221637fe3ec"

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
