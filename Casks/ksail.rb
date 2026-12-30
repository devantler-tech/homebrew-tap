# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.232.1"
  sha256 arm:          "441c083b8d16f6cbdbcbf374c74379547e4925737a2e0e0c5a7293a99cf5787c",
         arm64_linux:  "8d663e11c3df02957b92ea2dc4ee903456b534b17c7d4a9d38fedefa4cdf2419",
         x86_64_linux: "70a87fb1f15317277c46172b524621ba86a5cabd02ee8769fc46642046c8bc5c"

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
