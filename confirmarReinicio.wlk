import wollok.game.*
import juego.juego

object confirmarReinicio {
  // La imagen mide 672x384 (14x8 celdas): en (1, 3) queda justo en el centro del tablero de 16x14
  var property position = game.at(1, 3)
  var activo = false
  method image() = "confirmarreinicio.png"
  method estaActivo() = activo

  method mostrar() {
    if (!activo) {
      game.addVisual(self)
      activo = true
    }
  }

  method ocultar() {
    if (activo) {
      game.removeVisual(self)
      activo = false
    }
  }

  // Se llama desde controles.configurar(): una sola vez por carga de nivel.
  // game.clear() se lleva el cartel y las teclas, asi que tambien se apaga `activo`.
  method configurarTeclas() {
    activo = false

    // S para confirmar el reinicio
    keyboard.s().onPressDo({
      if (activo) {
        self.ocultar()
        juego.reiniciar()
      }
    })

    // N para cancelar y seguir jugando
    keyboard.n().onPressDo({
      if (activo) {
        self.ocultar()
      }
    })
  }

  method chocarCon(personaje) {}
  method bloqueaDisparos() = false
}