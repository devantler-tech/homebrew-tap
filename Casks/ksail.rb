cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.42"
  sha256 arm:          "25a020d9581903582115f35738fea73d0ee489c347db9ded221609a276c13aab",
         arm64_linux:  "3f739dfa5c0aebc69f19fa99fd80a25927370880d65db6f59ce2b3939af7ca90",
         x86_64_linux: "0e9dc1ddc0528ec6deadc16c78f206174ccc609f67024b15c63ce1fb4c9bca49"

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
