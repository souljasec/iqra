-- Everyday Stories, es: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Esta es la historia de Lena y un niño con una vieja bicicleta roja.
' || replace(replace(body, '

Tengo la vieja bicicleta de mi abuelo.', '

Ahora la misma historia, contada por Leo.
Tengo la vieja bicicleta de mi abuelo.'), '

¿Lena tiene un restaurante?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Lena tiene un restaurante?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '1. La vieja bicicleta roja'
  AND substr(body, 1, 45) = 'Lena tiene una pequeña tienda de bicicletas.
' AND instr(body, '

Tengo la vieja bicicleta de mi abuelo.') AND instr(body, '

¿Lena tiene un restaurante?');
UPDATE texts SET body = 'Aquí va la historia de Omar, un chofer de autobús en una ciudad grande.
' || replace(replace(body, '

Hoy es mi primer día en mi nuevo trabajo.', '

Ahora la misma historia, contada por el hombre alto del traje nuevo.
Hoy es mi primer día en mi nuevo trabajo.'), '

¿Omar maneja un auto o un autobús?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Omar maneja un auto o un autobús?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '2. La caja de almuerzo en el autobús'
  AND substr(body, 1, 45) = 'Omar maneja un autobús en una ciudad grande.
' AND instr(body, '

Hoy es mi primer día en mi nuevo trabajo.') AND instr(body, '

¿Omar maneja un auto o un autobús?');
UPDATE texts SET body = 'Esta es la historia de Mei, una enfermera que oye música por la noche.
' || replace(replace(body, '

Me gusta el piano, pero una parte de mi canción es muy difícil.', '

Ahora la misma historia, contada por Nora.
Me gusta el piano, pero una parte de mi canción es muy difícil.'), '

¿Mei es profesora o enfermera?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Mei es profesora o enfermera?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '3. Música por la noche'
  AND substr(body, 1, 62) = 'Mei es enfermera y empieza a trabajar temprano por la mañana.
' AND instr(body, '

Me gusta el piano, pero una parte de mi canción es muy difícil.') AND instr(body, '

¿Mei es profesora o enfermera?');
UPDATE texts SET body = 'Esta historia es sobre Diego y Luz, que hacen una sopa para mamá.
' || replace(replace(body, '

Mi mamá está enferma, y mi papá quiere cocinar para ella.', '

Ahora la misma historia, contada por Luz.
Mi mamá está enferma, y mi papá quiere cocinar para ella.'), '

¿Mamá está bien o enferma hoy?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Mamá está bien o enferma hoy?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '4. Demasiada sal'
  AND substr(body, 1, 23) = 'Mamá está enferma hoy.
' AND instr(body, '

Mi mamá está enferma, y mi papá quiere cocinar para ella.') AND instr(body, '

¿Mamá está bien o enferma hoy?');
UPDATE texts SET body = 'Aquí va la historia de Grace, su teléfono nuevo y su nieto Daniel.
' || replace(replace(body, '

Soy estudiante, y todos los domingos a las siete llamo a mi abuela.', '

Ahora la misma historia, contada por Daniel.
Soy estudiante, y todos los domingos a las siete llamo a mi abuela.'), '

¿Dónde estudia Daniel?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde estudia Daniel?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '5. El teléfono nuevo de la abuela'
  AND substr(body, 1, 21) = 'Grace vive en Kenia.
' AND instr(body, '

Soy estudiante, y todos los domingos a las siete llamo a mi abuela.') AND instr(body, '

¿Dónde estudia Daniel?');
UPDATE texts SET body = 'Esta historia es sobre un niño, Yusuf, y su libro de la biblioteca.
' || replace(replace(body, '

A mi hijo Yusuf le gusta leer, pero no le gusta limpiar.', '

Ahora la misma historia, contada por la mamá de Yusuf.
A mi hijo Yusuf le gusta leer, pero no le gusta limpiar.'), '

¿Cuántos años tiene Yusuf?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuántos años tiene Yusuf?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '6. El libro debajo de la cama'
  AND substr(body, 1, 58) = 'Yusuf tiene nueve años y tiene un libro de la biblioteca.
' AND instr(body, '

A mi hijo Yusuf le gusta leer, pero no le gusta limpiar.') AND instr(body, '

¿Cuántos años tiene Yusuf?');
UPDATE texts SET body = 'Esta es la historia de Hana, que vende paraguas en un mercado.
' || replace(replace(body, '

Yo vendo joyas al lado de Hana en el mercado.', '

Ahora la misma historia, contada por la mujer de las joyas.
Yo vendo joyas al lado de Hana en el mercado.'), '

¿Qué vende Hana en el mercado?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué vende Hana en el mercado?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '7. Paraguas bajo el sol'
  AND substr(body, 1, 35) = 'Hana vende paraguas en un mercado.
' AND instr(body, '

Yo vendo joyas al lado de Hana en el mercado.') AND instr(body, '

¿Qué vende Hana en el mercado?');
UPDATE texts SET body = 'Aquí va la historia de Peter, que trabaja de noche en un pequeño hotel.
' || replace(replace(body, '

Estoy de vacaciones, y mi avión llega muy tarde.', '

Ahora la misma historia, contada por el huésped del hotel.
Estoy de vacaciones, y mi avión llega muy tarde.'), '

¿Dónde trabaja Peter por la noche?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Peter por la noche?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '8. La habitación doce'
  AND substr(body, 1, 64) = 'Peter trabaja por la noche en la recepción de un hotel pequeño.
' AND instr(body, '

