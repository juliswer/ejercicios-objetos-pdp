class Pokemon  {
  const property apodo
  var nivel = 1
  var especie
  const nivelMaximo = 50
  var salvaje

  method validarNivelMaximo() {
    if(self.estaEnNivelMaximo()) throw new DomainException(message="")
  }

  method subirDeNivel() {
    self.validarNivelMaximo()
    nivel += 1
    especie.evolucionarSiCorresponde(self)
  }

  method estaEnNivelMaximo()= nivel == nivelMaximo

  method especie() = especie

  method nivel() = nivel

  method esSalvaje() = salvaje

  method evolucionarA(nuevaEspecie) {
    especie = nuevaEspecie
  }

  method ganarCombate() {
    if(not self.estaEnNivelMaximo()) self.subirDeNivel()
  }

  method puedeEvolucionar() = especie.puedeEvolucionar()

  method serCapturado() {
    salvaje = false
  }

  method recibirPiedraTrueno() {
    especie.recibirPiedraTrueno()
  }
}

class Especie {
  method puedeEvolucionar()

  method evolucionarSiCorresponde(pokemon) {}

  method recibirPiedraTrueno(pokemon) {
    throw new DomainException(message="")
  }
}

class EspecieFinal inherits Especie {
  override method puedeEvolucionar() = false
}

class EspecieQueEvoluciona inherits Especie {
  const evolucion

  override method puedeEvolucionar() = true

  method evolucionar(pokemon) {
    pokemon.evolucionarA(evolucion)
  }
}

class EspecieQueEvolucionaPorNivel inherits EspecieQueEvoluciona {
  const nivelDeEvolucion

  override method evolucionarSiCorresponde(pokemon) {
    if(pokemon.nivel() == nivelDeEvolucion) self.evolucionar(pokemon)
  }
}

class EspecieQueEvolucionaConPiedra inherits EspecieQueEvoluciona {
  method nivelMinimoParaPiedra() = 20

  override method recibirPiedraTrueno(pokemon) {
    self.validarNivelParaPiedra(pokemon)
    self.evolucionar(pokemon)
  }

  method validarNivelParaPiedra(pokemon) {
    if (pokemon.nivel() < self.nivelMinimoParaPiedra())
      throw new DomainException(message="")
  }
}

const charmander = new EspecieQueEvolucionaPorNivel(evolucion = charmeleon, nivelDeEvolucion=16)
const charmeleon = new EspecieQueEvolucionaPorNivel(evolucion = charizard, nivelDeEvolucion=36)
const charizard = new EspecieFinal()

const pepito = new Pokemon(apodo="Pepito",especie=charmander,nivel=5,salvaje=false)

class Pokebola {
  method puedeCapturarA(pokemon) = pokemon.esSalvaje() and self.condicionDeCaptura(pokemon)

  method condicionDeCaptura(pokemon)
}

class Pokeball inherits Pokebola {
  const potencia
  
  method nivelMaximo() = potencia

  override method condicionDeCaptura(pokemon) = self.nivelMaximo() >= pokemon.nivel()
}

class Superball inherits Pokeball {
  override method nivelMaximo() = super() + 10
}

object ultraball inherits Pokebola {
  override method condicionDeCaptura(pokemon) = not pokemon.puedeEvolucionar()
}

object masterball inherits Pokebola {
  override method condicionDeCaptura(pokemon) = true
}

class Entrenador {
  const property nombre
  const property pokebolas = []
  const property equipo = #{}
  const vencidos = #{}
  var criterioDeMaestria = campeon

  method cambiarCriterio(nuevoCriterio) {
    criterioDeMaestria = nuevoCriterio
  }

  method lanzarPokebola(pokebola, pokemon) {
    self.validarPokebola(pokebola)
    self.validarEquipo()
    pokebolas.remove(pokebola)
    
    if(pokebola.puedeCapturarA(pokemon)) self.capturar(pokemon)
  }

  method capturar(pokemon) {
    equipo.add(pokemon)
    pokemon.serCapturado()
  }

  method validarPokebola(pokebola) {
    if(not pokebolas.contains(pokebola)) throw new DomainException(message="")
  }

  method validarEquipo() {
    if(self.tieneEquipoCompleto()) throw new DomainException(message="")
  }

  method tieneEquipoCompleto() = equipo.size() == 6

  method tienePokemon()= not equipo.isEmpty()

  method validarQuePuedeCombatir() {
    if(!self.tienePokemon()) throw new DomainException(message="")
  }

  method pokemonMasFuerte() = equipo.max({pokemon => pokemon.nivel()})
  
  method nivelDelMasFuerte() = self.pokemonMasFuerte().nivel()
  
  method ganarContra(rival) {
    self.pokemonMasFuerte().ganarCombate()
    vencidos.add(rival)
  }

  method desafiar(rival) {
    self.validarQuePuedeCombatir()
    rival.validarQuePuedeCombatir()

    if(self.nivelDelMasFuerte() > rival.nivelDelMasFuerte()) {
      self.ganarContra(rival)
    } else {
      rival.ganarContra(self)
    }
  }

  method vencioA(rival) = vencidos.contains(rival)

  method superadoPor(rival) = rival.vencioA(self)

  method esMaestroPokemon()= criterioDeMaestria.esMaestro(self)
}

const julian = new Entrenador(nombre="Julian", equipo=#{pepito}, pokebolas=[[new Pokeball(potencia = 15), new Superball(potencia = 20), ultraball]])

class Gimnasio {
  const desafios = []

  method superadoPor(retador) = desafios.all({desafio => desafio.superadoPor(retador)})
}

const goldeen = new EspecieFinal()
const starmie = new EspecieFinal()

const aleta = new Pokemon(apodo = "Aleta", especie = goldeen, nivel = 15, salvaje = false)
const nadadora = new Entrenador(nombre = "Nadadora", equipo = #{aleta})

const estrella = new Pokemon(apodo = "Estrella", especie = starmie, nivel = 18, salvaje = false)
const misty = new Entrenador(nombre = "Misty", equipo = #{estrella})

const gimnasioCeleste = new Gimnasio(desafios = [nadadora, misty])

const blastoise = new EspecieFinal()   // no es de la familia elegida: alcanza como especie sin evolución
const blastoiseDeGary = new Pokemon(apodo = "Blastoise de Gary", especie = blastoise, nivel = 40, salvaje = false)
const gary = new Entrenador(nombre = "Gary", equipo = #{blastoiseDeGary})

const gimnasioMesetaAnil = new Gimnasio(desafios = [gimnasioCeleste, gary])

// En consola:
//   14.times({ _ => pepito.subirDeNivel() }) // Pepito pasa de nivel 5 a 19 (evoluciona en el 16)
//   julian.desafiar(nadadora)                // 19 vs 15: gana; Pepito sube a 20
//   julian.desafiar(misty)                   // 20 vs 18: gana; Pepito sube a 21
//   gimnasioCeleste.superadoPor(julian)      // true
//   gimnasioMesetaAnil.superadoPor(julian)   // false: todavía falta vencer a Gary

object campeon {
  method esMaestro(entrenador)= gimnasioMesetaAnil.superadoPor(entrenador)
}

object veterano {
  method esMaestro(entrenador)= entrenador.nivelDelMasFuerte() >= 40
}

object completo {
  method esMaestro(entrenador)= entrenador.tieneEquipoCompleto()
}

const pikachu = new EspecieQueEvolucionaConPiedra(evolucion=raichu)
const raichu = new EspecieFinal()