cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.47"
  sha256 arm:          "262b771300ee1b84177fcb47efdf5e96f28347f900aec3b6c22fc53811e90916",
         arm64_linux:  "863645d3f69acddaac6e1a3ed61f87e1a8b85423b327043de8795c1c69a8f798",
         x86_64_linux: "3f6dc9c5630c6008a2e70299710c23e8d05250222a345fbd982976dc0d0207a6"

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
