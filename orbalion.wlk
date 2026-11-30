class Equipo{
    const property nombre
    const property nivelDeEnergiaBase
    const property entrenador
    const property tecnologías = [núcleosGravitacionales, interfacesDeProyecciónMental, cámarasDeFusiónEnergética]
}
class Luminicos inherits Equipo{
    const property nivelDeRadiacionCapturada
    const property cristalesSolares  
}
class Sintéticos inherits Equipo{
    const property nivelDeProcesamientoCentral
    const property cantMódulosActivos

    method estánCertificados() 
}
class Etéricos inherits Equipo{
    const property nivelDeFluctuaciónDimensional
    const property cantPortalesEnergéticosAbiertos  
}
class Entrenadores{
    const property cantCiclosSolaresDeExp
    const property nivelDePresiciónEstratégica
    const property rolesHomologados = ["Estratega Cuántico", "Arquitecto De Energía", "Guía Mental"]
    var property rol

    method estáEnSintoníaConSuEquipo()
    method ponerRol(rolAPoner){
        if (rolAPoner != rolesHomologados)
            self.error("Rol no homologado por la FOZ")
        else
            rol = rolAPoner
    }
}
class TecnologíasEspeciales{
    const property nombre
    const property valorEnergético
    var property estáActiva
}

const núcleosGravitacionales = new TecnologíasEspeciales(
  nombre = "Núcleos Gravitacionales",
  valorEnergético = 100,
  estáActiva = true
)
const interfacesDeProyecciónMental = new TecnologíasEspeciales(
    nombre = "Interfaces de Proyección Mental",
    valorEnergético = 200,
    estáActiva = true
)
const cámarasDeFusiónEnergética = new TecnologíasEspeciales(
    nombre = "Cámaras de Fusión Energética",
    valorEnergético = 300,
    estáActiva = true
)