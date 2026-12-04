import wollok.game.*
import enemigosVivos.enemigosVivos

// Una escalera ocupa una sola celda; si la escalera dibujada ocupa varias, se crea una por celda.
class Escalera {
  const property position
  const destino

  // PNG transparente de 48x48: el dibujo de la escalera ya esta en el fondo
  method image() = "escalera.png"

  // Para pasar hace falta la llave y haber matado a todos los enemigos (menos el perro)
  method puedePasar(personaje) = personaje.tieneLlave() && !enemigosVivos.quedanPorMatar()

  method chocarCon(personaje) {
    if (self.puedePasar(personaje)) {
      // Se difiere un instante porque cargar() hace game.clear() y esto corre en medio de una colision
      game.schedule(10, { destino.subirPorEscalera() })
    } else {
      personaje.volverAPosicionAnterior()
      // Si ya tiene la llave, lo que falta son los enemigos asi que se lo avisamos
      if (personaje.tieneLlave()) game.say(personaje, "Primero tengo que sacarme de encima a los enemigos")
    }
  }

  // Los disparos explotan contra la escalera, igual que contra una pared
  method bloqueaDisparos() = true
}