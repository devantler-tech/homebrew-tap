# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.231.0"
  sha256 arm:          "15bd926ddd76ac3546cb47351fcd8b27dfed943dd8375065a541f7ebd7bc4f14",
         arm64_linux:  "b37e5fccd7b98dd43bd4da08ed6f36c21ed9f17689b45fc0b9a118b9405333f4",
         x86_64_linux: "3eaa9f7201423c7ebd2c7adb51a9f2398eebba1d092b8952235217c961ba6bd2"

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
