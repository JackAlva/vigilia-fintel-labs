# language: es
Característica: Umbral de uso por suscripción
  Como usuario, deseo definir cuántas veces por semana debo usar un servicio para que valga la pena,
  para que las recomendaciones respeten mi criterio.

  Esquema del escenario: Guardar el umbral indicado
    Dado que abro la configuración de la suscripción "<servicio>"
    Cuando indico un umbral de "<umbral>" veces por semana
    Entonces el umbral de "<umbral>" veces por semana queda guardado para "<servicio>"

    Ejemplos:
      | servicio | umbral |
      | Netflix  | 3      |
      | Spotify  | 5      |
      | Canva    | 1      |

  Escenario: Usar un umbral por defecto cuando no defino uno
    Dado que no definí un umbral para "Netflix"
    Cuando se evalúa la suscripción
    Entonces se usa el umbral por defecto de 3 veces por semana
    Y el umbral por defecto se muestra en pantalla
