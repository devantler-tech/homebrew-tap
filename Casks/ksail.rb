cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.29"
  sha256 arm:          "b4d9d1da709e17cfbf64fd403cdf18e2c6d36156d0d8a49c2526a2a86005d304",
         arm64_linux:  "73a3ae87a9652f0f17e57e389825a01ca00ad984afa413d3a9d499b95f50a8fc",
         x86_64_linux: "b1c926bd095aed0d29b1fa3efdcbf441d721258859d24a520813065052056012"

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
