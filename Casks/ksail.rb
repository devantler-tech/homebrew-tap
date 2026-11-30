cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.71"
  sha256 arm:          "757976781a227c0ab6e70f72fa392754a4866d09d3b4a1e686c6ddfa3b213fbe",
         arm64_linux:  "ea1fb7bf636b9ee910bdbfcd134bdc6a759cbf3c90cc89e5d257e9a5fbfcedaa",
         x86_64_linux: "e09324d7ff3072bc65052b74155ca17424cd028ce9736a7f46d809727097c156"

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
