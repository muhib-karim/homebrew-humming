cask "humming" do
  version "4.0.0"
  sha256 "fc014a22bc2925fb3734eba64a23096ffd380bc1ea0ac7abbda2c14b4aba68d8"

  url "https://github.com/muhib-karim/humming-keyboard/releases/download/v#{version}/Humming_#{version}_universal.dmg"
  name "Humming"
  desc "Offline voice typing for your phone and desktop"
  homepage "https://muhib-karim.github.io/humming-keyboard/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Humming.app"

  caveats do
    <<~EOS
      Humming is ad-hoc signed and not notarised yet. If macOS blocks the first launch, allow it in
      System Settings > Privacy & Security, or clear the quarantine flag:
        xattr -dr com.apple.quarantine "#{appdir}/Humming.app"
    EOS
  end
end
