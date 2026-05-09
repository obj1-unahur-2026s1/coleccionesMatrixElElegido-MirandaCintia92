//PASAJEROS
object neo {
    var energia = 100
    const esElElegido = true
    
    method esElElegido() = esElElegido
    method energia() = energia //getter consultas    
    method saltar(){
    energia = energia / 2
    }
    method vitalidad() = energia / 10

    method subirALaNave() {
        nave.subirA(self)
    }    
    method bajarseDeLaNave() {
        nave.bajarA(self)
    }
    method limpiarBanioDeLaNave() {
        
    }
}

object morfeo {
    
    const esElElegido = false
    var vitalidad = 8
    var estaCansado = false

    method esElElegido() = esElElegido

    method vitalidad() = vitalidad
    method vitalidad(nuevaVitalidad) {
        
    }

method estaCansado() = estaCansado

method saltar(){
    estaCansado = !estaCansado //siempre que salta me da el opuesto de este metodo por que lo negue con ! 
    vitalidad = (vitalidad - 1).max.0
}
    method subirALaNave() {
        nave.subirA(self)
    }    
    method bajarseDeLaNave() {
        nave.bajarA(self)
    }
    method limpiarBanioDeLaNave() {
        
    }

}

object trinity {
    method vitalidad() = 0
    method esElElegido() = false

    method saltar() {}
    method subirALaNave() {
        nave.subirA(self)
    }    
    method bajarseDeLaNave() {
        nave.bajarA(self)
    }
    method limpiarBanioDeLanave() {
        
    }
}

//nave

object nave {
    const pasajeros = #{}

    var potenciaVital = 1
    
    method bajarA(_pasajero) {
        pasajeros.remove(_pasajero)
    }

    method subirA(_pasajero) {
        pasajeros.add(_pasajero)
    }
    method cantidadDePasajeros() = pasajeros.size()
    method elElegidoEstaEnLaNave() = pasajeros.any({psj => psj.esElElegido()})
    // method agregar_(_personaje){
    //pasajeros.add(_personaje)}
    //method bajarA_(_pasajero)
    //  {
    // if (pasajeros.contains(_pasajeros){self.remove(_pasajero)})}

    method chocar() {
        pasajeros.forEach({psj => psj.saltar()})
        pasajeros.clear() // sino con un forEach(para cada uno de los pasajeros) pasajero.forEach({psj => psj.bajar())})
    }
    method masVital() = pasajeros.max ({psj => psj.vitalidad()}) 
    method menosVital() = pasajeros.min({psj => psj.vitalidad()}) 
    method acelera() {
        pasajeros.forEach({psj => if(!psj.esElElegido()) {psj.saltar()}}) 
    }

    method pasajerosValiosos() = pasajeros.filter({pj => pj.vitalidad() > 5})
    method vitalidadPromedio() = pasajeros.average({psj => psj.vitalidad()})

    method cuantosTienenVitalidadPar() = pasajeros.count({psj => psj.vitalidad().even()})

    method simulacro(){
        pasajeros.forEach({
            pj =>
            pj.saltar()
            pj.saltar()
            pj.saltar()})
    }
        //all para que me diga algo, forEach para que cada uno haga algo
    method laVitalidadDeTodos() = pasajeros.map({psj => psj.vitalidad()}) 
 // transforma la lista y me devuelve ootra lista con la vitalidad de todos los pasajeros.acelera()

    method deMenorAmayor() {
        pasajeros.sortBy({psj1, psj2 => psj1.vitalidad() < psj2.vitalidad()})

      //conjunto.sortBy({parametro1,parametro 2 => psj.})
      //cuando uso el sortBy llamo a 2 parametros siempre. para comparar

        //sortBy no me devuelve la vitalidad de menor a mayor
        //compara la vitalidad de los 2 (numeros) y me devuelve la lista de pasajeros.
        // me devuelve quienes tienen esa vitalidad.acelera()
        //no devuelve numeros, sino una lista ordenada de pasajeros.acelera()

    }
    method limpiarBanio() = pasajeros.anyOne().limpiarBanioDeLaNave()
    //agarra todo el conjunto y busca a cualquiera. le paso el metodo limpiarBanioDeLaNave().


    method cantidadDeElegidosABordo() {
        pasajeros.count({psj => psj.esElElegido()}) //si el booleano me dice que es cierto, me cuenta una vez mas y me cuenta una cantidad
    }

    method potenciaVital() {
        pasajeros.forEach({psj => potenciaVital = potenciaVital * psj.vitalidad()}) 
    } // tiene que poder responder... 

//este metodo multiplica la vitalidad de todos los pasajeros de la nave
}