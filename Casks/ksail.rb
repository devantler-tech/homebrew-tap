# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.230.0"
  sha256 arm:          "40565bf7fa504ced052b235fc81a64e683e8762248b4ec0fd9031d44d0c393c0",
         arm64_linux:  "b0f567d92c266f5b86e3a76eb1bd001b569e4b234a05446a9dae5432e3b88465",
         x86_64_linux: "82963458dd616f4d45280b355cbb899bf5a77bd7562e0160212d00c050d9c6c6"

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
