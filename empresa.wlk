object empresa {
  const profesionales = []

  method honararioDePreferencia() = 4000

  method cuantosEstudiaronEn(universidad) = profesionales.count({ p => p.universidad() == universidad })
  method profesionalesMasCaros() = profesionales.filter({ p => p.honorarios() > self.honararioDePreferencia() }) 
  method universidadesFormadoras() = profesionales.map({ p => p.universidad() }) 
  method profesionalMasBarato() = profesionales.min({ p => p.honorarios() })
  method genteAcotada() = profesionales.all({ p => p.puedeTrabajarEn().size() <= 3})

  method contratar(unProfesional){ profesionales.add(unProfesional) }
  method contratarProfesionales(listaDeProfesionales){ listaDeProfesionales.forEach({p => self.contratar(p)}) }

  method puedeSastifacerAUnSolicitante(solicitante) = profesionales.any({ p => solicitante.puedeSerAtendidoPorUn(p)})  
}