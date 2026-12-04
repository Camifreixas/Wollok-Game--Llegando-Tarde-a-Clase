import wollok.game.*
import disparos.*
import enemigosVivos.enemigosVivos
import artefactos.Tijera
import artefactos.Mate

// Superclase abstracta: todos los enemigos ocupan una celda, no se pueden atravesar y se crean igual. Lo que cambia entre tipos es la imagen y cómo atacan.
class Enemigo{
    var property position
    var vida = 30
    const dañoContacto = 0

    method image()

    method vida() = vida

    method estaVivo() = vida > 0

    // Si hay que matarlo para poder pasar de nivel
    method hayQueMatarlo() = true

    method nombreTick() = "enemigo" + self.identity()

    method crear(){
        game.addVisual(self)
        enemigosVivos.agregar(self)
    }

    method ocupa(celda) = position == celda

    method chocarCon(personaje){
        personaje.volverAPosicionAnterior()
        personaje.recibirDaño(dañoContacto)
    }

    method recibirDisparo(daño){
        if(self.estaVivo()){
            vida = (vida - daño).max(0)
            if(!self.estaVivo()) self.morir()
        }
    }

    method morir(){
        game.removeTickEvent(self.nombreTick())
        game.removeVisual(self)
        enemigosVivos.quitar(self)
        self.soltarBotin()
    }

    method soltarBotin(){}

    // Los disparos de un enemigo no frenan contra otros enemigos
    method bloqueaDisparos() = false
}

class EnemigoTirador inherits Enemigo{
    const objetivo
    const cadencia = 4000

    method imagenDisparo()

    override method crear(){
        super()
        game.onTick(cadencia, self.nombreTick(), { self.disparar() })
    }

    // La línea se calcula una sola vez al disparar: si el objetivo se mueve después, el tiro sigue de largo por esa línea (asi se puede esquivar)
    method disparar(){
        const trayectoria = new Trayectoria(origen = position, destino = objetivo.position())
        new Disparo(
            position = trayectoria.siguiente(position),
            direccion = trayectoria,
            imagen = self.imagenDisparo()
        ).crear()
    }
}

// Calculadora: queda quieta y dispara la fórmula resolvente cada cierto tiempo,
// apuntando a donde está el objetivo en el momento de disparar.
class Calculadora inherits EnemigoTirador{
    override method image() = "calculadora.png"
    override method imagenDisparo() = "resolvente.png"
}

class Patrulla{
    const limiteIzquierdo
    const limiteDerecho
    var avance = 1

    method avance() = avance

    method siguiente(posicion){
        if(self.llegaAlExtremo(posicion)){
            avance = -avance
        }
        return game.at(posicion.x() + avance, posicion.y())
    }

    method llegaAlExtremo(posicion) =
        posicion.x() + avance < limiteIzquierdo || posicion.x() + avance > limiteDerecho
}

// Perro de la facu: patrulla una fila de lado a lado, rebotando en los extremos (paredes)
class Perro inherits Enemigo{
    const patrulla
    const velocidad = 400
    const robados = []

    override method image() = if(patrulla.avance() > 0) "perro_izquierda.png" else "perro_derecha.png"

    method robados() = robados

    override method crear(){
        super()
        game.onTick(velocidad, self.nombreTick(), { self.mover() })
    }

    method mover(){
        position = patrulla.siguiente(position)
    }

    override method chocarCon(personaje){
        super(personaje)
        self.robarA(personaje)
    }

    method robarA(personaje){
        if(personaje.tieneObjetosRobables()){
            const objeto = self.elegirQueRobar(personaje.objetosRobables())
            personaje.perder(objeto)
            robados.add(objeto)
            game.say(self, "¡Guau! Me robé " + objeto.nombre())
        }
    }

    method elegirQueRobar(robables) = robables.max({ objeto => objeto.interesParaElPerro() })

    override method recibirDisparo(daño){}

    // El perro es invulnerable: no hace falta matarlo para pasar de nivel
    override method hayQueMatarlo() = false
}

class Paloma inherits Enemigo(vida = 30, dañoContacto = 10){
    const objetivo
    const velocidad = 900
    const limiteIzquierdo = 12

    override method image() = "paloma.png"

    override method crear(){
        super()
        game.onTick(velocidad, self.nombreTick(), { self.mover() })
    }

    method mover(){
        if(!self.ocupa(objetivo.position())){
            const siguiente = self.siguientePaso()
            if(siguiente == objetivo.position()) objetivo.recibirDaño(dañoContacto) else position = siguiente
        }
    }

