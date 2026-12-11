cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.44"
  sha256 arm:          "33d031a552380fae8875765234a5aa4fdec0b16ba992e85b3da4fcab471b0430",
         arm64_linux:  "bf728027080c1cbc1358aec02d8b4b5d514f449ff35a4f957a64202e8ab6da8b",
         x86_64_linux: "a05aaba483df4cb49ed8ff3538674836350df9d1668ecc23e3456af3edde2b4e"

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
