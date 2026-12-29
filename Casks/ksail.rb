# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.226.0"
  sha256 arm:          "9201f3bde966732f69c883fcea2f6b6bfe5dd11a51c1dbd488cd27a78d7f1e56",
         arm64_linux:  "4683b69b2501d0d11133130b49c84f1ce90f2d1ec2fe0886461d8f060524ea47",
         x86_64_linux: "f81ade7907a744b338880779264a88f04ad7ecd8ac4c4d2531dcbed2b1a94b03"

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
