// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Definir una función que puede devolver un valor o nada
let dividir a b =
    if b <> 0 then
        Some (a / b)
    else
        None

// Uso del tipo Option
let resultado1 = dividir 10 2  // Some 5
let resultado2 = dividir 10 0  // None

// Patrón de coincidencia con Option
let mostrarResultado option =
    match option with
    | Some valor -> printfn "El resultado es: %d" valor
    | None -> printfn "No hay resultado disponible"

// Ejemplo de uso
mostrarResultado resultado1  // Imprime: El resultado es: 5
mostrarResultado resultado2  // Imprime: No hay resultado disponible

// Crear un tipo de registro que use Option
type Persona = {
    Nombre: string
    Edad: int option
}

// Crear instancias
let persona1 = { Nombre = "Juan"; Edad = Some 25 }
let persona2 = { Nombre = "Ana"; Edad = None }

// Función que trabaja con tipos que pueden tener valores opcionales
let obtenerDescripcion persona =
    match persona.Edad with
    | Some edad -> sprintf "%s tiene %d años" persona.Nombre edad
    | None -> sprintf "%s tiene la edad desconocida" persona.Nombre

// Ejemplo de uso
printfn "%s" (obtenerDescripcion persona1)  // Imprime: Juan tiene 25 años
printfn "%s" (obtenerDescripcion persona2)  // Imprime: Ana tiene la edad desconocida