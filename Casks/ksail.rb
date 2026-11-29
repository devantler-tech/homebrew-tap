cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.56"
  sha256 arm:          "11401975e0c789335f44f8e244a0a1f67ef437df9da61df5e48c4097e5f41d3e",
         arm64_linux:  "0019eef99ddd27dcd6d639d4f89d1450ed5aee8ecb30e072029ebfc77f365677",
         x86_64_linux: "7633cd1106bdb773d3b0a022df10f84b02db51f52c245f5f5e3fe6b22f296fde"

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
