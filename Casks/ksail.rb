cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.46"
  sha256 arm:          "025feeadb300c31db11fb177232d850a5152a0ab380ad313d1adebaa4496d3c7",
         arm64_linux:  "9ccf9b7ddb64ad1e13a346f1fc1ee90eebd7a01dbe01b7e7c4e9a0493b445553",
         x86_64_linux: "b52950031511734a62e01b5260c49927fae037d5599a08538bf3f9d4b2ff7772"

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
