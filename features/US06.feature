# language: es
Característica: Recibir una alerta antes del cobro
  Como usuario, deseo recibir una alerta antes de cada renovación con el servicio,
  el monto y la fecha, para decidir a tiempo si mantengo o cancelo la suscripción.

  Antecedentes:
    Dado que la anticipación configurada es de 5 días
    Y que la notificación push está habilitada

  Esquema del escenario: Recibir la alerta con servicio, monto y fecha
    Dado que tengo la suscripción "<servicio>" con cobro de "<monto>" el "<fecha_cobro>"
    Cuando la fecha actual es "<fecha_actual>"
    Entonces recibo una notificación que muestra "<servicio>", "<monto>" y "<fecha_cobro>"

    Ejemplos:
      | servicio  | monto     | fecha_cobro | fecha_actual |
      | Netflix   | S/ 24,90  | 15/03/2026  | 10/03/2026   |
      | Spotify   | S/ 16,90  | 20/03/2026  | 15/03/2026   |
      | Canva Pro | S/ 19,90  | 28/03/2026  | 23/03/2026   |

  Escenario: Abrir la alerta y elegir qué hacer
    Dado que recibí la alerta de cobro de "Netflix"
    Cuando abro la alerta
    Entonces veo las opciones "Mantener" y "Cancelar"

  Escenario: No enviar una alerta duplicada en el mismo ciclo
    Dado que ya recibí la alerta de "Netflix" para el cobro del 15/03/2026
    Cuando llega la fecha de cobro del 15/03/2026
    Entonces no se envía otra alerta de ese ciclo