Estoy de vacaciones, y mi avión llega muy tarde.') AND instr(body, '

¿Dónde trabaja Peter por la noche?');
UPDATE texts SET body = 'Esta historia es sobre Anika y la planta verde al lado de su escritorio.
' || replace(replace(body, '

Mi escritorio está al lado del escritorio de Anika.', '

Ahora la misma historia, contada por un compañero de Anika.
Mi escritorio está al lado del escritorio de Anika.'), '

¿Dónde trabaja Anika?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Anika?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '9. La planta verde'
  AND substr(body, 1, 54) = 'Anika trabaja todo el día con números en una oficina.
' AND instr(body, '

Mi escritorio está al lado del escritorio de Anika.') AND instr(body, '

¿Dónde trabaja Anika?');
UPDATE texts SET body = 'Esta es la historia de Tariq, un hombre fuerte que va al dentista.
' || replace(replace(body, '

Hoy estoy en el dentista con mi papá.', '

Ahora la misma historia, contada por la niña.
Hoy estoy en el dentista con mi papá.'), '

¿En qué trabaja Tariq?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿En qué trabaja Tariq?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '10. La valiente'
  AND substr(body, 1, 49) = 'Tariq construye casas, y es muy grande y fuerte.
' AND instr(body, '

Hoy estoy en el dentista con mi papá.') AND instr(body, '

¿En qué trabaja Tariq?');
UPDATE texts SET body = 'Aquí va la historia de Elena, una panadera con un gran problema.
' || replace(replace(body, '

Mi bebé no duerme mucho por la noche.', '

Ahora la misma historia, contada por la señora Pappas, la vecina.
Mi bebé no duerme mucho por la noche.'), '

¿Cuál es el trabajo de Elena?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál es el trabajo de Elena?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '11. Pan a las seis'
  AND substr(body, 1, 41) = 'Elena es panadera en una ciudad pequeña.
' AND instr(body, '

Mi bebé no duerme mucho por la noche.') AND instr(body, '

¿Cuál es el trabajo de Elena?');
UPDATE texts SET body = 'Esta es la historia de Nils, un viejo marinero al que le encanta pescar.
' || replace(replace(body, '

A mi abuelo le gusta comprar aparatos electrónicos.', '

Ahora la misma historia, contada por Liv.
A mi abuelo le gusta comprar aparatos electrónicos.'), '

¿Qué le encanta a Nils?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué le encanta a Nils?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '12. El gran pez'
  AND substr(body, 1, 55) = 'Nils es un viejo marinero, y ahora tiene mucho tiempo.
' AND instr(body, '

A mi abuelo le gusta comprar aparatos electrónicos.') AND instr(body, '

¿Qué le encanta a Nils?');
UPDATE texts SET body = 'Esta historia es sobre Amara y su primer día en un restaurante nuevo.
' || replace(replace(body, '

Almuerzo aquí todas las semanas, y siempre pido la misma ensalada.', '

Ahora la misma historia, contada por el hombre de la mesa cinco.
Almuerzo aquí todas las semanas, y siempre pido la misma ensalada.'), '

¿Dónde trabaja Amara?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Amara?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '13. La mesa cinco'
  AND substr(body, 1, 55) = 'Hoy es el primer día de Amara en un restaurante nuevo.
' AND instr(body, '

Almuerzo aquí todas las semanas, y siempre pido la misma ensalada.') AND instr(body, '

¿Dónde trabaja Amara?');
UPDATE texts SET body = 'Aquí va la historia de Luca, que lleva un paquete a las colinas.
' || replace(replace(body, '

Todos los días subo y bajo por este camino en mi bicicleta.', '

Ahora la misma historia, contada por la niña de la bicicleta.
Todos los días subo y bajo por este camino en mi bicicleta.'), '

¿Cuál es el trabajo de Luca?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál es el trabajo de Luca?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '14. El mapa de papel'
  AND substr(body, 1, 62) = 'Luca maneja un camión pequeño y le lleva paquetes a la gente.
' AND instr(body, '

Todos los días subo y bajo por este camino en mi bicicleta.') AND instr(body, '

¿Cuál es el trabajo de Luca?');
UPDATE texts SET body = 'Esta historia es sobre Inés, una estudiante, y su bolsa muy pesada.
' || replace(replace(body, '

De verdad disfruto hacer ejercicio.', '

Ahora la misma historia, contada por Marco.
De verdad disfruto hacer ejercicio.'), '

¿Adónde se está mudando Inés?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Adónde se está mudando Inés?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '15. La bolsa pesada'
  AND substr(body, 1, 61) = 'Inés es estudiante y se está mudando a un apartamento nuevo.
' AND instr(body, '

De verdad disfruto hacer ejercicio.') AND instr(body, '

¿Adónde se está mudando Inés?');
UPDATE texts SET body = 'Esta es la historia de Kofi y su asiento en un tren.
' || replace(replace(body, '

Voy a mi casa a ver a mi familia.', '

Ahora la misma historia, contada por la mujer del asiento.
Voy a mi casa a ver a mi familia.'), '

¿Dónde tiene que estar Kofi hoy?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde tiene que estar Kofi hoy?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '16. Un asiento, dos boletos'
  AND substr(body, 1, 54) = 'Kofi vende teléfonos, y hoy tiene una reunión grande.
' AND instr(body, '

Voy a mi casa a ver a mi familia.') AND instr(body, '

¿Dónde tiene que estar Kofi hoy?');
UPDATE texts SET body = 'Aquí va la historia de Rosa y la tarea de matemáticas de su hija.
' || replace(replace(body, '

