import wollok.game.*
import personaje.personaje
import niveles.Nivel
import puertaaula.PuertaAula
import enemigos.MaxiMedialuna

// Nivel 2: el buffet. El fondo (nivel2_buffet.png) mide 768x672, igual que el tablero (16x14 celdas).
// Coordenadas: x de izquierda a derecha (0..15), y de abajo hacia arriba (0..13).
object nivel2 inherits Nivel {

  override method fondo() = "nivel2_buffet.png"

  override method llegadaPorEscalera() = game.at(13, 3)

  override method llegadaPorAscensor() = game.at(1, 1)

  override method crearElementos() {
    self.crearParedes()
    self.crearPuertaAula()
    self.crearEnemigos()
  }

  // La Maxi Medialuna (2x2 celdas) custodia la puerta: ocupa x=8..9, y=9..10.
  // Queda libre la columna x=7 para llegar a la puerta, esquivando sus disparos.
  method crearEnemigos() {
    const maxi = new MaxiMedialuna(position = game.at(8, 9), objetivo = personaje)
    maxi.crear()
  }

  // Puerta del aula (condición de victoria): son las dos hojas de la puerta de madera
  method crearPuertaAula() {
    [7, 8].forEach({ x => game.addVisual(new PuertaAula(position = game.at(x, 11))) })
  }

  method crearParedes() {
    // Borde inferior (con el ascensor dibujado)
    self.bloquear(0, 15, 0, 0)
    // Pared de arriba, dejando libre el hueco de la puerta del aula (x = 7 y 8)
    self.bloquear(0, 6, 11, 11)
    self.bloquear(9, 15, 11, 11)
    // Paredes laterales
    self.bloquear(0, 0, 1, 10)
    self.bloquear(15, 15, 1, 10)
    // Mostrador del buffet
    self.bloquear(1, 4, 8, 9)
    // Las dos mesas con sillas
    self.bloquear(10, 12, 7, 7)
    self.bloquear(10, 12, 4, 4)
    // Las dos plantas de la derecha
    self.bloquear(14, 14, 10, 10)
    self.bloquear(14, 14, 4, 4)
    // La escalera de abajo a la derecha
    self.bloquear(12, 14, 1, 2)
  }
}
