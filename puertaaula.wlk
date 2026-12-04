import wollok.game.*
import juego.juego

// Puerta del aula: entrar a clase es ganar.
class PuertaAula {
  const property position

  method chocarCon(personaje) {
    juego.ganar()
  }

  method bloqueaDisparos() = false
}
