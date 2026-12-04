import wollok.game.*
import personaje.personaje

// Tres corazones en la esquina superior izquierda.
// Vida >= 66: 3 corazones | >= 33: 2 | entre 1 y 32: 1 | 0: ninguno
object hud {
  const corazones = [
    new Corazon(indice = 0, position = game.at(0, 13)),
    new Corazon(indice = 1, position = game.at(1, 13)),
    new Corazon(indice = 2, position = game.at(2, 13))
  ]

  // Hay que llamarlo una vez al iniciar y otra después de cada game.clear() (ej: nivel 2)
  method mostrar() {
    corazones.forEach({ corazon => corazon.reiniciar() })
    self.actualizar()
    game.onTick(100, "actualizarHud", { self.actualizar() })
  }

  method actualizar() {
    const cantidad = self.corazonesVisibles()
    corazones.forEach({ corazon =>
      if (corazon.indice() < cantidad) corazon.mostrar() else corazon.ocultar()
    })
  }

  method corazonesVisibles() = self.corazonesPara(personaje.vida())

  method corazonesPara(vida) {
    if (vida >= 66) return 3
    if (vida >= 33) return 2
    if (vida > 0) return 1
    return 0
  }
}

class Corazon {
  const property indice
  const property position
  var visible = false

  method image() = "corazon.png"

  method mostrar() {
    if (!visible) {
      game.addVisual(self)
      visible = true
    }
  }

  method ocultar() {
    if (visible) {
      game.removeVisual(self)
      visible = false
    }
  }

  // Después de un game.clear() el corazón ya no está en pantalla
  method reiniciar() {
    visible = false
  }

  method chocarCon(personaje) {}
  method bloqueaDisparos() = false
}
