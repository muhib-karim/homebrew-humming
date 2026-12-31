cask "humming" do
  version "3.6.0"
  sha256 "38980b1e88da45c49bf6f3aa447a4b875afdd9d89213d6b27d26f4b4ad8dcd40"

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
