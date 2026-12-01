# language: es
Característica: Panel fácil de entender
  Como usuario sin experiencia financiera, deseo entender mi panel de gasto sin ayuda,
  para actuar rápido.

  Esquema del escenario: Prueba de usabilidad con 5 personas del segmento
    Dado que 5 personas del segmento usan el panel por primera vez
    Cuando se les pide indicar cuánto gastan al mes y qué suscripción cancelarían
    Y "<logran>" de ellas lo logran en menos de 1 minuto y sin ayuda
    Entonces la prueba "<resultado>" el criterio de al menos 4 de 5 personas

    Ejemplos:
      | logran | resultado |
      | 5      | cumple    |
      | 4      | cumple    |
      | 3      | no cumple |

  Escenario: Leer el panel en el celular con lenguaje cotidiano
    Dado que se muestra el panel en el celular
    Cuando se lee
    Entonces usa lenguaje cotidiano
    Y los textos tienen un tamaño de al menos 14 puntos
