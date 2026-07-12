cask "betodicta" do
  version :latest
  sha256 :no_check

  url "https://github.com/btoaldas/BetoDicta/releases/latest/download/BetoDicta.dmg"
  name "BetoDicta"
  desc "Dictado por voz para macOS en español latino"
  homepage "https://betodicta.eztic.ec/"

  app "BetoDicta.app"

  caveats <<~EOS
    BetoDicta viene con firma propia (no App Store). Si macOS la bloquea al
    abrir, permite: Ajustes del Sistema -> Privacidad y seguridad -> "Abrir
    de todos modos" (una sola vez).

    Para saltarte ese aviso, instala sin cuarentena:
      brew install --cask --no-quarantine btoaldas/tap/betodicta

    La app se actualiza sola desde dentro (Verificar actualizacion).
  EOS
end
