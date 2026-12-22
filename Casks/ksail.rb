# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.17"
  sha256 arm:          "cb36a53e55bdf0cb88e57b7f21dfbce9fca8401e2079c15d09895075d93affaa",
         arm64_linux:  "e491fed5f45a6bc94114d91d3afc0ddc99c968e0b2d3b0de38cbf2d44a0e9549",
         x86_64_linux: "cfdea044063c2abf3a343335f8762e088e2d77052233cd21ef6e24c8a841a8d6"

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
