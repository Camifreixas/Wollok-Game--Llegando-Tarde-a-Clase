import wollok.game.*
import personaje.personaje
import controles.controles
import enemigosVivos.enemigosVivos
import hud.hud
import paredes.Pared

class Nivel {
  method fondo()
  method crearElementos()

  method llegadaPorEscalera()
  method llegadaPorAscensor()

  method subirPorEscalera() {
    self.cargar(self.llegadaPorEscalera())
  }

  method subirPorAscensor() {
    self.cargar(self.llegadaPorAscensor())
  }

  method cargar(llegada) {
    game.clear()
    enemigosVivos.vaciar()

    game.boardGround(self.fondo())
    game.addVisual(new Fondo(image = self.fondo()))

    self.crearElementos()

    personaje.position(llegada)
    controles.configurar()
    hud.mostrar()
  }

  // Las paredes y los muebles no se ven (ya están dibujados en el fondo): solo frenan al personaje y a las balas.
  // Pone una pared en cada celda del rectángulo [desdeX..hastaX] x [desdeY..hastaY]
  method bloquear(desdeX, hastaX, desdeY, hastaY) {
    (desdeX .. hastaX).forEach({ x =>
      (desdeY .. hastaY).forEach({ y =>
        game.addVisual(new Pared(position = game.at(x, y)))
      })
    })
  }
}

class Fondo {
  const property image

  method position() = game.at(0, 0)
  method chocarCon(personaje) {}
  method bloqueaDisparos() = false
}
