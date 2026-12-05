class Pokemon {
    const nivelMaximo = 100
    const property apodo
    var nivel = 1
    var especie
    var salvaje

    method esSalvaje() = salvaje

    method noMasSalvaje() {
        salvaje = false
    }

    method nivel() = nivel

    method subirDeNivel() {
        self.validarNivelMaximo()
        nivel += 1
        especie.evolucionarSiCorresponde(self)
    }

    method estaEnNivelMaximo() = nivel == nivelMaximo

    method validarNivelMaximo() {
        if(self.estaEnNivelMaximo()) throw new DomainException(message="")
    }

    method cambiarEspecie(nuevaEspecie) {
        especie = nuevaEspecie
    }

    method puedeEvolucionar()= especie.puedeEvolucionar()

    method recibirPiedraTrueno() {
        especie.recibirPiedraTrueno(self)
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
    override method puedeEvolucionar()= false
}

class EspecieQueEvoluciona inherits Especie {
    const evolucionObjetivo

    override method puedeEvolucionar()= true

    method evolucionar(pokemon) {
        pokemon.cambiarEspecie(evolucionObjetivo)
    }
}

class EspecieQueEvolucionaPorNivel inherits EspecieQueEvoluciona {
    const nivelDeEvolucion

    override method evolucionarSiCorresponde(pokemon) {
        if(pokemon.nivel() == nivelDeEvolucion) self.evolucionar(pokemon)
    }
}

class EspecieQueEvolucionaConPiedra inherits EspecieQueEvoluciona {
    override method recibirPiedraTrueno(pokemon) { 
        self.evolucionar(pokemon) 
    }
}

const charmander = new EspecieQueEvolucionaPorNivel(evolucionObjetivo=charmeleon, nivelDeEvolucion=16)
const charmeleon = new EspecieQueEvolucionaPorNivel(evolucionObjetivo=charizard, nivelDeEvolucion=36)
const charizard = new EspecieFinal()

const picante = new Pokemon(apodo="El Picante", especie=charmander, nivel=5, salvaje=false)

class Pokebola {
    method capturaA(pokemon) = pokemon.esSalvaje() and self.criterioCaptura(pokemon)

    method criterioCaptura(pokemon)
}

class Pokeball inherits Pokebola {
    const potencia

    method nivelMaximo() = potencia

    override method criterioCaptura(pokemon) = self.nivelMaximo() >= pokemon.nivel()
}

class Superball inherits Pokeball {
    override method nivelMaximo() = super() * 2
}

object ultraball inherits Pokebola {
    override method criterioCaptura(pokemon)= pokemon.puedeEvolucionar()
}

object masterball inherits Pokebola {
    override method criterioCaptura(pokemon)= true
}

class Entrenador {
    const property nombre
    const mochila = []
    const equipo = #{}
    const integrantesMaximos =  6
    const vencidos = []
    var criterioMaestria = campeon

    method cambiarCriterio(nuevoCriterio) {
        criterioMaestria = nuevoCriterio
    }

    method validarPokebola(pokebola) {
        if(not mochila.contains(pokebola)) throw new DomainException(message="")
    }

    method tieneEquipoLleno()= equipo.size() == integrantesMaximos

    method validarEquipo() {
        if(self.tieneEquipoLleno()) throw new DomainException(message="")
    }

    method agregarAEquipo(pokemon) {
        pokemon.noMasSalvaje()
        equipo.add(pokemon)
    }

    method lanzar(pokebola, pokemon) {
        self.validarPokebola(pokebola)
        self.validarEquipo()
        
        mochila.remove(pokebola)
        
        if(pokebola.capturaA(pokemon)) self.agregarAEquipo(pokemon)
    }

    method validarPokemonesMinimos() {
        if(mochila.isEmpty()) throw new DomainException(message="")
    }

    method pokemonMasFuerte() = mochila.max({pokemon => pokemon.nivel()})

    method nivelDelPokemonMasFuerte() = self.pokemonMasFuerte().nivel()

    method registrarVictoria(vencido) {
        const pokemonMasFuerte = self.pokemonMasFuerte()
        if(not pokemonMasFuerte.estaEnNivelMaximo()) pokemonMasFuerte.subirDeNivel() 
        vencidos.add(vencido)
    }

    method desafiar(rival) {
        self.validarPokemonesMinimos()
        rival.validarPokemonesMinimos()

        if(self.nivelDelPokemonMasFuerte() > rival.nivelDelPokemonMasFuerte()) {
            self.registrarVictoria(rival)
        } else {
            rival.registrarVictoria(self)
        }
    }

    method vencio(rival) = vencidos.contains(rival)

    method cantidadVencidos() = vencidos.size()

    method vencioAMasDe(numero) = numero > self.cantidadVencidos()

    method superadoPor(entrenador) = entrenador.vencio(self)

    method esMaestroPokemon() = criterioMaestria.esMaestro(self)

    method noTienePokemonesParaEvolucionar() = equipo.all({pokemon => not pokemon.puedeEvolucionar()})
}

class Gimnasio {
    const desafios = []

    method superadoPor(entrenador) = desafios.all({desafio => desafio.superadoPor(entrenador)})
}

const geodude = new EspecieFinal()
const onix = new EspecieFinal()

const rocoso = new Pokemon(apodo = "Rocoso", especie = geodude, nivel = 10, salvaje = false)
const campista = new Entrenador(nombre = "Campista", equipo = #{rocoso})

const rocky = new Pokemon(apodo = "Rocky", especie = onix, nivel = 14, salvaje = false)
const brock = new Entrenador(nombre = "Brock", equipo = #{rocky})

const gimnasioPlateada = new Gimnasio(desafios = [campista, brock])

const buenisimo = new Pokemon(apodo = "Buenisimo", especie = charizard, nivel = 40, salvaje = false)
const ash = new Entrenador(nombre="ash", equipo=#{buenisimo})

const gimnasioMesetaAnil = new Gimnasio(desafios=[gimnasioPlateada, ash])

object campeon {
    method esMaestro(entrenador) = gimnasioMesetaAnil.superadoPor(entrenador)
}

object criador {
    method esMaestro(entrenador) = entrenador.noTienePokemonesParaEvolucionar()
}

object callejero {
    method esMaestro(entrenador) = entrenador.vencioAMasDe(10)
}

// entrenador.esMaestroPokemon()
// entrenador.cambiarCriterio(criador)

const pikachu = new EspecieQueEvolucionaConPiedra(evolucionObjetivo=raichu)
const raichu = new EspecieFinal()