Mi mamá quiere ayudarme, pero se frustra.', '

Ahora la misma historia, contada por Lupe.
Mi mamá quiere ayudarme, pero se frustra.'), '

¿Dónde trabaja Rosa?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Rosa?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '17. Matemáticas en la mesa de la cocina'
  AND substr(body, 1, 65) = 'Rosa trabaja en una fábrica que hace teclados para computadoras.
' AND instr(body, '

Mi mamá quiere ayudarme, pero se frustra.') AND instr(body, '

¿Dónde trabaja Rosa?');
UPDATE texts SET body = 'Esta historia es sobre Iván, que tiene demasiados tomates.
' || replace(replace(body, '

Me cae bien mi vecino Iván, pero no puedo comer más tomates.', '

Ahora la misma historia, contada por una vecina de Iván.
Me cae bien mi vecino Iván, pero no puedo comer más tomates.'), '

¿Qué tiene Iván detrás de su casa?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué tiene Iván detrás de su casa?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '18. Demasiados tomates'
  AND substr(body, 1, 48) = 'Iván tiene un pequeño jardín detrás de su casa.
' AND instr(body, '

Me cae bien mi vecino Iván, pero no puedo comer más tomates.') AND instr(body, '

¿Qué tiene Iván detrás de su casa?');
UPDATE texts SET body = 'Aquí va la historia de Farid, Mona y la ventana de su oficina.
' || replace(replace(body, '

Trabajo cerca de Farid y Mona, y tengo un problema.', '

Ahora la misma historia, contada por alguien que trabaja con ellos.
Trabajo cerca de Farid y Mona, y tengo un problema.'), '

¿Dónde trabajan Farid y Mona?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabajan Farid y Mona?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '19. Abierta o cerrada'
  AND substr(body, 1, 43) = 'Farid y Mona trabajan en la misma oficina.
' AND instr(body, '

Trabajo cerca de Farid y Mona, y tengo un problema.') AND instr(body, '

¿Dónde trabajan Farid y Mona?');
UPDATE texts SET body = 'Esta es la historia de Arthur, que no puede encontrar sus lentes.
' || replace(replace(body, '

Mi esposo pierde sus lentes todos los días.', '

Ahora la misma historia, contada por June, la esposa de Arthur.
Mi esposo pierde sus lentes todos los días.'), '

¿Cuántos años tiene Arthur?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuántos años tiene Arthur?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '20. Los lentes de Arthur'
  AND substr(body, 1, 52) = 'Arthur tiene setenta y cinco años, y ya no trabaja.
' AND instr(body, '

Mi esposo pierde sus lentes todos los días.') AND instr(body, '

¿Cuántos años tiene Arthur?');
UPDATE texts SET body = 'Esta es la historia de Nadia, un pastel de cumpleaños y su amiga del trabajo.
' || replace(replace(body, '

Mi amiga Nadia recuerda todos los cumpleaños de nuestra oficina.', '

Ahora la misma historia, contada por Maya, la amiga de Nadia.
Mi amiga Nadia recuerda todos los cumpleaños de nuestra oficina.'), '

¿Dónde trabajaba Nadia?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabajaba Nadia?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '21. Un día antes'
  AND substr(body, 1, 67) = 'Nadia trabajaba para un dentista en una oficina con mucho trabajo.
' AND instr(body, '

Mi amiga Nadia recuerda todos los cumpleaños de nuestra oficina.') AND instr(body, '

¿Dónde trabajaba Nadia?');
UPDATE texts SET body = 'Esta historia es sobre Samuel, un nuevo profesor, y su primera mañana en la escuela.
' || replace(replace(body, '

Queríamos hacerle una broma al nuevo profesor.', '

Ahora la misma historia, contada por Mary, una chica de la clase.
Queríamos hacerle una broma al nuevo profesor.'), '

¿Quién era Samuel?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién era Samuel?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '22. El nuevo profesor'
  AND substr(body, 1, 78) = 'Samuel era un nuevo profesor de ciencias en una pequeña escuela de la ciudad.
' AND instr(body, '

Queríamos hacerle una broma al nuevo profesor.') AND instr(body, '

¿Quién era Samuel?');
UPDATE texts SET body = 'Aquí va la historia de Marta, que encuentra una vieja carta debajo de su cama.
' || replace(replace(body, '

Mi hermana escribía historias inventadas todas las noches.', '

Ahora la misma historia, contada por alguien de la familia de Marta.
Mi hermana escribía historias inventadas todas las noches.'), '

¿Dónde trabajaba Marta?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabajaba Marta?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '23. Una carta para mí'
  AND substr(body, 1, 59) = 'Marta trabajaba en la oficina de una empresa de autobuses.
' AND instr(body, '

Mi hermana escribía historias inventadas todas las noches.') AND instr(body, '

¿Dónde trabajaba Marta?');
UPDATE texts SET body = 'Esta es la historia de Ali, un taxista, y su viaje a una fiesta.
' || replace(replace(body, '

Mi hijo nunca llega tarde, así que yo estaba preocupada.', '

Ahora la misma historia, contada por la madre de Ali.
Mi hijo nunca llega tarde, así que yo estaba preocupada.'), '

¿Quién iba a estar en la fiesta?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién iba a estar en la fiesta?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '24. La llanta desinflada'
  AND substr(body, 1, 62) = 'Ali manejaba un taxi en la ciudad, pero hoy era su día libre.
' AND instr(body, '

