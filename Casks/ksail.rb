cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.89"
  sha256 arm:          "e8c01b1c8ab88c825c8ebd3cbf860202a46d323ab29f44d499a80596eca1fce1",
         arm64_linux:  "f3b3e81406e6619322c237094537738488aa335cb105fb1808f813835d61f43f",
         x86_64_linux: "fc88e78809f1336bfbd0b7f93f704d1233b64bbd467909e7470d53a4768691ef"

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
