import wollok.game.*
import juego.juego

class Ascensor{
    const property position
    const destino
    const daño = 70
    const probabilidad = 70
    const suerte = azar
    var usado = false

    method chocarCon(personaje){
        if(personaje.puedeAbrirAscensor()) self.subir(personaje) else personaje.volverAPosicionAnterior()
    }

    method subir(personaje){
        if(!usado){
            usado = true
            if(suerte.sale(probabilidad)) personaje.recibirDaño(daño)
            if(!juego.terminado()) game.schedule(10, { destino.subirPorAscensor() })
        }
    }

    // Los disparos no pasan por encima del ascensor
    method bloqueaDisparos() = true
}

object azar {
    method sale(probabilidad) = 0.randomUpTo(100) < probabilidad
}
