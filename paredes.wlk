import wollok.game.*

// Una pared ocupa una sola celda y no deja pasar al personaje
class Pared{
    const property position

    method chocarCon(personaje) {
        personaje.volverAPosicionAnterior()
    }

    // Los disparos explotan contra las paredes
    method bloqueaDisparos() = true
}

object creadorDeParedes {
    const coordenadas = [
        // paredEntrada
        game.at(11, 0), game.at(11, 1), game.at(11, 2), game.at(11, 3),
        game.at(11, 4), game.at(11, 5), game.at(11, 6),
        // paredEntrada2
        game.at(11, 10), game.at(11, 11), game.at(11, 12), game.at(11, 13),
        // paredHall
        game.at(2, 0), game.at(2, 1), game.at(2, 2),
        // paredHall2
        game.at(3, 7), game.at(3, 8), game.at(3, 9), game.at(3, 10),
        game.at(3, 11), game.at(3, 12), game.at(3, 13),
        // paredHall3 
        game.at(4, 12), game.at(5, 12), game.at(6, 12), game.at(7, 12),
        game.at(8, 12), game.at(9, 12),
        // bordeEscalera 
        game.at(12, 6),
        // bordeEscalera2
        game.at(12, 9),
        // escritorioHorisontal
        game.at(8, 3), game.at(9, 3), game.at(10, 3),
        // escritorioVertical
        game.at(7, 0), game.at(7, 1), game.at(7, 2)
    ]

    method crearParedes() {
        coordenadas.forEach({ coordenada =>
            game.addVisual(new Pared(position = coordenada))
        })
    }
}