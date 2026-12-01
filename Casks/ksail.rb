cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.75"
  sha256 arm:          "9f96212e4c0ac9ef59d878a49102031befd497cd0be03819aac3989f728d2d15",
         arm64_linux:  "07446580d174d10aa17da4f5f252f79cd5327c9555d9c8401cee474ad0190cef",
         x86_64_linux: "70823c6aa8773307873324990ee9b9ea55e697b94c3cd0d4ca34fb5b496a7e5f"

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