Mi hijo nunca llega tarde, así que yo estaba preocupada.') AND instr(body, '

¿Quién iba a estar en la fiesta?');
UPDATE texts SET body = 'Aquí va la historia de Priya, que quiere aprender a nadar.
' || replace(replace(body, '

Tengo doce años y enseño natación con mi tía.', '

Ahora la misma historia, contada por la entrenadora, de doce años.
Tengo doce años y enseño natación con mi tía.'), '

¿Dónde trabajaba Priya?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabajaba Priya?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '25. Al agua'
  AND substr(body, 1, 77) = 'Priya dirigía una pequeña tienda de ropa en una ciudad con mucho movimiento.
' AND instr(body, '

Tengo doce años y enseño natación con mi tía.') AND instr(body, '

¿Dónde trabajaba Priya?');
UPDATE texts SET body = 'Esta historia es sobre Jonas y su lavadora descompuesta.
' || replace(replace(body, '

Mi hermano normalmente tiene buenas ideas, pero no el fin de semana pasado.', '

Ahora la misma historia, contada por la hermana de Jonas.
Mi hermano normalmente tiene buenas ideas, pero no el fin de semana pasado.'), '

¿Qué se detuvo un sábado?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué se detuvo un sábado?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '26. La lavadora'
  AND substr(body, 1, 67) = 'Un sábado, la lavadora de Jonas se detuvo con toda su ropa dentro.
' AND instr(body, '

Mi hermano normalmente tiene buenas ideas, pero no el fin de semana pasado.') AND instr(body, '

¿Qué se detuvo un sábado?');
UPDATE texts SET body = 'Aquí va la historia de Chen, un guardia de noche que escucha un ruido extraño.
' || replace(replace(body, '

Me desperté temprano y encontré una cama vacía en mi patio.', '

Ahora la misma historia, contada por el granjero de al lado.
Me desperté temprano y encontré una cama vacía en mi patio.'), '

¿Dónde trabajaba Chen?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabajaba Chen?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '27. El ruido en la noche'
  AND substr(body, 1, 56) = 'Chen era guardia de noche en una gran tienda de comida.
' AND instr(body, '

Me desperté temprano y encontré una cama vacía en mi patio.') AND instr(body, '

¿Dónde trabajaba Chen?');
UPDATE texts SET body = 'Esta es la historia de Fátima, sus niños y una caja en la puerta.
' || replace(replace(body, '

Nuestra vecina llegó tarde a su casa, y le llevamos la caja.', '

Ahora la misma historia, contada por uno de los niños de Fátima.
Nuestra vecina llegó tarde a su casa, y le llevamos la caja.'), '

¿Con quién vivía Fátima?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Con quién vivía Fátima?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '28. La caja que hablaba'
  AND substr(body, 1, 52) = 'Fátima vivía con sus dos niños y su bebé, una niña.
' AND instr(body, '

Nuestra vecina llegó tarde a su casa, y le llevamos la caja.') AND instr(body, '

¿Con quién vivía Fátima?');
UPDATE texts SET body = 'Aquí va la historia de Walter, que quiere correr en una carrera de la ciudad.
' || replace(replace(body, '

Mi esposo nunca me escucha a mí ni al médico.', '

Ahora la misma historia, contada por la esposa de Walter.
Mi esposo nunca me escucha a mí ni al médico.'), '

¿Quién era Walter?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién era Walter?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '29. El último lugar'
  AND substr(body, 1, 60) = 'Walter era un cartero jubilado y tenía sesenta y tres años.
' AND instr(body, '

Mi esposo nunca me escucha a mí ni al médico.') AND instr(body, '

¿Quién era Walter?');
UPDATE texts SET body = 'Esta es la historia de Sofía y la vieja silla verde de su padre.
' || replace(replace(body, '

Soy una mujer que compra y vende cosas viejas.', '

Ahora la misma historia, contada por la mujer que compró la silla.
Soy una mujer que compra y vende cosas viejas.'), '

¿En qué trabajaba Sofía?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿En qué trabajaba Sofía?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '30. La silla verde'
  AND substr(body, 1, 77) = 'Sofía cortaba el pelo en un pequeño local en una calle con mucho movimiento.
' AND instr(body, '

Soy una mujer que compra y vende cosas viejas.') AND instr(body, '

¿En qué trabajaba Sofía?');
UPDATE texts SET body = 'Aquí va la historia de Kwame, un granjero que está esperando la lluvia.
' || replace(replace(body, '

Mi nieto ama su radio.', '

Ahora la misma historia, contada por la abuela de Kwame.
Mi nieto ama su radio.'), '

¿Qué dijo la radio el lunes?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué dijo la radio el lunes?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '31. Mañana va a llover'
  AND substr(body, 1, 63) = 'Kwame tenía una pequeña granja y una bolsa grande de semillas.
' AND instr(body, '

Mi nieto ama su radio.') AND instr(body, '

¿Qué dijo la radio el lunes?');
UPDATE texts SET body = 'Esta historia es sobre Dina y un hombre muy cansado que visita su tienda.
' || replace(replace(body, '

No voy a olvidar la semana pasada.', '

Ahora la misma historia, contada por el hombre de la tos.
No voy a olvidar la semana pasada.'), '

¿Quién trabajaba en la tienda de medicinas?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién trabajaba en la tienda de medicinas?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '32. Lee la etiqueta'
  AND substr(body, 1, 59) = 'Dina trabajaba en una pequeña tienda que vendía medicinas.
' AND instr(body, '

No voy a olvidar la semana pasada.') AND instr(body, '

