cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.5"
  sha256 arm:          "5591d8b055df90653ef1eb7340b0800129110737f24620c6bd15ddc2e77c70b3",
         arm64_linux:  "94e149c0205a38a4f4923daeed1e46a9f97c6971502f26542517de1a449dfbf9",
         x86_64_linux: "1b6a78741edc873bb04c7600de6625dadb71d76fec3c8600ed1ce497cce21dc4"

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
