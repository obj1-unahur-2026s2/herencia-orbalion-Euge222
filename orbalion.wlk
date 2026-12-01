class Equipo{
    const property nombre
    const property nivelDeEnergiaBase
    const property entrenador
    const property tecnologías = [núcleosGravitacionales, interfacesDeProyecciónMental, cámarasDeFusiónEnergética]

    method energíaTotal() = nivelDeEnergiaBase+tecnologías.valorEnergético()
}
class Lumínicos inherits Equipo{
    const property nivelDeRadiacionCapturada
    const property cristalesSolares 

    override method energíaTotal()=
        if (nivelDeRadiacionCapturada<=5000){
            super()*1.10
        }
        else{
            super()
        }
}
class Sintéticos inherits Equipo{
    const property nivelDeProcesamientoCentral
    const property cantMódulosActivos
    const property estánCertificados

    override method energíaTotal()=
        if (cantMódulosActivos>5){
            super() - (super()*0.20)
        }
        else{
            super()
        }
}
class Etéricos inherits Equipo{
    const property nivelDeFluctuaciónDimensional
    const property cantPortalesEnergéticosAbiertos  
}
class Entrenadores{
    const property cantCiclosSolaresDeExp
    const property nivelDePresiciónEstratégica
    const property estáEnSintoníaConSuEquipo
    const property rolesHomologados = ["Estratega Cuántico", "Arquitecto De Energía", "Guía Mental"]
    var property rol

    method ponerRol(rolAPoner){
        if (!rolesHomologados.contains(rolAPoner))
            self.error("Rol no homologado por la FOZ")
        else
            rol = rolAPoner
    }
    method validarRol(rolAValidar)=
        if (!rolesHomologados.contains(rolAValidar))
            self.error("Rol no homologado por la FOZ")

    override method initialize(){
      super()
      self.ponerRol(rol)
      self.validarRol(rol)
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