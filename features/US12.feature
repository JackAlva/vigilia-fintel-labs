# language: es
Característica: Panel consolidado del gasto mensual
  Como estudiante universitario, deseo ver cuánto gasto en total al mes en suscripciones
  y cuánto representa cada una, para saber a dónde se va mi dinero.

  Antecedentes:
    Dado que tengo registradas estas suscripciones mensuales:
      | servicio | monto mensual |
      | Netflix  | S/ 24,90      |
      | Spotify  | S/ 16,90      |
      | Canva    | S/ 19,90      |

  Escenario: Ver el total y la lista ordenada de mayor a menor
    Cuando abro el panel
    Entonces veo el total mensual "S/ 61,70"
    Y veo la lista en este orden:
      | posición | servicio | monto mensual |
      | 1        | Netflix  | S/ 24,90      |
      | 2        | Canva    | S/ 19,90      |
      | 3        | Spotify  | S/ 16,90      |

  Escenario: Actualizar el total al eliminar una suscripción
    Dado que elimino la suscripción "Spotify"
    Cuando vuelvo al panel
    Entonces veo el total mensual "S/ 44,80"

  Esquema del escenario: Prorratear las suscripciones anuales a un monto mensual
    Dado que registré "<servicio>" con un cobro "<periodicidad>" de "<monto>"
    Cuando se calcula el total mensual
    Entonces el panel considera "<monto_mensual>" para esa suscripción

    Ejemplos:
      | servicio   | periodicidad | monto     | monto_mensual |
      | Canva Pro  | anual        | S/ 150,00 | S/ 12,50      |
      | Google One | anual        | S/ 120,00 | S/ 10,00      |
      | Netflix    | mensual      | S/ 24,90  | S/ 24,90      |
