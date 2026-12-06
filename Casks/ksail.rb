cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.16"
  sha256 arm:          "5ef5b83377bdfcdde644ac3f028dd631de52b57f22e8541aa54364fc87b339d6",
         arm64_linux:  "15879a420b4f8d8ad348a87d0742dce77045387057fc80a838c44ecace9ee413",
         x86_64_linux: "0b5aa5d9a4be677f5d79c17d20a5ab44f0f11cc0da4aa50825fb9a32970aba52"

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
