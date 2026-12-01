# language: es
Característica: Detección de servicios redundantes
  Como estudiante universitario, deseo que VigilIA me avise cuando tengo servicios parecidos,
  para no pagar por contenido que se solapa.

  Escenario: Avisar cuando hay dos servicios de la misma categoría
    Dado que tengo estas suscripciones de la categoría "música":
      | servicio      | monto mensual |
      | Spotify       | S/ 16,90      |
      | YouTube Music | S/ 14,90      |
    Cuando abro el panel
    Entonces aparece un aviso con "Spotify" y "YouTube Music"
    Y el aviso muestra un costo conjunto de "S/ 31,80"

  Esquema del escenario: No volver a mostrar el aviso descartado durante 30 días
    Dado que descarté el aviso de servicios redundantes
    Cuando vuelvo al panel "<dias>" días después
    Entonces el aviso "<estado>"

    Ejemplos:
      | dias | estado        |
      | 1    | no se muestra    |
      | 30   | no se muestra    |
      | 31   | se muestra       |
