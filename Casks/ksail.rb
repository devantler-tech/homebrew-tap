cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.55"
  sha256 arm:          "f2130b00642497697d4b217ea4e0e5af9e49db8242f1572224686531ecc23fb2",
         arm64_linux:  "b8ca2c264e2cc5fa9fc49bafec07a2345365dd8aa4591bb57e9c0a5460e4a139",
         x86_64_linux: "b8a0306838558eee8eec9c5f951278d64436d8048250ff3ace7968b497ec06f5"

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
