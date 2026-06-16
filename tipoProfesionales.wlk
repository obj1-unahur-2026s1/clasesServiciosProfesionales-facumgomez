class VinculadoAUnaUniversidad{
  const property universidad 

  method puedeTrabajarEn() = universidad.provincia()
  method honorarios() = universidad.honorarios()
  method cobrar(importe){
    universidad.recibirDonacion(importe / 2)
  }
}

class AsociadoDelLitoral{
  const property universidad 

  method puedeTrabajarEn() = ["Entre Rios", "Santa Fe", "Corrientes"]
  method honorarios() = 3000
  method cobrar(importe){
    asociacionDelLitoral.recibirDonacion(importe)
  }
}

object asociacionDelLitoral {
  var recaudado = 0

  method recibirDonacion(importe){ recaudado += importe }
}

class Libre{
  var recaudado = 0
  const property universidad 
  const property puedeTrabajarEn
  const property honorarios

  method cobrar(importe){ recaudado += importe }
  method pasarDineroA(profesional, importe) {
    if(importe >= recaudado){
      profesional.cobrar(importe)
      recaudado -= importe
    }
  }
}