¿Quién trabajaba en la tienda de medicinas?');
UPDATE texts SET body = 'Aquí va la historia de Leila, su primer trabajo y su primer sueldo.
' || replace(replace(body, '

Mi hija tiene su primer trabajo.', '

Ahora la misma historia, contada por el padre de Leila.
Mi hija tiene su primer trabajo.'), '

¿Qué empezó Leila el mes pasado?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué empezó Leila el mes pasado?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '33. El primer sueldo'
  AND substr(body, 1, 68) = 'Leila empezó su primer trabajo en una oficina grande el mes pasado.
' AND instr(body, '

Mi hija tiene su primer trabajo.') AND instr(body, '

¿Qué empezó Leila el mes pasado?');
UPDATE texts SET body = 'Esta es la historia de un niño llamado Pablo y su diente flojo.
' || replace(replace(body, '

Hoy mi hermanito perdió un diente, o casi lo perdió.', '

Ahora la misma historia, contada por la hermana mayor de Pablo.
Hoy mi hermanito perdió un diente, o casi lo perdió.'), '

¿Cuántos años tenía Pablo?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuántos años tenía Pablo?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '34. El diente perdido'
  AND substr(body, 1, 48) = 'Pablo tenía seis años, y tenía un diente flojo.
' AND instr(body, '

Hoy mi hermanito perdió un diente, o casi lo perdió.') AND instr(body, '

¿Cuántos años tenía Pablo?');
UPDATE texts SET body = 'Aquí va la historia de Hassan, que ayuda a una familia a mudarse.
' || replace(replace(body, '

La semana pasada nos mudamos a un apartamento nuevo, y nunca lo voy a olvidar.', '

Ahora la misma historia, contada por la madre de la familia.
La semana pasada nos mudamos a un apartamento nuevo, y nunca lo voy a olvidar.'), '

¿Cuál era el trabajo de Hassan?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál era el trabajo de Hassan?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '35. La caja número nueve'
  AND substr(body, 1, 70) = 'Hassan tenía un trabajo: ayudaba a la gente a mudarse a casas nuevas.
' AND instr(body, '

La semana pasada nos mudamos a un apartamento nuevo, y nunca lo voy a olvidar.') AND instr(body, '

¿Cuál era el trabajo de Hassan?');
UPDATE texts SET body = 'Esta es la historia de Olga y un hombre mayor que ve cada mañana.
' || replace(replace(body, '

He vivido en esta calle por treinta años.', '

Ahora la misma historia, contada por el hombre mayor del perro.
He vivido en esta calle por treinta años.'), '

¿Quién tomaba fotos de la calle?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién tomaba fotos de la calle?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '36. La misma calle'
  AND substr(body, 1, 51) = 'Olga viajaba mucho y tomaba fotos para su trabajo.
' AND instr(body, '

He vivido en esta calle por treinta años.') AND instr(body, '

¿Quién tomaba fotos de la calle?');
UPDATE texts SET body = 'Aquí va la historia de Raj y la comida que lleva a la oficina.
' || replace(replace(body, '

Raj es el peor mentiroso de nuestra oficina.', '

Ahora la misma historia, contada por un compañero de trabajo de Raj.
Raj es el peor mentiroso de nuestra oficina.'), '

¿Qué llevaron todos a la oficina el viernes?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué llevaron todos a la oficina el viernes?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '37. El almuerzo de la oficina'
  AND substr(body, 1, 65) = 'El viernes todos en la oficina llevaron comida para el almuerzo.
' AND instr(body, '

Raj es el peor mentiroso de nuestra oficina.') AND instr(body, '

¿Qué llevaron todos a la oficina el viernes?');
UPDATE texts SET body = 'Esta historia es sobre Emil, una vieja chaqueta y un viejo boleto de tren.
' || replace(replace(body, '

Cuando yo era joven, quería ser actor.', '

Ahora la misma historia, contada por el abuelo de Emil.
Cuando yo era joven, quería ser actor.'), '

¿Qué encontró Emil en la caja?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué encontró Emil en la caja?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '38. La chaqueta del abuelo'
  AND substr(body, 1, 65) = 'Emil encontró la vieja chaqueta marrón de su abuelo en una caja.
' AND instr(body, '

Cuando yo era joven, quería ser actor.') AND instr(body, '

¿Qué encontró Emil en la caja?');
UPDATE texts SET body = 'Aquí va la historia de Lucía, el anciano señor Silva y un loro verde.
' || replace(replace(body, '

Tengo a Coco desde hace quince años.', '

Ahora la misma historia, contada por el señor Silva.
Tengo a Coco desde hace quince años.'), '

¿Quién tenía un loro?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Quién tenía un loro?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '39. Lo que dijo el pájaro'
  AND substr(body, 1, 61) = 'Lucía tenía un trabajo nuevo: cuidar al anciano señor Silva.
' AND instr(body, '

Tengo a Coco desde hace quince años.') AND instr(body, '

¿Quién tenía un loro?');
UPDATE texts SET body = 'Esta es la historia de Astrid, una veterinaria, en una mañana de nieve.
' || replace(replace(body, '

Les voy a contar sobre la mañana más larga de mi año.', '

Ahora la misma historia, contada por el granjero de la vaca enferma.
Les voy a contar sobre la mañana más larga de mi año.'), '

¿Cuál era el trabajo de Astrid?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál era el trabajo de Astrid?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '40. Nieve en el camino'
  AND substr(body, 1, 45) = 'Astrid era veterinaria en un pueblo pequeño.
