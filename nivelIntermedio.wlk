import wollok.game.*
import personaje.personaje
import niveles.Nivel
import escalera.Escalera
import enemigos.Bedel
import enemigos.Patrulla
import laboratorio.laboratorio

object nivelIntermedio inherits Nivel {

  override method fondo() = "nivel_intermedio.png"

  override method llegadaPorEscalera() = game.at(12, 8)

  override method llegadaPorAscensor() = self.llegadaPorEscalera()

  override method crearElementos() {
    self.crearParedes()
    self.crearSalida()
    self.crearEnemigos()
  }

  method crearSalida() {
    (1 .. 4).forEach({ x =>
      (9 .. 10).forEach({ y => game.addVisual(new Escalera(position = game.at(x, y), destino = laboratorio)) })
    })
  }

  method crearEnemigos() {
    const bedel = new Bedel(
      position = game.at(1, 2),
      objetivo = personaje,
      patrulla = new Patrulla(limiteIzquierdo = 1, limiteDerecho = 8)
    )
    bedel.crear()
  }

  method crearParedes() {
    self.bloquear(0, 15, 11, 13)
    self.bloquear(0, 15, 0, 0)
    // Paredes laterales
    self.bloquear(0, 0, 1, 10)
    self.bloquear(15, 15, 1, 10)
    self.bloquear(5, 10, 4, 10)
    self.bloquear(11, 14, 9, 10)
    self.bloquear(1, 1, 1, 1)
    self.bloquear(14, 14, 1, 1)
    self.bloquear(4, 4, 8, 8)
    self.bloquear(11, 11, 4, 4)
    self.bloquear(12, 13, 5, 5)
  }
}