cask "betodicta" do
  version :latest
  sha256 :no_check

  url "https://github.com/btoaldas/BetoDicta/releases/latest/download/BetoDicta.dmg"
  name "BetoDicta"
  desc "Dictado por voz para macOS en español latino"
  homepage "https://betodicta.eztic.ec/"

  # La app se actualiza sola desde dentro (revisa GitHub al abrir). Con esto,
  # `brew upgrade` no pelea con ese mecanismo; para forzar por brew usa
  # `brew upgrade --greedy` o `brew reinstall`.
  auto_updates true

  app "BetoDicta.app"

  caveats <<~EOS
    Instalar siempre trae el ULTIMO release (version :latest).

    Si ya tenias BetoDicta instalada a mano y brew se queja ("already an App"),
    adóptala con:
      brew install --cask --force btoaldas/tap/betodicta

    Para traer la ultima por brew mas adelante (version :latest no "sube" sola):
      brew upgrade --cask --greedy      # o: brew reinstall --cask btoaldas/tap/betodicta
    De todos modos la app se ACTUALIZA SOLA desde dentro (te avisa al abrir y,
    si activas Autoactualizar en Avanzado, se instala sola).

    Firma propia (no App Store). Si macOS la bloquea al abrir, permite:
    Ajustes del Sistema -> Privacidad y seguridad -> "Abrir de todos modos"
    (una sola vez). Para saltarte el aviso, instala sin cuarentena:
      brew install --cask --no-quarantine btoaldas/tap/betodicta
  EOS
end
