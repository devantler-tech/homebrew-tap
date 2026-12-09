cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.32"
  sha256 arm:          "149ab4cd4cec62f51b6937d531845e4c153e30ac91197bd578a345c5fa8931b8",
         arm64_linux:  "5cae5bfbd8b0497df5736469c2a342db1802b54322c2386d71fe6df4fdaec44b",
         x86_64_linux: "4e559aed82605b84806e9bec1adfe284a380d1270de5a39fb8d93ec815598ab0"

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
