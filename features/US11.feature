# language: es
Característica: Disponibilidad del servicio de alertas
  Como usuario, deseo que el servicio de alertas esté disponible de forma continua,
  para no perder avisos de cobro.

  Esquema del escenario: Medir la disponibilidad durante un mes de prueba de 30 días
    Dado que el servicio de alertas está en operación durante un mes de 43 200 minutos
    Cuando se mide un tiempo fuera de servicio de "<minutos_caido>" minutos
    Entonces la disponibilidad es "<disponibilidad>" y "<resultado>" el criterio de al menos 99 %

    Ejemplos:
      | minutos_caido | disponibilidad | resultado |
      | 0             | 100 %          | cumple    |
      | 432           | 99 %           | cumple    |
      | 433           | 98,99 %        | no cumple |

  Escenario: Reintentar las alertas pendientes tras una falla
    Dado que el servicio de alertas falló con 3 alertas sin enviar
    Cuando el servicio se recupera
    Entonces reintenta enviar las 3 alertas pendientes dentro de los siguientes 30 minutos
