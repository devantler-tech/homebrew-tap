cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.65"
  sha256 arm:          "a52684bc46906af124195c1bf14874763a8cb0487dd2317cb55f121b8e11468b",
         arm64_linux:  "b1b45509dbe60ae162d953e9aa8372358acf8d23a01e7b2509b9ae1073c7da54",
         x86_64_linux: "9ed9cd9616c54851280b5f10e55851d914d50cd1068d414c8f35c1a9dc727b13"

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