    method siguientePaso(){
        const paso = new Trayectoria(origen = position, destino = objetivo.position()).siguiente(position)
        return game.at(paso.x().max(limiteIzquierdo), paso.y())
    }

    override method soltarBotin(){
        new Tijera(position = position).crear()
    }
}

class Bedel inherits EnemigoTirador(vida = 60, dañoContacto = 15, cadencia = 1800){
    const patrulla
    const velocidad = 600

    override method image() = "bedel.png"
    override method imagenDisparo() = "ausente.png"

    method nombreTickMovimiento() = "bedelCamina" + self.identity()

    override method crear(){
        super()
        game.onTick(velocidad, self.nombreTickMovimiento(), { self.mover() })
    }

    method mover(){
        position = patrulla.siguiente(position)
    }

    override method morir(){
        game.removeTickEvent(self.nombreTickMovimiento())
        super()
    }

    override method soltarBotin(){
        new Mate(position = position).crear()
    }
}

// Boss del Nivel 2: la Maxi Medialuna custodia la puerta del aula.
// Su dibujo mide 2x2 celdas y `position` es la esquina inferior izquierda.
// No se puede atravesar y al tocarla saca vida; además dispara hacia donde está el personaje.
// Si el dibujo se ve más grande o más chico en pantalla, solo hay que cambiar `ancho` y `alto`.
class MaxiMedialuna inherits EnemigoTirador(vida = 1000, dañoContacto = 20, cadencia = 1500){
    const ancho = 2
    const alto = 2
    const cuerpo = []

    override method image() = "maxi_medialuna.png"
    override method imagenDisparo() = "medialuna_disparo.png"

    override method crear(){
        super()
        self.crearCuerpo()
    }

    // El dibujo ocupa varias celdas: las que no son la de `position` se cubren con cuerpos invisibles
    method crearCuerpo(){
        (0 .. ancho - 1).forEach({ dx =>
            (0 .. alto - 1).forEach({ dy =>
                if(dx != 0 || dy != 0){
                    const parte = new CuerpoEnemigo(enemigo = self, position = game.at(position.x() + dx, position.y() + dy))
                    cuerpo.add(parte)
                    game.addVisual(parte)
                }
            })
        })
    }

    override method ocupa(celda) =
        celda.x().between(position.x(), position.x() + ancho - 1) &&
        celda.y().between(position.y(), position.y() + alto - 1)

    override method morir(){
        super()
        cuerpo.forEach({ parte => game.removeVisual(parte) })
    }
}

// Parte invisible del cuerpo de un enemigo grande: al tocarla es como tocar al enemigo
class CuerpoEnemigo{
    const enemigo
    const property position

    method chocarCon(personaje){
        enemigo.chocarCon(personaje)
    }

    method bloqueaDisparos() = false
}

// Bicho del laboratorio: se mueve por el laberinto y va sacando de un corazon si lo tocas
class Bicho inherits Enemigo {
    const objetivo
    const velocidad = 1000
    const enfriamiento = 1500
    var puedeGolpear = true
    var anterior = game.at(0, 0) // se pisa en crear()

    override method crear(){
        super()
        anterior = position
        game.onTick(velocidad, self.nombreTick(), { self.mover() })
    }

    method mover(){
        const vecinas = [izquierda, derecha, arriba, abajo].map({ direccion => direccion.siguiente(position) })
        if(vecinas.contains(objetivo.position())){
            self.golpear(objetivo)
        } else {
            const libres = vecinas.filter({ celda => self.puedeIr(celda) })
            const sinVolver = libres.filter({ celda => celda != anterior })
            const elegibles = if(sinVolver.isEmpty()) libres else sinVolver
            if(!elegibles.isEmpty()){
                anterior = position
                position = elegibles.anyOne()
            }
        }
    }

    // Una celda es transitable si esta dentro del tablero y no hay nada que bloquee 
    method puedeIr(celda) =
        celda.x().between(0, game.width() - 1) && celda.y().between(0, game.height() - 1)
        && game.getObjectsIn(celda).all({ objeto => !objeto.bloqueaDisparos() })
        && enemigosVivos.en(celda).isEmpty()

    method golpear(personaje){
        if(puedeGolpear){
            puedeGolpear = false
            personaje.recibirDaño(dañoContacto)
            game.schedule(enfriamiento, { puedeGolpear = true })
        }
    }

    override method chocarCon(personaje){
        personaje.volverAPosicionAnterior()
        self.golpear(personaje)
    }
}

class Bug inherits Bicho(vida = 20, dañoContacto = 35) {
    override method image() = "bug.png"
}

class Virus inherits Bicho(vida = 30, dañoContacto = 35, velocidad = 300) {
    override method image() = "virus.png"
}