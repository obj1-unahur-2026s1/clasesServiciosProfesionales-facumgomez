import tipoProfesionales.*
import universidades.*

const juana = new  VinculadoAUnaUniversidad(universidad = unr)
const melina = new AsociadoDelLitoral(universidad = unne)
const rocio = new Libre(universidad = unahur, puedeTrabajarEn = ["Santa Fe", "Cordoba", "Buenos Aires"], honorarios = 5000)
const luciana = new Libre(universidad = unr, puedeTrabajarEn = ["Santa Fe", "Entre Rios"], honorarios = 3200)