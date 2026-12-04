import wollok.game.*
import personaje.personaje
import juego.juego
import botonReiniciar.botonReiniciar
import confirmarReinicio.confirmarReinicio

object controles {
  method configurar() {
    game.addVisualCharacter(personaje)
    // game.clear() saca el boton y las teclas: se vuelven a poner en cada carga de nivel
    botonReiniciar.mostrar()
    botonReiniciar.configurarEventos()
    confirmarReinicio.configurarTeclas()
    game.onCollideDo(personaje, { elemento =>
      if (!juego.terminado()) elemento.chocarCon(personaje)
    })
    keyboard.space().onPressDo({
      if (!juego.terminado()) personaje.disparar()
    })
  }
}