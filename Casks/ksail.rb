cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.66"
  sha256 arm:          "eca35700fe6c77971023793774864d142a0c4f6f9d8a661f212d764bdd4970b6",
         arm64_linux:  "2fe80b4b98716999f04e3a9e954d1845a749a5b3b6057feefbf9662c6d017e4d",
         x86_64_linux: "ca007b41bb289d8e6e3db51db6a354e7aad011a0eb3c51bbccb43905d609faef"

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
