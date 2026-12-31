# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "8.0.0"
  sha256 arm:          "72e93a5c3833d9a7dd8261cdab621256532fc25de085948cd8032331cfa2dbfd",
         arm64_linux:  "b20c686ee2638058572792d061e142fa2e950d73125f833810f942bbd292bcfc",
         x86_64_linux: "ae2b9bd26465ac4b59494ad4ffe10958f1020a617a7ab25ed3463a26252ada80"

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
