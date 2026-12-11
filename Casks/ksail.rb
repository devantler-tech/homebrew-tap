cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.43"
  sha256 arm:          "0a477d12734adc3520257a3a215596cd7fa7c551ae01fcbec06ffb316542a945",
         arm64_linux:  "14a4238c6c7d907684989b3d5c0b6ad591dd8ab4a8090a9d8b98b1c02a6b8bb0",
         x86_64_linux: "2e2bf0367eca6a55c5134b3d015853eec0514c95ae0d4ec1d7e4dc358fb1100b"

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
