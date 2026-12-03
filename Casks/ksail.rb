cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.96"
  sha256 arm:          "f1b6e9618b5a69c009ce5b97d746f758ba0c0e5fd3f1abc832fb6a5209584f31",
         arm64_linux:  "4dbc9e21231b672c51446fe47c4cce4dd54c56891e9d867e9f0b5e810aa0a522",
         x86_64_linux: "6ce1be830cba7be821d05071c3518e81beb9b15f1705a22d3696bd2721e6b4d3"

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
