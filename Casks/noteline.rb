cask "noteline" do
  arch arm: "", intel: "-Intel"

  version "0.2.45"
  sha256 arm: "9ce4a8e21d1b70e7f76f30bee18466745c15192d31ec8f2588712b22588c5e83",
         intel: "0ca46ece22898b7abfff6ebe5c13350a3b5b4ac847339f4bd4fea37b0884609d"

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
