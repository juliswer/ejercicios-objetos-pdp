class Dragon {
  const property apodo
  var nivel = 1
  var especie
  const nivelMaximo = 60
  var tieneDomador

  method nivel() = nivel

  method subirDeNivel() {
    self.validarNivelMaximo()
    nivel += 1
    especie.evolucionarSiCorresponde(self)
  }

  method cambiarDeEspecie(nuevaEspecie) {
    especie = nuevaEspecie
  }

  method validarNivelMaximo() {
    if(self.estaEnNivelMaximo()) throw new DomainException(message="")
  }

  method estaEnNivelMaximo()= nivel == nivelMaximo

  method esSalvaje() = not tieneDomador

  method estaEnPrimeraEtapa() = especie.esEvolucionInicial()

  method noMasSalvaje() {
    tieneDomador = true
  }

  method recibirGema() = especie.recibirGema()
}

class Especie {
  method esEvolucionInicial()
  method evolucionarSiCorresponde(dragon)
  method recibirGema() {
    throw new DomainException(message="")
  }
}

class EspecieFinal inherits Especie {
  override method esEvolucionInicial() = false
  override method evolucionarSiCorresponde(dragon) {}
}

class EspecieQueEvoluciona inherits Especie {
  const property esEvolucionInicial
  const especieObjetivo

  override method esEvolucionInicial() = esEvolucionInicial
}

class EspecieQueEvolucionaPorNivel inherits EspecieQueEvoluciona {
  const nivelDeEvolucion

  override method evolucionarSiCorresponde(dragon) {
    if(dragon.nivel() == nivelDeEvolucion) dragon.cambiarDeEspecie(especieObjetivo)
  }
}

class EspecieQueEvolucionaPorGema inherits EspecieQueEvoluciona {
  var tieneGema
  
  override method recibirGema() { 
    tieneGema = true
  }

  override method evolucionarSiCorresponde(dragon) {
    if(dragon.nivel() >= 25 and tieneGema) {
      dragon.cambiarDeEspecie(especieObjetivo)
    } else {
      throw new DomainException(message="")
    }
  }
}

const draco = new EspecieQueEvolucionaPorNivel(nivelDeEvolucion=12, especieObjetivo=draconis,esEvolucionInicial=true)
const draconis = new EspecieQueEvolucionaPorNivel(nivelDeEvolucion=30, especieObjetivo=draconius,esEvolucionInicial=false)
const draconius = new EspecieFinal()

const miDragon = new Dragon(apodo="Campeon", especie=draco, nivel=4, tieneDomador=true)

class Amuleto {
  method seConsumeAlUtilizar()=true
  method doma(dragon) = dragon.esSalvaje() and self.criterioDoma(dragon)

  method criterioDoma(dragon)
}

class Lazo inherits Amuleto {
  const alcance

  method alcanceMaximo() = alcance

  override method criterioDoma(dragon)= self.alcanceMaximo() > dragon.nivel()
}

class Red inherits Lazo {
  override method alcanceMaximo() = super() + 5
}

object silbatoDePlata inherits Amuleto {
  override method criterioDoma(dragon) = not dragon.estaEnPrimeraEtapa()
}

object cuernoAncestral inherits Amuleto {
  override method seConsumeAlUtilizar()=false

  override method criterioDoma(dragon) = true
}

class Domador {
  const cofre = []
  const establo = #{}
  const capacidadMaximaEstablo = 5
  const vencidos = []
  var criterioDomador = campeon

  method cambiarCriterioDomador(nuevoCriterio) {
    criterioDomador = nuevoCriterio
  }

  method domar(dragon, amuleto) {
    self.validarAmuleto(amuleto)
    self.validarEstabloLleno()

    if(amuleto.doma(dragon)) {
      establo.add(dragon)
      dragon.noMasSalvaje()
    }

    if(amuleto.seConsumeAlUtilizar()) cofre.remove(amuleto)
  }

  method tieneEstabloLleno()= establo.size() == capacidadMaximaEstablo

  method validarEstabloLleno() {
    if(self.tieneEstabloLleno()) throw new DomainException(message="")
  }

  method validarAmuleto(amuleto) {
    if(not cofre.contains(amuleto)) throw new DomainException(message="")
  }

  method validarEstabloVacio() {
    if(establo.isEmpty()) throw new DomainException(message="")
  }

  method mejorDragon() = establo.max({dragon => dragon.nivel()})

  method nivelDelMejorDragon() = self.mejorDragon().nivel()

  method aplicarRecompensa(perdedor) {
    if(not self.mejorDragon().estaEnNivelMaximo()) self.mejorDragon().subirDeNivel()
    vencidos.add(perdedor)
  }

  method desafiar(otroDomador) {
    self.validarEstabloVacio()
    otroDomador.validarEstabloVacio()

    if(self.nivelDelMejorDragon() > otroDomador.nivelDelMejorDragon()) {
      self.aplicarRecompensa(otroDomador)
    } else {
      otroDomador.aplicarRecompensa(self)
    }
  }

  method esSuperadoPor(domadorRetador) = domadorRetador.vencioA(self)

  method vencioA(domador) = vencidos.contains(domador)

  method esMaestroDomador() = criterioDomador.esMaestro(self)

  method cantidadVencidosSinRepetidos()= vencidos.asSet().size()
}

class Torneo {
  const desafios = []

  method esSuperadoPor(retador) = desafios.all({desafio => desafio.esSuperadoPor(retador)})
}

const yo = new Domador(establo=[miDragon])
// como inicialmente "miDragon" esta en nivel 4, habria qeu entrenarlo 17 veces para que llegue a nivel 21, y asi ganar el torneo del valle.

const aprendiz = new Domador(establo=[new Dragon(apodo="aprendiz", especie=new EspecieFinal(), nivel=12, tieneDomador=true)])
const ember = new Domador(establo=[new Dragon(apodo="ember", especie=new EspecieFinal(), nivel=20, tieneDomador=true)])

const torneoDelValle = new Torneo(desafios=[aprendiz,ember])

const zafira = new Domador(establo=[new Dragon(apodo="ember", especie=new EspecieFinal(), nivel=45, tieneDomador=true)])
const torneoCumbre = new Torneo(desafios=[torneoDelValle,zafira])

object campeon {
  method esMaestro(domador)= torneoCumbre.esSuperadoPor(domador)
}

object veterano {
  method esMaestro(domador)= domador.nivelDelMejorDragon() >= 50
}

object imbatible {
  method esMaestro(domador)= domador.cantidadVencidosSinRepetidos() > 8
}

class Exigente {
  const criterios = []

  method esMaestro(domador)= criterios.all({criterio => criterio.esMaestro(domador)})
}

// yo.cambiarCriterioDomador(imbatible) <-- para cambiar el criterio
const lumia = new EspecieQueEvolucionaPorGema(tieneGema=true,especieObjetivo=lumiara,esEvolucionInicial=true)
const lumiara = new EspecieFinal()