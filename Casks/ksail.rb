cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.84"
  sha256 arm:          "8b89d5121702902ce73f441c65d0149d8d1f747d4b3fe3d6c7de23125a481fcc",
         arm64_linux:  "2f7d3d7e928f599c329be126faa5033fd1b935d382a30c3b64371d29fe26afdb",
         x86_64_linux: "5be8c8d293353260dc3b279291fddf26348909c916db15aba49453679c0309e4"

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
