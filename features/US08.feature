# language: es
Característica: Aviso de fin de prueba gratuita
  Como joven profesional, deseo recibir un aviso cuando una prueba gratuita esté por terminar,
  para cancelarla antes de que me cobren.

  Antecedentes:
    Dado que la anticipación configurada es de 5 días

  Esquema del escenario: Recibir el aviso con el monto que se cobraría
    Dado que tengo la prueba gratuita de "<servicio>" que termina el "<fin_prueba>"
    Y que al terminar se cobrarían "<monto>"
    Cuando la fecha actual es "<fecha_actual>"
    Entonces recibo una alerta que indica "<monto>" y la fecha "<fin_prueba>"

    Ejemplos:
      | servicio    | fin_prueba | monto    | fecha_actual |
      | Crunchyroll | 10/04/2026 | S/ 19,90 | 05/04/2026   |
      | Canva Pro   | 18/04/2026 | S/ 19,90 | 13/04/2026   |

  Escenario: Cancelar desde la alerta
    Dado que recibí la alerta de fin de prueba de "Crunchyroll"
    Cuando elijo "Cancelar"
    Entonces veo la guía de cancelación de "Crunchyroll"

  Escenario: No recibir más alertas de una prueba cancelada
    Dado que cancelé la prueba gratuita de "Crunchyroll"
    Cuando llega su fecha de fin, el 10/04/2026
    Entonces no recibo más alertas de esa prueba
