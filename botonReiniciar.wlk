import wollok.game.*
import juego.juego
import confirmarReinicio.confirmarReinicio
object botonReiniciar {
    // Arriba a la izquierda, al lado de los 3 corazones (que ocupan x = 0, 1 y 2 de la fila de arriba, y = 13).
    // Posicion fija a proposito: game.height() todavia vale 5 cuando se crea este objeto (el tablero se configura despues).
    var property position = game.at(3, 13)
    method image() = "reiniciar.png"

    method mostrar() {
      game.addVisual(self)
    }

   method configurarEventos() {
    keyboard.r().onPressDo({
      if (!juego.terminado()) {
        confirmarReinicio.mostrar()
      }
    })
  }

    method chocarCon(personaje) {}
    method bloqueaDisparos() = false   // para que no pueda interactuar con los objetos del juego

}