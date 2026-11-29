cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.63"
  sha256 arm:          "2fbbaffb601e45f810b5a09865db1c517f3ac565c05dfe4a49c6578216318707",
         arm64_linux:  "db42380226eb71d148c9538f065034ac0eb8155e3b67641d6e7e697fb3be66c9",
         x86_64_linux: "14d04bc0f66b4abf173b65db7d2be695e921037504ca542c23aea434ecacb4f1"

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
