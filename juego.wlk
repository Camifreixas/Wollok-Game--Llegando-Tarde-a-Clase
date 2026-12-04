import wollok.game.*
import personaje.personaje
import mapa.mapa

// Estado general de la partida: ganó, perdió o sigue jugando.
// El estado se guarda en variables, así se puede testear sin abrir la ventana.
object juego {
  var terminado = false
  var gano = false

  method terminado() = terminado
  method gano() = gano

  method ganar() {
    self.terminar(true)
  }

  method perder() {
    self.terminar(false)
  }

  // Solo cuenta el primer final: si ya terminó, no se pisa (ej: perder y después ganar)
  method terminar(victoria) {
    if (!terminado) {
      terminado = true
      gano = victoria
      // Se difiere un instante porque esto puede llamarse en medio de una colisión
      game.schedule(10, { self.mostrarPantallaFinal() })
    }
  }

  // game.clear() saca todo (visuales, ticks y colisiones): enemigos y balas se detienen
  method mostrarPantallaFinal() {
    game.clear()
    game.addVisual(pantallaFinal)
  }

  // Vuelve a empezar desde la entrada, como si se abriera el juego de nuevo
  method reiniciar() {
    terminado = false
    gano = false
    personaje.reiniciar()
    mapa.cargar()
  }
}

object pantallaFinal {
  method position() = game.at(0, 0)
  method image() = if (juego.gano()) "ganar.png" else "perder.png"
  method chocarCon(personaje) {}
  method bloqueaDisparos() = false
}