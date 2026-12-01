# language: es
Característica: Protección de los datos del usuario
  Como usuario, deseo que mis datos estén protegidos,
  para confiar en VigilIA al compartir información sobre mis gastos.

  Escenario: Transmitir los datos cifrados
    Dado que los datos viajan entre la app y el servidor
    Entonces se transmiten cifrados mediante HTTPS/TLS

  Esquema del escenario: Almacenar los datos con cifrado y sin información bancaria sensible
    Dado que se guarda el dato "<dato>"
    Entonces "<tratamiento>"

    Ejemplos:
      | dato                      | tratamiento                           |
      | correo del usuario        | se almacena cifrado                   |
      | monto y fecha de cobro    | se almacena cifrado                   |
      | número completo de tarjeta | no se guarda                          |
      | contraseña del banco      | no se guarda                          |

  Escenario: Bloquear el acceso a datos de otro usuario
    Dado que soy el usuario "A" con sesión iniciada
    Cuando envío una solicitud para ver las suscripciones del usuario "B"
    Entonces el sistema bloquea la solicitud
    Y no se muestra ningún dato del usuario "B"

  Escenario: Cumplir la Ley 29733 de protección de datos personales
    Dado el tratamiento de datos personales de un usuario
    Entonces se solicita su consentimiento informado antes de usar sus datos
    Y el usuario puede solicitar la eliminación de sus datos