' AND instr(body, '

Les voy a contar sobre la mañana más larga de mi año.') AND instr(body, '

¿Cuál era el trabajo de Astrid?');
UPDATE texts SET body = 'Esta historia es sobre Rafael, un repartidor cuyo celular se apaga a cada rato.
' || replace(replace(body, '

Mi hermano Rafael quería comprar un celular nuevo la semana pasada.', '

Ahora la misma historia, contada por la hermana de Rafael.
Mi hermano Rafael quería comprar un celular nuevo la semana pasada.'), '

¿Por qué el celular de Rafael necesita funcionar todo el día?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué el celular de Rafael necesita funcionar todo el día?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '41. Arreglarlo o comprarlo'
  AND substr(body, 1, 98) = 'Rafael reparte comida por toda la ciudad, así que su celular es la cosa más importante que tiene.
' AND instr(body, '

Mi hermano Rafael quería comprar un celular nuevo la semana pasada.') AND instr(body, '

¿Por qué el celular de Rafael necesita funcionar todo el día?');
UPDATE texts SET body = 'Aquí va la historia de Thu, que quiere comprar una máquina de coser rápida.
' || replace(replace(body, '

Soy la tía de Thu, y quiero contar cómo me sentí esa tarde.', '

Ahora la misma historia, contada por la tía de Thu.
Soy la tía de Thu, y quiero contar cómo me sentí esa tarde.'), '

¿Por qué a Thu le duelen los dedos?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué a Thu le duelen los dedos?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '42. La máquina de coser'
  AND substr(body, 1, 73) = 'Thu trabaja en un pequeño puesto del mercado, donde arregla ropa a mano.
' AND instr(body, '

Soy la tía de Thu, y quiero contar cómo me sentí esa tarde.') AND instr(body, '

¿Por qué a Thu le duelen los dedos?');
UPDATE texts SET body = 'Esta es la historia de Noor, que no puede comer nueces, y una invitación a cenar.
' || replace(replace(body, '

Mi hijo Sam tiene un buen corazón, pero suele olvidar las cosas.', '

Ahora la misma historia, contada por la madre de Sam.
Mi hijo Sam tiene un buen corazón, pero suele olvidar las cosas.'), '

¿A qué es alérgica Noor?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿A qué es alérgica Noor?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '43. Sin nueces, por favor'
  AND substr(body, 1, 60) = 'Noor estudia en la universidad, y es alérgica a las nueces.
' AND instr(body, '

Mi hijo Sam tiene un buen corazón, pero suele olvidar las cosas.') AND instr(body, '

¿A qué es alérgica Noor?');
UPDATE texts SET body = 'Nuestra próxima historia es sobre Bilal, que de repente empieza a caminar al trabajo.
' || replace(replace(body, '

Cuando mi médico me dijo que caminara, no se lo conté a nadie en casa.', '

Ahora la misma historia, contada por Bilal, el papá.
Cuando mi médico me dijo que caminara, no se lo conté a nadie en casa.'), '

¿Cómo ha ido Bilal al trabajo durante años?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cómo ha ido Bilal al trabajo durante años?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '44. Por qué papá camina'
  AND substr(body, 1, 63) = 'Bilal es contador, y desde hace años va al trabajo en su auto.
' AND instr(body, '

Cuando mi médico me dijo que caminara, no se lo conté a nadie en casa.') AND instr(body, '

¿Cómo ha ido Bilal al trabajo durante años?');
UPDATE texts SET body = 'Esta historia es sobre Irina y Koji, que comparten un escritorio pero nunca se ven.
' || replace(replace(body, '

Soy Koji, y voy a contar esto desde mi punto de vista.', '

Ahora la misma historia, contada por Koji.
Soy Koji, y voy a contar esto desde mi punto de vista.'), '

¿Por qué escribe Irina la primera nota?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué escribe Irina la primera nota?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '45. El escritorio compartido'
  AND substr(body, 1, 84) = 'Irina y Koji usan el mismo escritorio en una oficina, aunque nunca se han conocido.
' AND instr(body, '

Soy Koji, y voy a contar esto desde mi punto de vista.') AND instr(body, '

¿Por qué escribe Irina la primera nota?');
UPDATE texts SET body = 'Aquí va la historia de Mateo, que encuentra un piano gratis para su hija.
' || replace(replace(body, '

Mi papá dice que el piano fue la cosa gratis más cara de su vida.', '

Ahora la misma historia, contada por la hija de Mateo.
Mi papá dice que el piano fue la cosa gratis más cara de su vida.'), '

¿Por qué recibe un piano la hija de Mateo?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué recibe un piano la hija de Mateo?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '46. Un piano gratis'
  AND substr(body, 1, 70) = 'Mateo es mecánico, y su hija quiere un piano desde hace mucho tiempo.
' AND instr(body, '

Mi papá dice que el piano fue la cosa gratis más cara de su vida.') AND instr(body, '

¿Por qué recibe un piano la hija de Mateo?');
UPDATE texts SET body = 'Esta es la historia de Aisha, que vuelve a la escuela a los cincuenta años.
' || replace(replace(body, '

Llevaba más de treinta años sin estudiar cuando entré a ese salón.', '

Ahora la misma historia, contada por Aisha.
Llevaba más de treinta años sin estudiar cuando entré a ese salón.'), '

¿Por qué Aisha nunca ha hecho el examen final?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué Aisha nunca ha hecho el examen final?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '47. Escuela de noche'
  AND substr(body, 1, 78) = 'Aisha tiene cincuenta años, tiene un nieto y ha decidido volver a la escuela.
