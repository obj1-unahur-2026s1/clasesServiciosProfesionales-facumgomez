import tipoProfesionales.*
import universidades.*

object juana inherits VinculadoAUnaUniversidad(universidad = unr){
  override method puedeTrabajarEn() = [universidad.provincia()]
  override method honorarios() = universidad.honorariosRecomendados()
}
object melina inherits AsociadoDelLitoral(universidad = unne){}

object rocio inherits Libre(universidad = unahur, puedeTrabajarEn = ["Santa Fe", "Cordoba", "Buenos Aires"], honorarios = 5000){}
object luciana inherits Libre(universidad = unr, puedeTrabajarEn = ["Santa Fe", "Entre Rios"], honorarios = 3200){}