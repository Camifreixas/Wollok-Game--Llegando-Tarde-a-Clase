
# Llegando Tarde A Clase
Es el primer día de cursada y la estudiante se quedó dormida, llega tarde a la UTN y el aula está al fondo del edificio. Para llegar a tiempo tiene que cruzar la entrada y enfrentarse a los obstaculos que se cruce en el camino y ¡no dejarse atrapar!.

## Cómo se juega
| Tecla | Qué hacés |
|---|---|
| <img src="assets/teclas_flechas.png" width="152"> | Caminás para donde quieras |
| <img src="assets/tecla_espacio.png" width="168"> | Tirás un bollo de papel hacia donde estás mirando |

- Cada golpe que recibís te saca vida y si se te acaban, no llegás a clase, **¡perdiste!**
- Si llegás a la puerta del aula tras derrotar a todos los enemigos y conseguir la llave **¡ganaste!**

## Objetos del juego
| | Nombre | Para qué sirve |
|---|---|---|
| <img src="assets/llave.png" width="48"> | La llave | Abre la puerta de vidrio de la entrada y te deja usar las escaleras. |
| <img src="assets/cafe.png" width="48"> | El café | Te devuelve energía, recuperás vida. |
| <img src="assets/tijera.png" width="48"> | Las tijeras | Te permiten usar el ascensor. |
| <img src="assets/mate.png" width="48"> | El mate | Te da fuerza, tus bollos de papel pegan más fuerte. |

## Los pisos de la facultad
| | Dónde estás | Qué pasa |
|---|---|---|
| <img src="assets/entrada_utn.png" width="260"> | **La entrada** | La puerta de vidrio está cerrada con llave, así que primero hay que encontrarla. Mientras tanto, un perro se cuela y te revuelve la mochila, una calculadora te apunta con la fórmula resolvente y una paloma te sigue a todos lados. |
| <img src="assets/nivel_intermedio.png" width="260"> | **Las escaleras** | El bedel recorre el pasillo y, si puede, te marca ausente. Hay que esquivarlo (o enfrentarlo) para llegar a las escaleras. |
| <img src="assets/nivel_laboratorio.png" width="260"> | **El laboratorio de informática** | Un laberinto entre filas de compus donde andan sueltos los bugs y los virus que dejaron otros. Si te tocan, perdés un corazón. Hay que derrotarlos a todos para poder salir, y si explorás bien, por ahi encontrás un cafecito escondido. |
| <img src="assets/nivel2_buffet.png" width="260"> | **El buffet** | Llegaste al último piso, pero la Maxi Medialuna cuida la puerta del aula. Esquivá sus disparos y llegá a la clase para ganar!. |

## Enemigos
Para subir al piso siguiente hay que derrotar a **todos** los enemigos que haya, menos al perro (ya vas a ver por qué). 

| | Nombre | Cómo te ataca | ¿Se puede matar? |
|---|---|---|---|
| <img src="assets/perro_derecha.png" width="48"> | El perro | No te lastima: si lo tocás, se queda con algo de tu mochila (lo que más le interesa; la llave nunca). | **No.** En este juego no avalamos el maltrato animal 🐶 (además, ¡es el perro de la facu!). |
| <img src="assets/calculadora.png" width="48"> | La calculadora | Se queda quieta y te tira la fórmula resolvente. El tiro sigue de largo por donde apuntó, así que se puede esquivar. Tocarla no hace nada. | Sí. |
| <img src="assets/paloma.png" width="48"> | La paloma | Te persigue y te picotea cuando te alcanza, aunque no se aleja de su zona. | Sí. Al caer, suelta las tijeras. |
| <img src="assets/bedel.png" width="48"> | El bedel | Va y viene por el pasillo y te tira "ausente". | Sí. Al caer, suelta el mate. |
| <img src="assets/bug.png" width="48"> | El bug | Camina sin parar por el laberinto y, si te toca, te saca un corazón. Después se toma un respiro antes de volver a pegar. | Sí. |
| <img src="assets/virus.png" width="48"> | El virus | Como el bug, pero bastante más rápido. Si te toca, también te saca un corazón. | Sí. |
| <img src="assets/maxi_medialuna.png" width="96"> | La Maxi Medialuna | Es enorme y custodia la puerta del aula. Te tira medialunas hacia donde estás. | Sí, pero aguanta muchísimo. |

## Conceptos
### Objetos
- Personaje: hay una sola estudiante la cual tiene vida, inventario y un tipo de disparo.
- Mapa: arma el nivel.
- Tablero: configura el tamaño, el titulo y el fondo del juego.
- Creador de Paredes: conoce las coordenadas de las paredes y crea una pared en cada coordenada pedida.
- Juego: guarda si la partida terminó y si se ganó o se perdió.
- Controles: configura el teclado y avisa a cada elemento con el que choca el personaje.
- Hud: dibuja los corazones según la vida.
- Enemigos vivos: conoce a todos los enemigos del nivel actual y sabe si todavía queda alguno por derrotar.
- `nivelIntermedio`, `laboratorio` y `nivel2`: cada uno arma su nivel.
- `disparoNormal` y `disparoPotenciado`: los dos tipos de disparo que puede tener el personaje.
- `izquierda`, `derecha`, `arriba` y `abajo`: las direcciones.
- `azar`: decide si pasa algo con cierta probabilidad (se usa en el ascensor, así se puede testear).

### Clases
- Pared: hay una por cada celda que no se puede atravesar
- Puerta y PuertasJuntas: celdas que dependiendo de si están abiertas o cerradas se pueden atravesar o no.
- Artefacto: es una superclase/claseAbstracta de los objetos que la estudiante puede agarrar
- PuertaAula: al pasar por ahí se gana el juego
- Escalera: lleva a otro nivel si se cumplen las condiciones (llave y enemigos derrotados)
- Ascensor: atajo a otro nivel que necesita la tijera
- Nivel: superclase de los niveles. Sabe cargarse (limpia el juego, pone el fondo, crea los elementos y ubica a la estudiante) y bloquear rectángulos de celdas
- Enemigo: es una superclase/claseAbstracta de todos los enemigos.
- Disparo y DisparoPersonaje: balas que avanzan celda por celda y explotan contra lo que las bloquea.
- Trayectoria y Patrulla: calculan cómo se mueve un disparo o un enemigo.
- Explosión: animación cuando algo explota (proyectiles).
- Corazón: cada corazón del HUD.

### Herencia
- Todos los artefactos heredan comportamientos y atributos de la superclase
- Los métodos que se comportan igual son: "crear()", "chocarCon()".
- El métodos que NO se comporta igual es: "usar()" 
  - Llave: abre la puerta.
  - Café: suma vida.
  - Tijera: permite usar el ascensor.
  - Mate: potencia el disparo.

### Polimorfismo
- Todos los elemtos que el personaje puede tocar entienden el mismo mensaje "chocarCon(personaje)".
- Todos los enemigos entienden "recibirDisparo(daño)" y "hayQueMatarlo()", pero cada uno responde distinto (por ejemplo el perro es invulnerable y no hace falta matarlo).
- Los dos tipos de disparo del personaje se usan igual, pero hacen distinto daño.
- Los niveles entienden "cargar()", pero cada uno crea cosas distintas.

## Gif
![Animación de llave](assets/gif_llave.gif)

## Nuevas Funcionalidades
1. Inventario a la vista
2. Desbloquear puerta luego de vencer a los enemigos
3. Desbloquear un nuevo nivel luego de abrir la puerta
4. Al derrotar a un enemigo, este libera un artefacto nuevo
5. Desbloquear un nuevo nivel al resolver puzles con artefactos del mapa.
