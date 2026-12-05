class Campania {
  const montoBase
  const creadoresDeContenido = #{}

  method creadoresDeContenido() = creadoresDeContenido

  method cantidadDeCreadoresDeContenido() = self.creadoresDeContenido().size()

  method costoTotal() = montoBase + self.montoExtra()

  method participa(creador) = creadoresDeContenido.contains(creador)

  method montoExtra()
}

class Unboxing inherits Campania {
  const tieneCodigoDto
  const montoConDto = 2
  const montoSinDto = 1

  override method montoExtra() = if(tieneCodigoDto) montoConDto else montoSinDto
}

object hotSale inherits Campania(montoBase=15) {
  const montonConPocosCreadores = 4
  
  override method creadoresDeContenido() = #{"Pancho Gamer", "la Tia Reels"}

  override method montoExtra() = if(self.tienePocosCreadoresDeContenido()) montonConPocosCreadores else 0

  method tienePocosCreadoresDeContenido() = self.cantidadDeCreadoresDeContenido().size() <= 2
}

class Cruzada inherits Campania {
  const subCampanias = #{}

  method agregarCampania(campania) {
    subCampanias.add(campania)
  }

  override method montoExtra() = subCampanias.sum({campania => campania.montoExtra()})
}

class ViejaEscuela {
  const creadoresDeConfianza = #{}

  method agregarCreadorDeConfianza(creador) {
    creadoresDeConfianza.add(creador)
  }

  method validarCampania(campania, gerente) {
    if(not self.hayAlgunCreadorEnCampania(campania)) throw new DomainException(message="Debe haber al menos un creador de confianza en la campania")
  }

  method hayAlgunCreadorEnCampania(campania) = creadoresDeConfianza.any({creador => campania.participa(creador)})
}

object dataDriven {
  method validarCampania(campania, gerente) {
    if(not self.tienePresupuestoSuficiente(campania, gerente)) throw new DomainException(message="Debe tener al menos el 80% del costo total de la campania")
  }

  method tienePresupuestoSuficiente(campania, gerente) = gerente.presupuesto() > campania.costoTotal() * 0.8
}

class GerenteDeMarketing {
  const campaniasContratadas = #{}
  const property presupuesto
  var estilo

  method cambiarEstilo(nuevoEstilo) {
    estilo = nuevoEstilo
  }

  method contratarCampania(campania) {
    self.validarPresupuesto()
    estilo.validarCampania(campania, self)

    campaniasContratadas.add(campania)
  }

  method validarPresupuesto() {
    if(presupuesto <= 0) throw new DomainException(message="No se puede contratar una campania sin presupuesto")
  }
}