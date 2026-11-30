cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.67"
  sha256 arm:          "c6f2774db2fe69795ff3764269ef05b87be59668f306701b95aac970ab7fd860",
         arm64_linux:  "b9606f40b849e19b2833109510a0fd99b1041230059b19782f5ded5c04e3e2d3",
         x86_64_linux: "25aeab1d019332f4197efddbe157fa40ee0e4fcfca7a00abb9c5f5efcd64073c"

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
