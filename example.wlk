class Mago {
  const nombre
  const property resistenciaMagica
  const poderInnato = 1
  const objetosMagicos = []
  var puntosEnergiaMagica = 0
  var categoria

  method puntosEnergiaMagica() = puntosEnergiaMagica

  method cambiarCategoria(nuevaCategoria) {
    categoria = nuevaCategoria
  }

  method poderTotal() = objetosMagicos.sum({objeto => objeto.poder(self)}) * poderInnato

  method tieneNombrePar() = self.cantidadDeLetrasEnNombre().even()

  method cantidadDeLetrasEnNombre() = nombre.size()

  method esVencidoPor(magoRetador)= categoria.pierdeCon(magoRetador, self)

  method puntosAlPerderCon(magoRetador)= if(self.esVencidoPor(magoRetador)) categoria.puntosAOtorgar(self) else 0

  method sumarPuntosDeEnergiaMagica(cantidad) {
    puntosEnergiaMagica += cantidad
  }

  method restarPuntosDeEnergiaMagica(cantidad) {
    puntosEnergiaMagica -= cantidad
  }

  method desafiar(otroMago) {
    const puntosAOtorgar = otroMago.puntosAlPerderCon(self)
    
    self.sumarPuntosDeEnergiaMagica(puntosAOtorgar)
    otroMago.restarPuntosDeEnergiaMagica(puntosAOtorgar)
  }
}

object aprendiz {
  method pierdeCon(magoRetador, magoRetado)= magoRetado.resistenciaMagica() < magoRetador.poderTotal()

  method puntosAOtorgar(magoPerdedor) = magoPerdedor.puntosEnergiaMagica() * 0.5
}

object veterano {
  method pierdeCon(magoRetador, magoRetado)= magoRetador.poderTotal() >= magoRetado.resistenciaMagica() * 1.5

  method puntosAOtorgar(magoPerdedor) = magoPerdedor.puntosEnergiaMagica() / 4
}

object inmortales {
  method pierdeCon(magoRetador, magoRetado)= false

  method puntosAOtorgar(magoPerdedor) = 0
}

class ObjetoMagico {
  const valorBase

  method poder(mago) = valorBase + self.valorExtra(mago)

  method valorExtra(mago)
}

class Varita inherits ObjetoMagico {
  override method valorExtra(mago) = if(mago.tieneNombrePar()) valorBase * 0.5 else 0
}

class TunicaComun inherits ObjetoMagico {
  override method valorExtra(mago) = mago.resistenciaMagica() * 2
}

class TunicaEpica inherits TunicaComun {
  override method valorExtra(mago) = super(mago) + 10
}

object amuleto {
  method poder(mago)=200
}

object ojota {
  method poder(mago)= 10 * mago.cantidadDeLetrasEnNombre()
}

class Gremio {
  const miembros = #{}

  method poderTotal() = miembros.sum({miembro => miembro.poderTotal()})

  method reservaEnergiaMagica() = miembros.sum({miembro => miembro.puntosEnergiaMagica()})
  
  method resistenciaMagica() = miembros.sum({miembro => miembro.resistenciaMagica()})

  method obtenerLider() = miembros.max({miembro => miembro.poderTotal()})

  method esVencidoPor(rival) = rival.poderTotal() > self.resistenciaMagica() + self.obtenerLider().resistenciaMagica()

  method puntosAlPerderCon(rival) = if(self.esVencidoPor(rival)) self.obtenerLider().puntosAlPerderCon(rival) else 0

  method desafiar(rival) {
    const puntosAOtorgar = rival.puntosAlPerderCon(self)
    
    self.obtenerLider().sumarPuntosDeEnergiaMagica(puntosAOtorgar)
  }
}