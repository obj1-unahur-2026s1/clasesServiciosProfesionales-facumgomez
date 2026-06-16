class VinculadoAUnaUniversidad{
  const property universidad 
  method puedeTrabajarEn()
  method honorarios()
}

class AsociadoDelLitoral{
  const property universidad 
  method puedeTrabajarEn() = ["Entre Rios", "Santa Fe", "Corrientes"]
  method honorarios() = 3000
}

class Libre{
  const property universidad 
  const property puedeTrabajarEn
  const property honorarios
}