import universidades.*

class Empresa {
  const profesionales = []
  const clientes = []
  const property honorarioDePreferencia

  method cuantosEstudiaronEn(universidad) = profesionales.count({ p => p.universidad() == universidad })
  method profesionalesMasCaros() = profesionales.filter({ p => p.honorarios() > self.honorarioDePreferencia() }) 
  method universidadesFormadoras() = profesionales.map({ p => p.universidad() }).asSet() 
  method profesionalMasBarato() = profesionales.min({ p => p.honorarios() })
  method genteAcotada() = profesionales.all({ p => p.puedeTrabajarEn().size() <= 3})

  method contratar(unProfesional){ profesionales.add(unProfesional) }
  method contratarProfesionales(listaDeProfesionales){ listaDeProfesionales.forEach({p => self.contratar(p)}) }

  method puedeSastifacerAUnSolicitante(solicitante) = profesionales.any({ p => solicitante.puedeSerAtendidoPorUn(p)})  
  method algunoQuePuedeSatisfacerAl(solicitante) = profesionales.filter({p => solicitante.puedeSerAtendidoPor(p)}).anyOne()
  method cantidadClientes() = clientes.size()
  method esCliente(solicitante) = clientes.contains(solicitante)

  method agregarUnCliente(solicitante){
    if (!clientes.contains(solicitante)) clientes.add(solicitante)
  }

  method darleServicio(solicitante){
    if (self.puedeSastifacerAUnSolicitante(solicitante)){
      self.puedeSastifacerAUnSolicitante(solicitante).cobrar(3500)
      self.agregarUnCliente(solicitante)
    }
  }

  method esPocoAtractivoParaLaEmpresaEl(profesional) = profesionales.any({p => p.universidad() == profesional.universidad() && p.honorarios() < profesional.honorarios()})
}