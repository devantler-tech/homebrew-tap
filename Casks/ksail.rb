cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.4"
  sha256 arm:          "eb723adc15188a8f353a98b8bc3a29ae1b221b2c03187e8012a27e10dfcc02b4",
         arm64_linux:  "1858f29b14d48744d156b3c17166b73da7d05f5b544cfab3456479368ca64b95",
         x86_64_linux: "482c2aa7068c9a690964b90b45a527b4e24e94b55d38e8fa4e276dfde12a36aa"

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
