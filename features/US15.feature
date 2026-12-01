# language: es
Característica: Recomendación de mantener o cancelar
  Como joven profesional, deseo recibir una recomendación personalizada de qué suscripciones
  mantener o cancelar según mi uso y costo, para ahorrar sin revisar mis estados de cuenta.
  # Supuesto: si el uso es igual al umbral, la suscripción cumple y se sugiere mantenerla

  Esquema del escenario: Generar la recomendación según el uso y el umbral
    Dado que "<servicio>" cuesta "<monto>" al mes y tiene un umbral de "<umbral>" veces por semana
    Y que registré un uso de "<uso>" veces por semana
    Cuando se genera la recomendación
    Entonces VigilIA sugiere "<recomendacion>"

    Ejemplos:
      | servicio | monto    | umbral | uso | recomendacion |
      | Netflix  | S/ 24,90 | 3      | 1   | cancelar      |
      | Spotify  | S/ 16,90 | 3      | 7   | mantener      |
      | Canva    | S/ 19,90 | 2      | 2   | mantener      |

  Escenario: Explicar el motivo de una recomendación de cancelar
    Dado que usé "Netflix" 1 vez por semana y pago S/ 24,90 al mes
    Y que mi umbral es de 3 veces por semana
    Cuando se genera la recomendación
    Entonces VigilIA sugiere cancelarla
    Y explica el motivo con el uso y el costo: "1 vez por semana, S/ 6,23 por uso"

  Escenario: Guardar mi decisión y no repetir la recomendación en el ciclo
    Dado que recibí la recomendación de cancelar "Netflix" en el ciclo de marzo
    Cuando la rechazo
    Entonces se guarda mi decisión
    Y no se repite la misma recomendación en el ciclo de marzo
