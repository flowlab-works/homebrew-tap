cask "noteline" do
  arch arm: "", intel: "-Intel"

  version "0.2.44"
  sha256 arm: "58e3544ab63e15dccce6235dd17a91a4317972484023fae01215e707e583acd2",
         intel: "d9d96522be86290ca6c6703660b8f7b8cadddafd40f9358d66226cc01492b511"

  url "https://github.com/flowlab-works/noteline-releases/releases/download/v#{version}/Noteline#{arch}.dmg"
  name "Noteline"
  desc "Markdown note editor with offline Word and PDF export"
  homepage "https://noteline.io/"

  auto_updates true
  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :monterey
  end

  app "Noteline.app"

  caveats do
    "A paid license is required after the trial. See https://noteline.io/pricing."
  end
end
