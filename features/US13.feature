# language: es
Característica: Uso de cada suscripción frente a su costo
  Como estudiante universitario, deseo ver cuánto uso cada suscripción frente a lo que pago,
  para identificar cuáles me están costando de más.
  # Supuesto: costo por uso = monto mensual ÷ (usos por semana × 4 semanas)

  Esquema del escenario: Ver las veces de uso por semana y el costo por uso
    Dado que registré un uso de "<usos_semana>" veces por semana en "<servicio>" de "<monto>" al mes
    Cuando abro su detalle
    Entonces veo "<usos_semana>" veces de uso por semana
    Y veo un costo por uso de "<costo_por_uso>"

    Ejemplos:
      | servicio | monto    | usos_semana | costo_por_uso |
      | Netflix  | S/ 24,90 | 3           | S/ 2,08       |
      | Spotify  | S/ 16,90 | 7           | S/ 0,60       |
      | Canva    | S/ 19,90 | 1           | S/ 4,98       |

  Escenario: Marcar una suscripción sin uso registrado
    Dado que la suscripción "Disney+" no tiene uso registrado
    Cuando abro el panel
    Entonces "Disney+" aparece marcada como "Sin uso registrado"

  Escenario: Ordenar las suscripciones por costo por uso
    Dado que tengo registrado el uso de "Netflix", "Spotify" y "Canva"
    Cuando las ordeno por costo por uso de mayor a menor
    Entonces veo este orden:
      | posición | servicio | costo por uso |
      | 1        | Canva    | S/ 4,98       |
      | 2        | Netflix  | S/ 2,08       |
      | 3        | Spotify  | S/ 0,60       |
