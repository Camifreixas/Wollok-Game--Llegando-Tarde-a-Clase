import wollok.game.*
import explosion.Explosion
import enemigosVivos.enemigosVivos

// Direcciones: todas entienden "siguiente(posicion)" (polimorfismo)
object izquierda { method siguiente(posicion) = posicion.left(1) }
object derecha { method siguiente(posicion) = posicion.right(1) }
object arriba { method siguiente(posicion) = posicion.up(1) }
object abajo { method siguiente(posicion) = posicion.down(1) }

// La bala va hacia la posicion del personaje en el momento en el que se dispara
class Trayectoria {
    const origen
    const destino

    method dx() = destino.x() - origen.x()
    method dy() = destino.y() - origen.y()

    method paso(numero) = if(numero > 0) 1 else -1

    method siguiente(posicion){
        const dx = self.dx()
        const dy = self.dy()
        if(dx == 0 && dy == 0){
            // el destino es el mismo origen: no hay a dónde apuntar, cae hacia abajo
            return posicion.down(1)
        }
        if(dx.abs() >= dy.abs()){
            const x = posicion.x() + self.paso(dx)
            return game.at(x, origen.y() + ((x - origen.x()) * dy / dx).round())
        }
        const y = posicion.y() + self.paso(dy)
        return game.at(origen.x() + ((y - origen.y()) * dx / dy).round(), y)
    }
}

class Disparo {
    var property position
    const direccion
    const imagen
    const daño = 10
    const velocidad = 400   // milisegundos por celda: más alto = más lento
    var activo = true

    method image() = imagen

    method nombreTick() = "disparo" + self.identity()

    method crear(){
        // si nace afuera del tablero o adentro de una pared no se agrega
        if(self.dentroDelTablero() && !self.hayObstaculoEn(position)){
            game.addVisual(self)
            game.onTick(velocidad, self.nombreTick(), { self.avanzar() })
        } else {
            activo = false
        }
    }

    method activo() = activo

    method avanzar(){
        const siguiente = direccion.siguiente(position)
        if(self.hayObstaculoEn(siguiente)){
            self.explotar()
        } else {
            position = siguiente
            if(!self.dentroDelTablero()){
                self.desaparecer()
            }
        }
    }

    method dentroDelTablero() =
        position.x().between(0, game.width() - 1) && position.y().between(0, game.height() - 1)

    // Cualquier cosa de esa celda que bloquee disparos (pared, puerta cerrada)
    method hayObstaculoEn(celda) =
        game.getObjectsIn(celda).any({ objeto => objeto.bloqueaDisparos() })

    method chocarCon(personaje){
        if(activo){
            self.explotar()
            personaje.recibirDaño(daño)
        }
    }

    method explotar(){
        if(activo){
            new Explosion(position = position).crear()
            self.desaparecer()
        }
    }

    method desaparecer(){
        if(activo){
            activo = false
            game.removeTickEvent(self.nombreTick())
            game.removeVisual(self)
        }
    }

    method bloqueaDisparos() = false
}

class DisparoPersonaje inherits Disparo(imagen = "bollo_papel.png", velocidad = 120) {

    override method crear(){
        super()
        self.impactarSiHayEnemigo()
    }

    override method avanzar(){
        self.impactarSiHayEnemigo()
        if(self.activo()){
            super()
            self.impactarSiHayEnemigo()
        }
    }

    method impactarSiHayEnemigo(){
        if(self.activo()){
            const alcanzados = enemigosVivos.en(position)
            if(!alcanzados.isEmpty()){
                alcanzados.forEach({ enemigo => enemigo.recibirDisparo(daño) })
                self.explotar()
            }
        }
    }

    override method chocarCon(personaje){}
}

object disparoNormal {
    method daño() = 10
    method imagen() = "bollo_papel.png"
}

object disparoPotenciado {
    method daño() = 25
    method imagen() = "bollo_papel_potenciado.png"
}
