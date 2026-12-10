cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.40"
  sha256 arm:          "59b66d2ef0096ccd6f0716f9e9b0fefd075be11029319b3bee00b09f769f0f1f",
         arm64_linux:  "c13811fdf14cf312f1197aa22cd2c81d4b206076f6ce5c02fa98c6cdbd4f6f2e",
         x86_64_linux: "de246e844a8848b511318d49d7f2943438468d08b845b36d33c0475df3262955"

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
