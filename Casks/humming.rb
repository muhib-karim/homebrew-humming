cask "humming" do
  version "3.9.1"
  sha256 "5947df32cab94b4f5ce90752adeabffce3dd2304bb3a57a505ee3f25fc09944e"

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
