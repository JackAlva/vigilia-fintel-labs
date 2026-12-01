# language: es
Característica: Configurar la anticipación y el canal de las alertas
  Como joven profesional, deseo elegir con cuántos días de anticipación y por qué canal
  recibo las alertas, para que lleguen cuando y donde sí las veo.

  Esquema del escenario: Respetar la anticipación elegida
    Dado que tengo la suscripción "Spotify" con cobro el "20/03/2026"
    Y que abro mis preferencias
    Cuando selecciono la anticipación "<opción>"
    Entonces las próximas alertas se envían "<alertas_esperadas>"

    Ejemplos:
      | opción  | alertas_esperadas                              |
      | 14 días | el 06/03/2026                                  |
      | 5 días  | el 15/03/2026                                  |
      | ambos   | el 06/03/2026 y el 15/03/2026                  |

  Escenario: Recibir la alerta por el canal elegido
    Dado que elijo la notificación push como canal
    Cuando se genera una alerta
    Entonces la alerta llega por notificación push

  Escenario: Usar valores por defecto si no configuro nada
    Dado que no configuré mis preferencias
    Cuando se genera una alerta
    Entonces se usan 5 días de anticipación
    Y la alerta llega por notificación push
