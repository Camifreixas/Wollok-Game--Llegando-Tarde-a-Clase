object enemigosVivos {
  const enemigos = []

  method agregar(enemigo) {
    enemigos.add(enemigo)
  }

  method quitar(enemigo) {
    enemigos.remove(enemigo)
  }

  method vaciar() {
    enemigos.clear()
  }

  method todos() = enemigos

  method quedanPorMatar() = enemigos.any({ enemigo => enemigo.hayQueMatarlo() })

  method en(celda) = enemigos.filter({ enemigo => enemigo.ocupa(celda) })
}