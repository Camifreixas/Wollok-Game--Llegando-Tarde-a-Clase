import wollok.game.*
import personaje.personaje
import niveles.Nivel
import escalera.Escalera
import enemigos.Bug
import enemigos.Virus
import artefactos.Cafe
import nivel2.nivel2

// Laboratorio de informatica: un laberinto de filas de compus con bugs y virus dando vueltas.
// Para subir hay que matar a todos y tener la llave.
object laboratorio inherits Nivel {

  override method fondo() = "nivel_laboratorio.png"

  override method llegadaPorEscalera() = game.at(3, 1)

  override method llegadaPorAscensor() = self.llegadaPorEscalera()

  override method crearElementos() {
    self.crearParedes()
    self.crearSalida()
    self.crearCafe()
    self.crearEnemigos()
  }

  method crearSalida() {
    (13 .. 14).forEach({ x =>
      (9 .. 10).forEach({ y => game.addVisual(new Escalera(position = game.at(x, y), destino = nivel2)) })
    })
  }

  method crearCafe() {
    new Cafe(position = game.at(8, 6)).crear()
  }

  method crearEnemigos() {
    [game.at(10, 10), game.at(3, 8), game.at(12, 6)].forEach({ celda =>
      new Bug(position = celda, objetivo = personaje).crear()
    })
    [game.at(6, 6), game.at(10, 4)].forEach({ celda =>
      new Virus(position = celda, objetivo = personaje).crear()
    })
  }

  method crearParedes() {
    // Marco: pared de arriba, de abajo y laterales
    self.bloquear(0, 15, 11, 13)
    self.bloquear(0, 15, 0, 0)
    self.bloquear(0, 0, 1, 10)
    self.bloquear(15, 15, 1, 10)
    // Filas de PCs (de arriba hacia abajo); los huecos son los pasos entre pasillos
    self.bloquear(1, 2, 9, 9)
    self.bloquear(4, 10, 9, 9)
    self.bloquear(12, 12, 9, 9)
    self.bloquear(1, 4, 7, 7)
    self.bloquear(6, 12, 7, 7)
    self.bloquear(14, 14, 7, 7)
    self.bloquear(1, 1, 5, 5)
    self.bloquear(3, 11, 5, 5)
    self.bloquear(13, 14, 5, 5)
    self.bloquear(1, 3, 3, 3)
    self.bloquear(5, 8, 3, 3)
    self.bloquear(10, 14, 3, 3)
    // Escalera de entrada (dibujada abajo a la izquierda): decoracion, de donde arranca el personaje
    self.bloquear(1, 2, 1, 2)
    // Racks de servidores que cortan los pasillos
    self.bloquear(7, 7, 8, 8)
    self.bloquear(9, 9, 6, 6)
    self.bloquear(6, 6, 4, 4)
  }
}