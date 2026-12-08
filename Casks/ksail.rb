cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.27"
  sha256 arm:          "e6a7b08520fb91714daa5bc64b6fe9695f56c441351d58b36c5abb2cbd230cbb",
         arm64_linux:  "5a5a222a9178929c18beaad298aedc253f2f27e4a3388962c3f07b0386dedaa1",
         x86_64_linux: "7b68857538836128089a065a0990d9980c0cfc193dfeeb78dd83f760a7563d53"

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
