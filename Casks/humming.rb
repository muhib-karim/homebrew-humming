cask "humming" do
  version "3.9.0"
  sha256 "f7761f524517be5f517dff3d6588f04c0979d61a7bed79eb5afcc8c80b51c57f"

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
