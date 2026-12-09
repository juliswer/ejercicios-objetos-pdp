class Proyecto {
  const puntajeCritica = 1
  const property titulo
  const fechaEstreno
  var presupuestoBase
  var etapa = desarrollo
  var estaFinanciado

  method avanzarDeEtapa() = etapa.avanzar(self)

  method cambiarEtapa(nuevaEtapa) {
    etapa = nuevaEtapa
  }

  method costoTotal() = presupuestoBase + self.presupuestoParticular()

  method esDestacado() = self.tieneBuenaCritica() and self.esReciente() and self.criterioDestacado()

  method tieneBuenaCritica() = puntajeCritica >= 7

  method esReciente() = new Date() - fechaEstreno < 90

  method estaFinanciado() = estaFinanciado

  method financiar() {
    estaFinanciado = true
  }

  method criterioDestacado()

  method presupuestoParticular()

  method registrarSubaDeInsumos() {
    if(not self.puedeCambiarPresupuesto()) throw new DomainException(message="")

    presupuestoBase += 0.2
  }

  method puedeCambiarPresupuesto() = etapa.puedeCambiarPresupuesto()

  method estaEnDesarrollo()= etapa.estaEnDesarrollo()

  method esRiesgoso() = self.costoTotal() > 10
}

class Etapa {
  method puedeCambiarPresupuesto()=false
  method estaEnDesarrollo() = false
  method puedeAvanzar(proyecto)
  method avanzar(proyecto) {
    if(not self.puedeAvanzar(proyecto)) throw new DomainException(message="")
  }
}

class EtapaFinal inherits Etapa {
  override method puedeAvanzar(proyecto) = false
}

class EtapaIntermedia inherits Etapa {
  const etapaSiguiente

  override method puedeAvanzar(proyecto)=true

  override method avanzar(proyecto) {
    super(proyecto)
    proyecto.cambiarEtapa(etapaSiguiente)
  }
}

object desarrollo inherits EtapaIntermedia(etapaSiguiente=rodaje) {
  override method puedeAvanzar(proyecto)= proyecto.estaFinanciado()
  override method puedeCambiarPresupuesto()= true
  override method estaEnDesarrollo()=true
}

const rodaje = new EtapaIntermedia(etapaSiguiente=postProduccion)
const postProduccion = new EtapaIntermedia(etapaSiguiente=estrenado)
const estrenado = new EtapaFinal()

class Pelicula inherits Proyecto {
  const duracionEnMinutos

  override method presupuestoParticular() = if(duracionEnMinutos > 120) 0.5 else 0.2

  override method criterioDestacado() = duracionEnMinutos <= 150
}

class Serie inherits Proyecto {
  const cantidadTemporadas

  override method presupuestoParticular()= 4.min(cantidadTemporadas * 0.8)

  override method criterioDestacado() = cantidadTemporadas > 2
}

class Documental inherits Proyecto {
  const entrevistados = #{}

  override method presupuestoParticular()= self.cantidadDeEntrevistados() * 0.1

  override method criterioDestacado() = self.cantidadDeEntrevistados() >= 5

  method cantidadDeEntrevistados()=entrevistados.size()
}

class Antologia inherits Proyecto {
  const partes = #{}

  override method presupuestoParticular()= partes.sum({parte => parte.costoTotal()})

  override method criterioDestacado() = partes.all({parte => parte.esDestacado()})
}

class Independiente {
  const palabrasClave = #{}

  method validarFinanciamiento(proyecto, productor) {
    if(not self.cumpleFinanciamiento(proyecto, productor)) throw new DomainException(message="")
  }

  method cumpleFinanciamiento(proyecto,productor) = proyecto.costoTotal() <= productor.presupuestoDisponible() * 0.5

  method aceptaTalcual(propuesta) = palabrasClave.any({palabra => propuesta.tieneEnDescripcion(palabra)})
}

object deEstudio {
  method validarFinanciamiento(proyecto, productor) {
    if(not self.cumpleFinanciamiento(proyecto, productor)) throw new DomainException(message="")
  }

  method cumpleFinanciamiento(proyecto,productor) = proyecto.esDestacado()

