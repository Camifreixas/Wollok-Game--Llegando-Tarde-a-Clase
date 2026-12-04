import wollok.game.*

class Artefacto{

    var property position 
    //metodos
    method image()
    method crear(){
        game.addVisual(self)
    }
    method usar(personaje)
    // Al pisarlo, el personaje lo agarra y lo usa
    method chocarCon(personaje){
        self.usar(personaje)
        game.removeVisual(self)
        personaje.guardar(self)
    }
    // El perro no puede robar la llave
    method esLlave() = false

    method abreAscensor() = false

    method nombre()

    method interesParaElPerro() = 1

    // Los disparos pasan por encima de los artefactos
    method bloqueaDisparos() = false


}
class Llave inherits Artefacto{
    const puerta 
    override method image() = "llave.png"
    override method esLlave() = true
    override method nombre() = "la llave"
    override method usar(personaje) {
        puerta.abrir()
       
    }

}
// Cafe: cura 20 de vida. Se puede poner en cualquier nivel con new Cafe(position = ...).crear()
class Cafe inherits Artefacto {
    const vida = 20
    override method image() = "cafe.png"
    override method nombre() = "el café"

    override method usar(personaje) {
        personaje.curar(vida)
    }
}

object posion inherits Cafe(position = game.at(4, 5)) {
}

class Tijera inherits Artefacto{
    override method image() = "tijera.png"
    override method abreAscensor() = true
    override method nombre() = "la tijera"
    override method interesParaElPerro() = 10
    override method usar(personaje) {
        game.say(personaje, "¡Con esta tijera puedo abrir el ascensor!")
    }
}

class Mate inherits Artefacto{
    override method image() = "mate.png"
    override method nombre() = "el mate"
    override method usar(personaje) {
        personaje.potenciar()
        game.say(personaje, "¡Un mate! Ahora mis disparos pegan más fuerte")
    }
}