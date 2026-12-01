# language: es
Característica: Aviso de aumento de precio
  Como estudiante universitario, deseo que me avisen cuando una suscripción suba de precio,
  para decidir si me conviene seguir pagándola.

  Esquema del escenario: Avisar solo cuando el nuevo monto es mayor al anterior
    Dado que el último cobro registrado de "<servicio>" fue "<monto_anterior>"
    Cuando se registra un nuevo cobro de "<monto_nuevo>"
    Entonces el sistema "<accion>" un aviso con el monto anterior, el nuevo y la diferencia "<diferencia>"

    Ejemplos:
      | servicio  | monto_anterior | monto_nuevo | diferencia | accion     |
      | Netflix   | S/ 24,90       | S/ 29,90    | S/ 5,00    | envía      |
      | Spotify   | S/ 16,90       | S/ 16,90    | S/ 0,00    | no envía   |
      | Canva Pro | S/ 19,90       | S/ 17,90    | -S/ 2,00   | no envía   |

  Escenario: Elegir qué hacer con el aviso
    Dado que recibí el aviso de aumento de precio de "Netflix"
    Cuando lo abro
    Entonces puedo elegir "Seguir" o "Evaluar cancelación"
