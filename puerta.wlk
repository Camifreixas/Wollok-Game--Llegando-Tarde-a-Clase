import wollok.game.*

// Una puerta ocupa una sola celda. Mientras esta cerrada no deja pasar
class Puerta{
    const property position
    var property cerrada = true

    method crear(){
        game.addVisual(self)
    }

    method abrir(){
        cerrada = false
        game.removeVisual(self)
    }

    method chocarCon(personaje) {
        if(cerrada){
            personaje.volverAPosicionAnterior()
        }
    }

    // Cerrada frena los disparos igual que una pared
    method bloqueaDisparos() = cerrada
}

// Varias puertas que funcionan como una sola: se crean y se abren juntas.
// Sirve para la puerta de vidrio de la entrada, que se dibuja en 3 celdas.
class PuertasJuntas {
    const puertas

    method crear() {
        puertas.forEach({ puerta => puerta.crear() })
    }

    method abrir() {
        puertas.forEach({ puerta => puerta.abrir() })
    }
}