cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.52"
  sha256 arm:          "f8d28b6acab94414d2ecfb5d306557a20849f182bdcc4044df93589424dc025a",
         arm64_linux:  "2cc00bd706b98231498c9e353e42bc76817c80a529d8643ee9ecd78919750ecc",
         x86_64_linux: "7f2492846ed0e8e803cf3a2848bdb00667305fb9731ff0689a7eaecec9c9d875"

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
