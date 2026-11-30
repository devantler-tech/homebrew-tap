cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.74"
  sha256 arm:          "da5b777c14112c11ab1792a0d501cf4bde37d6e8ff8c88adf9a8e4e8c3eef893",
         arm64_linux:  "1b4c6512a18e32ed942853ad7656a670a7d8eb9258a729baa77b99acdccc390f",
         x86_64_linux: "114a51e7d0c390cf3fbf3a727fe65a58bb2a4503215e9534f788cb4a1e96c7d6"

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
