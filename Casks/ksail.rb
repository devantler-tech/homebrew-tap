# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.91"
  sha256 arm:          "aaed50bc4a641c8a8a04090336d2842422ee83e6f012a65dd62fe4c7ce7f0a82",
         arm64_linux:  "db2098c229dc0550aca4091bc99a31d7c14d9475039466d345adcf75785376fe",
         x86_64_linux: "f29a425900b46a93c9c81d111a4aa3377f24b8077ef5e7ed43b3d7f7fbffa64a"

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
