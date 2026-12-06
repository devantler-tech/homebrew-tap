cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.18"
  sha256 arm:          "054c3037e8cdd0219080b6a9aa7a6bb66ef662fb79d277e014ad6a50c5ce5a2b",
         arm64_linux:  "c04bb93a9de1b66143e1c118987e83ac5a495ce42fe5a82b3447f4ed745da6a0",
         x86_64_linux: "4d543ee86b5c8c006378ee6a7cd1de5f3311317816fa327d8db78b65418bf721"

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
