class Persona{
  const provincia 
  method puedeSerAtendidoPorUn(profesional) = profesional.puedeTrabajarEn().contains(provincia)
}

class Institucion{
  const universidesQueConoce
  method puedeSerAtendidoPorUn(profesional) = universidesQueConoce.contains(profesional.universidad())
}

class Club{
  const provinciasDondeEsta
  method puedeSerAtendidoPorUn(profesional) = provinciasDondeEsta.any({ provincia => profesional.puedeTrabajarEn().contains(provincia)})
}