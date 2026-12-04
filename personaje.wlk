import wollok.game.*
import juego.juego
import disparos.*

object personaje {
  const vidaMaxima = 100
  var vida = 100
  var position = game.at(14, 0)
  var posicionAnterior = game.at(14, 0)
  const objetos = []
  var mirando = arriba
  var tipoDeDisparo = disparoNormal

  method image() = "estudiante_rubio.png"

  method vida() = vida

  method vidaMaxima() = vidaMaxima

  // addVisualCharacter mueve al personaje con este mensaje:
  // antes de moverse, se guarda donde estaba
  method position() = position

  method position(nuevaPosicion) {
    self.mirarHacia(nuevaPosicion)
    posicionAnterior = position
    position = nuevaPosicion
  }

  method mirarHacia(nuevaPosicion) {
    const direcciones = [izquierda, derecha, arriba, abajo].filter({ direccion => direccion.siguiente(position) == nuevaPosicion })
    if (!direcciones.isEmpty()) mirando = direcciones.first()
  }

  method mirando() = mirando

  method disparar() {
    new DisparoPersonaje(
      position = mirando.siguiente(position),
      direccion = mirando,
      daño = tipoDeDisparo.daño(),
      imagen = tipoDeDisparo.imagen()
    ).crear()
  }

  method tipoDeDisparo() = tipoDeDisparo

  method potenciar() {
    tipoDeDisparo = disparoPotenciado
  }

  // Lo usan las paredes, la puerta cerrada y la escalera sin llave para no dejarlo pasar
  method volverAPosicionAnterior() {
    position = posicionAnterior
  }

  // El disparo no lo frena: lo choca y le hace daño (ver Disparo.chocarCon)
  method bloqueaDisparos() = false

  // Lo usan los disparos. La vida no baja de 0
  method recibirDaño(cantidad) {
    vida = (vida - cantidad).max(0)
    if (vida == 0) juego.perder()
  }

  // Lo usa el café. La vida no pasa del máximo.
  method curar(cantidad) {
    vida = (vida + cantidad).min(vidaMaxima)
  }

  // Inventario: lo que agarró (la llave se puede guardar pero no robar)
  method guardar(artefacto) {
    objetos.add(artefacto)
  }

  method perder(artefacto) {
    objetos.remove(artefacto)
  }

  method objetosRobables() = objetos.filter({ objeto => !objeto.esLlave() })

  method tieneObjetosRobables() = !self.objetosRobables().isEmpty()

  // Lo usa la escalera para decidir si lo deja pasar al nivel 2
  method tieneLlave() = objetos.any({ objeto => objeto.esLlave() })

  method puedeAbrirAscensor() = objetos.any({ objeto => objeto.abreAscensor() })

  method usarArtefacto(){
    //metodoparaseleccionarlo
  }

  // Vuelve al estado de inicio de partida (lo usa el reinicio)
  method reiniciar() {
    vida = vidaMaxima
    position = game.at(14, 0)
    posicionAnterior = game.at(14, 0)
    mirando = arriba
    tipoDeDisparo = disparoNormal
    objetos.clear()
  }
}