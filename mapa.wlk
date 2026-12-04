import wollok.game.*
import controles.controles
import hud.hud
import enemigosVivos.enemigosVivos
import paredes.creadorDeParedes
import puerta.Puerta
import artefactos.Llave
import artefactos.posion
import enemigos.Perro
import enemigos.Calculadora
import enemigos.Paloma
import nivel2.nivel2
import nivelIntermedio.nivelIntermedio
import enemigos.Patrulla
import personaje.personaje
import ascensor.Ascensor
import escalera.Escalera
import puerta.PuertasJuntas

object mapa{
    // Arma la entrada desde cero. Lo usa el reinicio (al empezar el juego se usa crearMapa desde el programa)
    method cargar(){
        game.clear()
        enemigosVivos.vaciar()
        game.boardGround("entrada_utn.png")
        self.crearMapa()
        controles.configurar()
        hud.mostrar()
    }

    method crearMapa(){
        //paredes
        creadorDeParedes.crearParedes()

        //puertas: la puerta de vidrio se dibuja en 3 celdas (y = 7, 8 y 9) y se abren todas juntas con la llave
        const puertaCerrada = new PuertasJuntas(puertas = [7, 8, 9].map({ y => new Puerta(position = game.at(11, y)) }))
        puertaCerrada.crear()

        //llave
        const llave = new Llave(puerta = puertaCerrada, position = game.at(14, 12))
        llave.crear()

        //escalera (hace falta la llave para pasar)
        const celdasEscalera = [game.at(0, 0), game.at(1, 0), game.at(0, 1), game.at(1, 1), game.at(0, 2), game.at(1, 2)]
        celdasEscalera.forEach({ celda => game.addVisual(new Escalera(position = celda, destino = nivelIntermedio)) })

        [0, 1].forEach({ x =>
            [11, 12].forEach({ y => game.addVisual(new Ascensor(position = game.at(x, y), destino = nivel2)) })
        })

        //posion
        posion.crear()

        //enemigos
        self.crearEnemigos()
    }

    method crearEnemigos(){
        // El perro aparece en todos los niveles.
        // Patrulla la fila del medio del mapa lateralmente
        const perro = new Perro(position = game.at(4, 7), patrulla = new Patrulla(limiteIzquierdo = 4, limiteDerecho = 10))
        perro.crear()

        // La calculadora queda fija arriba en el medio del mapa, y le dispara al personaje
        const calculadora = new Calculadora(position = game.at(7, 11), objetivo = personaje)
        calculadora.crear()

        const paloma = new Paloma(position = game.at(13, 4), objetivo = personaje)
        paloma.crear()
    }
}