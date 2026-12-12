cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.51"
  sha256 arm:          "4cb7b2f1990d53e62faa6e82d573fefdcc68f70ff35ce704fe7f3efbe852cc82",
         arm64_linux:  "34e42bac48d49b8e1e0411fb750d52e6a3915d60240ae55f38031c0702f5ba27",
         x86_64_linux: "5711c6123eb757bcffd05883c256bbb64868def781ee51e2a732b9b7cb7f037e"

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
