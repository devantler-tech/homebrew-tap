# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.28"
  sha256 arm:          "3efccd20c1cbed3fae8e39e2e959d5271d095b0967213bc1db22f620a3b5172c",
         arm64_linux:  "d9f0f9c94bd0378b4f2dfbac098a9ed74c114bda8a30c12054c3f3f0327cc09c",
         x86_64_linux: "6c99990b8787eb775255438d35dbe04845d2625ec9e46568186488761b4a5548"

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