' AND instr(body, '

Llevaba más de treinta años sin estudiar cuando entré a ese salón.') AND instr(body, '

¿Por qué Aisha nunca ha hecho el examen final?');
UPDATE texts SET body = 'Nuestra historia es sobre dos vecinos, Ana y Viktor, y un ciruelo.
' || replace(replace(body, '

Yo vivo al lado, y he observado a Ana y a Viktor durante muchos veranos.', '

Ahora la misma historia, contada por alguien que vive al lado.
Yo vivo al lado, y he observado a Ana y a Viktor durante muchos veranos.'), '

¿Dónde crece el ciruelo?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde crece el ciruelo?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '48. El árbol de fruta'
  AND substr(body, 1, 67) = 'Ana y Viktor son vecinos, y hay una pared baja entre sus jardines.
' AND instr(body, '

Yo vivo al lado, y he observado a Ana y a Viktor durante muchos veranos.') AND instr(body, '

¿Dónde crece el ciruelo?');
UPDATE texts SET body = 'Esta es la historia de Joy, una cajera muy cuidadosa que comete un error.
' || replace(replace(body, '

Viajo mucho por trabajo, y casi nunca reviso mi cambio.', '

Ahora la misma historia, contada por el cliente.
Viajo mucho por trabajo, y casi nunca reviso mi cambio.'), '

¿Dónde trabaja Joy?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Joy?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '49. Demasiado cambio'
  AND substr(body, 1, 81) = 'Joy es cajera en una pequeña tienda cerca del aeropuerto, y tiene mucho cuidado.
' AND instr(body, '

Viajo mucho por trabajo, y casi nunca reviso mi cambio.') AND instr(body, '

¿Dónde trabaja Joy?');
UPDATE texts SET body = 'Aquí va la historia de Minh, que quiere una semana sin pantallas.
' || replace(replace(body, '

Nuestra familia todavía habla de la semana en que papá puso su regla.', '

Ahora la misma historia, contada por la hija de Minh.
Nuestra familia todavía habla de la semana en que papá puso su regla.'), '

¿Por qué pone Minh la nueva regla?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué pone Minh la nueva regla?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '50. Una semana sin pantallas'
  AND substr(body, 1, 68) = 'Minh piensa que su familia pasa demasiado tiempo mirando pantallas.
' AND instr(body, '

Nuestra familia todavía habla de la semana en que papá puso su regla.') AND instr(body, '

¿Por qué pone Minh la nueva regla?');
UPDATE texts SET body = 'Esta historia es sobre Karim y su prima Samira, que viene a quedarse dos días.
' || replace(replace(body, '

Yo solo quería quedarme dos días, porque no quería ser un problema.', '

Ahora la misma historia, contada por Samira, la prima de Karim.
Yo solo quería quedarme dos días, porque no quería ser un problema.'), '

¿Por qué llama Samira a Karim?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué llama Samira a Karim?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '51. La prima que se quedó'
  AND substr(body, 1, 92) = 'Karim trabaja de noche como panadero en Francia, así que normalmente duerme durante el día.
' AND instr(body, '

Yo solo quería quedarme dos días, porque no quería ser un problema.') AND instr(body, '

¿Por qué llama Samira a Karim?');
UPDATE texts SET body = 'Esta es la historia de Mina y Jun, dos hermanos que comparten un cuarto.
' || replace(replace(body, '

Mi hermana piensa que es la gerente de todo, así que hizo una línea.', '

Ahora la misma historia, contada por Jun, el hermano de Mina.
Mi hermana piensa que es la gerente de todo, así que hizo una línea.'), '

¿Dónde viven Mina y Jun?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde viven Mina y Jun?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '52. Un cuarto para dos'
  AND substr(body, 1, 77) = 'Mina y su hermano Jun son dos niños de Corea del Sur, y comparten un cuarto.
' AND instr(body, '

Mi hermana piensa que es la gerente de todo, así que hizo una línea.') AND instr(body, '

¿Dónde viven Mina y Jun?');
UPDATE texts SET body = 'Aquí va la historia de la doctora Mensah, que quiere descansar en su día libre.
' || replace(replace(body, '

Yo no quería molestar a la doctora, porque todos saben que el lunes es su día libre especial.', '

Ahora la misma historia, contada por el padre del bebé.
Yo no quería molestar a la doctora, porque todos saben que el lunes es su día libre especial.'), '

¿Por qué la doctora Mensah se sienta bajo el árbol?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué la doctora Mensah se sienta bajo el árbol?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '53. El día libre de la doctora'
  AND substr(body, 1, 87) = 'La doctora Mensah es una médica dedicada en un pueblo de Ghana, y hoy es su día libre.
' AND instr(body, '

Yo no quería molestar a la doctora, porque todos saben que el lunes es su día libre especial.') AND instr(body, '

¿Por qué la doctora Mensah se sienta bajo el árbol?');
UPDATE texts SET body = 'Esta es la historia de Ruth, que está muy aburrida en una reunión larga.
' || replace(replace(body, '

Yo había trabajado con éxito en la empresa durante años, y nunca antes había enviado un mensaje equivocado.', '

Ahora la misma historia, contada por Ruth.
Yo había trabajado con éxito en la empresa durante años, y nunca antes había enviado un mensaje equivocado.'), '

¿Dónde trabaja Ruth?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Ruth?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '54. Enviado al jefe'
  AND substr(body, 1, 78) = 'Ruth es recepcionista en una empresa de Australia que vende sillas de jardín.
