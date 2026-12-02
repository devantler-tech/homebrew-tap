cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.87"
  sha256 arm:          "2d5258d30a5880695913e21748a4fd71ce1f7cd08264764d8215ae2c34f78e25",
         arm64_linux:  "317301ca8d8f7884aa4c10513df3cf219812ddde64eb9691f2b2d01606cf3e9f",
         x86_64_linux: "f79f22577d66fc8376e0786ee812141641ee8353e50d13067e7eb7daf5f9a881"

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
