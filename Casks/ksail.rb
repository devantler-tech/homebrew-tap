cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.79"
  sha256 arm:          "bb7bbf353043395fda4904bc937d583b80e9e7a78b923c1a8e42dafe3ef41eb5",
         arm64_linux:  "4e79f1f9d91cb6086584b64b09b8ae2f46224610c7f4bad466c4cd22af07fd63",
         x86_64_linux: "790737128fc66abdee6398e325b1062c6decf8d878d64811009ff87440e21ea7"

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
