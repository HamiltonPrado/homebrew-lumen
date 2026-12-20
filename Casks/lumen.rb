cask "lumen" do
  version "3.9.4"
  sha256 "e7090097df257a4f6f3e0f1f214c74d5bf6b328027ed1fd379a1fa5f27236bcc"

  url "https://github.com/HamiltonPrado/lumen-mac/releases/download/v#{version}/Lumen-#{version}.dmg"
  name "Lumen"
  desc "Lightweight, ad-free YouTube app"
  homepage "https://hamiltonprado.github.io/lumen-mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # a app avisa e instala as versões novas sozinha
  auto_updates true
  depends_on macos: :tahoe

  app "Lumen.app"

  zap trash: [
    "~/Library/Application Support/TubeLimpo",
    "~/Library/Caches/local.tubelimpo.mac",
    "~/Library/HTTPStorages/local.tubelimpo.mac",
    "~/Library/HTTPStorages/local.tubelimpo.mac.binarycookies",
    "~/Library/Logs/Lumen",
    "~/Library/Preferences/local.tubelimpo.mac.plist",
    "~/Library/WebKit/local.tubelimpo.mac",
  ]

  caveats <<~EOS
    Lumen is not signed by a registered Apple developer, so macOS blocks it the first time.
    Open it once, then go to System Settings → Privacy & Security and click "Open Anyway".

    O Lumen não está assinado por um programador registado na Apple. Da primeira vez,
    abre-o e vai a Definições do Sistema → Privacidade e Segurança → "Abrir na mesma".
  EOS
end
