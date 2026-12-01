cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.82"
  sha256 arm:          "44514162d47165ed04e87bc0e87680c7f1d46ca25b12b019bcdd45832dce0413",
         arm64_linux:  "ed949cdd75500ca70f1e7f3c9547590f32c7d763a9906f87f6b705625fc2a0b7",
         x86_64_linux: "2d75712297c9bac2b70c5908bcbf63f1cfdc2e6beaec78b596d9a39516dc6498"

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