' AND instr(body, '

Yo había trabajado con éxito en la empresa durante años, y nunca antes había enviado un mensaje equivocado.') AND instr(body, '

¿Dónde trabaja Ruth?');
UPDATE texts SET body = 'Nuestra próxima historia es sobre el entrenador André y su equipo de fútbol de niños.
' || replace(replace(body, '

Soy Amina, y no había olvidado ni un solo gol de los que hizo el otro equipo.', '

Ahora la misma historia, contada por Amina, la mejor jugadora.
Soy Amina, y no había olvidado ni un solo gol de los que hizo el otro equipo.'), '

¿Qué hace André en Camerún?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Qué hace André en Camerún?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '55. La foto del equipo'
  AND substr(body, 1, 88) = 'André es el entrenador de un equipo de fútbol de niños en un pueblo pequeño de Camerún.
' AND instr(body, '

Soy Amina, y no había olvidado ni un solo gol de los que hizo el otro equipo.') AND instr(body, '

¿Qué hace André en Camerún?');
UPDATE texts SET body = 'Esta historia es sobre Dmitri, un maestro varado en un aeropuerto con niebla.
' || replace(replace(body, '

Yo tenía una reunión muy importante en la ciudad, y había planeado cada minuto.', '

Ahora la misma historia, contada por el hombre de negocios.
Yo tenía una reunión muy importante en la ciudad, y había planeado cada minuto.'), '

¿Por qué ningún vuelo puede salir del aeropuerto?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Por qué ningún vuelo puede salir del aeropuerto?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '56. Niebla en el aeropuerto'
  AND substr(body, 1, 88) = 'Dmitri es maestro en Georgia, y va a volar a una gran ciudad para visitar a su hermana.
' AND instr(body, '

Yo tenía una reunión muy importante en la ciudad, y había planeado cada minuto.') AND instr(body, '

¿Por qué ningún vuelo puede salir del aeropuerto?');
UPDATE texts SET body = 'Aquí va la historia de Carmen, que quiere hacer la sopa de su abuela.
' || replace(replace(body, '

Mi hija es muy buena con los motores, pero una sopa no es un motor.', '

Ahora la misma historia, contada por la madre de Carmen.
Mi hija es muy buena con los motores, pero una sopa no es un motor.'), '

¿Cuál es el trabajo de Carmen?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál es el trabajo de Carmen?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '57. El ingrediente que falta'
  AND substr(body, 1, 86) = 'Carmen arregla autobuses de la ciudad en España, y puede reparar casi cualquier cosa.
' AND instr(body, '

Mi hija es muy buena con los motores, pero una sopa no es un motor.') AND instr(body, '

¿Cuál es el trabajo de Carmen?');
UPDATE texts SET body = 'Esta es la historia de Tunde, que tiene que dar un discurso para un amigo.
' || replace(replace(body, '

Soy Emeka, y no me gustan los discursos, sobre todo cuando son sobre mí.', '

Ahora la misma historia, contada por Emeka, el amigo de Tunde.
Soy Emeka, y no me gustan los discursos, sobre todo cuando son sobre mí.'), '

¿Dónde trabaja Tunde?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Dónde trabaja Tunde?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '58. Tres minutos'
  AND substr(body, 1, 84) = 'Tunde trabaja en un gran almacén en Nigeria, donde carga cajas en autos y camiones.
' AND instr(body, '

Soy Emeka, y no me gustan los discursos, sobre todo cuando son sobre mí.') AND instr(body, '

¿Dónde trabaja Tunde?');
UPDATE texts SET body = 'Esta es la historia de Zofia, que tiene ochenta años, y su nuevo vecino Sami.
' || replace(replace(body, '

Yo no hablaba mucho inglés cuando llegué, y me daba demasiada vergüenza pedir cualquier cosa.', '

Ahora la misma historia, contada por Sami, el nuevo vecino.
Yo no hablaba mucho inglés cuando llegué, y me daba demasiada vergüenza pedir cualquier cosa.'), '

¿Cuántos años tiene Zofia?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuántos años tiene Zofia?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '59. Palabras sobre la cerca'
  AND substr(body, 1, 57) = 'Zofia tiene ochenta años, pero todavía está muy ocupada.
' AND instr(body, '

Yo no hablaba mucho inglés cuando llegué, y me daba demasiada vergüenza pedir cualquier cosa.') AND instr(body, '

¿Cuántos años tiene Zofia?');
UPDATE texts SET body = 'Esta historia es sobre Yara, una bibliotecaria cuya pequeña biblioteca puede cerrar.
' || replace(replace(body, '

Fui a la reunión con números sobre el costo y la demanda, porque la ciudad me había pedido ahorrar dinero.', '

Ahora la misma historia, contada por el hombre de la ciudad.
Fui a la reunión con números sobre el costo y la demanda, porque la ciudad me había pedido ahorrar dinero.'), '

¿Cuál es el trabajo de Yara?', '

Ahora unas preguntas sobre la historia. Puedes contestarlas o solo escuchar.
¿Cuál es el trabajo de Yara?')
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '60. La pequeña biblioteca'
  AND substr(body, 1, 95) = 'Yara es bibliotecaria en Jordania, y ha trabajado en la misma pequeña biblioteca durante años.
' AND instr(body, '

Fui a la reunión con números sobre el costo y la demanda, porque la ciudad me había pedido ahorrar dinero.') AND instr(body, '

¿Cuál es el trabajo de Yara?');
