# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.6"
  sha256 arm:          "e94624e6a27dfb666bdbadb06a4bcad0c680f8dceefec3421ea01920a5fc4cb6",
         arm64_linux:  "ffd2177edd4848d805158eea50e6bc5c0b8ecc052a1b35d0a7a3f3ad804a86f4",
         x86_64_linux: "8e3b3b6ed26c06409b91f2b65c40e7c6d4d05ed08f181ef654ca781dc8f971e0"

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
