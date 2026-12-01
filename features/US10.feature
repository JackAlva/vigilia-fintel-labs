# language: es
Característica: Puntualidad de las alertas
  Como usuario, deseo que las alertas lleguen en el momento previsto,
  para tener tiempo de actuar antes del cobro.

  Esquema del escenario: Medir la puntualidad en una prueba de 100 alertas
    Dado que hay 100 alertas programadas en una prueba
    Cuando llega su hora de envío
    Y "<a_tiempo>" alertas se entregan con una diferencia máxima de 15 minutos
    Entonces la prueba "<resultado>" el criterio de al menos 95 % de entregas puntuales

    Ejemplos:
      | a_tiempo | resultado |
      | 100      | cumple    |
      | 95       | cumple    |
      | 94       | no cumple |

  Esquema del escenario: Recuperar alertas pendientes al volver la conexión
    Dado que mi celular estuvo sin conexión y tenía una alerta de cobro el "<fecha_cobro>"
    Cuando recupera la conexión el "<fecha_reconexion>"
    Entonces la alerta pendiente "<entrega>"

    Ejemplos:
      | fecha_cobro | fecha_reconexion | entrega     |
      | 15/03/2026  | 13/03/2026       | se recibe   |
      | 15/03/2026  | 15/03/2026       | se recibe   |
      | 15/03/2026  | 16/03/2026       | no se recibe |
