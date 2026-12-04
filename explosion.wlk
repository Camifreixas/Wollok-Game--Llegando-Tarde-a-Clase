import wollok.game.*

// Dibujos que aparecen donde choca un disparo. Pasa por 3 imagenes y se borra sola.
class Explosion {
    const property position
    const imagenes = ["explosion_1.png", "explosion_2.png", "explosion_3.png"]
    const velocidad = 90
    var cuadro = 0

    method image() = imagenes.get(cuadro)

    method nombreTick() = "explosion" + self.identity()

    method crear(){
        game.addVisual(self)
        game.onTick(velocidad, self.nombreTick(), { self.siguienteCuadro() })
    }

    method siguienteCuadro(){
        cuadro += 1
        if(cuadro >= imagenes.size()){
            self.terminar()
        }
    }

    method terminar(){
        game.removeTickEvent(self.nombreTick())
        game.removeVisual(self)
    }

    // El personaje puede pisarla sin que pase nada (el juego le manda chocarCon a todo lo que toca)
    method chocarCon(personaje){}

    method bloqueaDisparos() = false
}