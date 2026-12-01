cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.86"
  sha256 arm:          "2e198b09d228da4ee087d4039afd6e4a0e9e4e3f305f8765bf0422eaa63d7db1",
         arm64_linux:  "6bada67f794977e5b69e59184e48a250c57d2e658647e1d4d7a4a575a79d20d1",
         x86_64_linux: "588fea574e226494a50d62f5446ba4c075686e1b6aeccc48916dacb978a42d0d"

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
