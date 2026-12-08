cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.28"
  sha256 arm:          "6c70573a6c7a39952d8a9b345b545324531fc4af536df190a2a90be20d170ec1",
         arm64_linux:  "b57ce0fba34baa84e75fa13dcf4d1fae6f1f6b27b69cdb8161114f9f63cdee4b",
         x86_64_linux: "3d17a7218d0480507eb02d2df8fa7a4ebd837510295e54f26c1f6ab8f8eab2f7"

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
