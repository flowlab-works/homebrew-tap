cask "noteline" do
  arch arm: "", intel: "-Intel"

  version "0.2.46"
  sha256 arm: "8a169e84bd44011d3f9f00e44fede3c5bef7f45de5eff8a0656cffe08523c024",
         intel: "61eb407d2acd683f3773a33607b3b078bfa15bbb731163b9e921972f2df7efea"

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