  method aceptaTalcual(propuesta) = propuesta.seCumplePronto()
}

object mecena {
  method validarFinanciamiento(proyecto, productor) {
    if(not self.cumpleFinanciamiento(proyecto, productor)) throw new DomainException(message="")
  }

  method cumpleFinanciamiento(proyecto,productor) =  proyecto.estaEnDesarrollo()

  method aceptaTalcual(propuesta) = false
}

class Exigente {
  const perfiles = #{}

  method validarFinanciamiento(proyecto, productor) {
    if(not self.cumpleFinanciamiento(proyecto, productor)) throw new DomainException(message="")
  }

  method cumpleFinanciamiento(proyecto,productor) = perfiles.all({perfil => perfil.cumpleFinanciamiento(proyecto, productor)})

  method aceptaTalcual(propuesta) = perfiles.all({perfil => perfil.aceptaTalcual(propuesta)})
}

object camaraDeProductores {
  const productores = #{}

  method agregarProductor(productor) {
    productores.add(productor)
  }

  method productoresConCompromisosPorVencer() = productores.filter({productor => productor.tieneCompromisosPorVencer()})
}

class Productor {
  var presupuestoDisponible
  const proyectosFinanciados = #{}
  var perfil
  const compromisos = #{}

  method presupuestoDisponible() = presupuestoDisponible

  method cambiarPerfil(nuevoPerfil) {
    perfil = nuevoPerfil
  }

  method financiar(proyecto) {
    self.validarPresupuesto()
    self.validarEstadoFinanciamiento(proyecto)
    perfil.validarFinanciamiento(proyecto, self)

    presupuestoDisponible -= proyecto.costoTotal()
    proyectosFinanciados.add(proyecto)
    proyecto.financiar()
  }

  method validarPresupuesto() {
    if(presupuestoDisponible <= 0) throw new DomainException(message="")
  }

  method validarEstadoFinanciamiento(proyecto) {
    if(proyecto.estaFinanciado()) throw new DomainException(message="")
  }

  method proyectosRiesgosos()= proyectosFinanciados.filter({proyecto => proyecto.esRiesgoso()})

  method registrarSubaDeInsumos() {
    proyectosFinanciados
      .filter({proyecto => proyecto.puedeCambiarPresupuesto()})
      .forEach({proyecto => proyecto.registrarSubaDeInsumos()})
  }

  method recibir(propuesta) {
    self.validarCompromisosDeHoy()
    propuesta.validarDescripcion()

    if(not perfil.aceptaTalcual(propuesta)) propuesta.extenderMeses(6)
    compromisos.add(propuesta)
  }

  method validarCompromisosDeHoy() {
    const compromisosDeHoy = compromisos.filter({compromiso => compromiso.esDeHoy()})

    if(compromisosDeHoy.size() >= 3) throw new DomainException(message="")
  }

  method tieneCompromisosPorVencer()= compromisos.any({compromiso => compromiso.estaProximoAVencer()})
}

const miProductor = new Productor(presupuestoDisponible=10000000,perfil=new Independiente(palabrasClave=#{"hola"}))
const miProyecto = new Pelicula(titulo="Mi pelicula", fechaEstreno=new Date(), presupuestoBase=20, estaFinanciado=false,duracionEnMinutos=90)
// miProductor.financiar(miProyecto)
// miProyecto.avanzarDeEtapa()
// miProductor.cambiarPerfil(mecena)

class Propuesta {
  const descripcion
  const fechaPresentacion
  var fechaEntrega

  method tieneEnDescripcion(palabra) = descripcion.contains(palabra)

  method validarDescripcion() {
    if(descripcion.isEmpty()) throw new DomainException(message="")
  }

  method extenderMeses(cantidad) {
    fechaEntrega = fechaEntrega.plusMonths(cantidad)
  }

  method esDeHoy() = new Date() - fechaPresentacion == 0

  method seCumplePronto() = fechaEntrega - fechaPresentacion < 60

  method estaProximoAVencer() {
    const hoy = new Date()
    return fechaEntrega.between(hoy, hoy.plusDays(30))
  }
}

// El punto teorico me la fokin pela