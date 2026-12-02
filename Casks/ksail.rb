cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.91"
  sha256 arm:          "0ef72776e4f7646a300f6b10eaf38db3d91871e516ae0d3d5d48514ca0e1fe04",
         arm64_linux:  "f3d2abea556565986d3e2715938af191848e73a399bc7717af890108c64fa11d",
         x86_64_linux: "80baf10daab02bd9cb48b35e160a89a31d5d15ed1efb2cf5778520cc414202ff"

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
