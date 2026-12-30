-- Everyday Stories, fr: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'C''est l''histoire de Lena et d''un petit garçon avec un vieux vélo rouge.
' || replace(replace(body, '

J''ai le vieux vélo de mon grand-père.', '

Voici maintenant la même histoire, racontée par Leo.
J''ai le vieux vélo de mon grand-père.'), '

Est-ce que Lena a un restaurant ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Est-ce que Lena a un restaurant ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '1. Le vieux vélo rouge'
  AND substr(body, 1, 34) = 'Lena a un petit magasin de vélos.
' AND instr(body, '

J''ai le vieux vélo de mon grand-père.') AND instr(body, '

Est-ce que Lena a un restaurant ?');
UPDATE texts SET body = 'Voici l''histoire d''Omar, qui conduit un bus dans une grande ville.
' || replace(replace(body, '

Aujourd''hui, c''est mon premier jour à mon nouveau travail.', '

Voici maintenant la même histoire, racontée par l''homme au costume neuf.
Aujourd''hui, c''est mon premier jour à mon nouveau travail.'), '

Est-ce qu''Omar conduit une voiture ou un bus ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Est-ce qu''Omar conduit une voiture ou un bus ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '2. La boîte à déjeuner dans le bus'
  AND substr(body, 1, 43) = 'Omar conduit un bus dans une grande ville.
' AND instr(body, '

Aujourd''hui, c''est mon premier jour à mon nouveau travail.') AND instr(body, '

Est-ce qu''Omar conduit une voiture ou un bus ?');
UPDATE texts SET body = 'C''est l''histoire de Mei, une infirmière qui entend de la musique la nuit.
' || replace(replace(body, '

J''aime le piano, mais une partie de ma chanson est très difficile.', '

Voici maintenant la même histoire, racontée par Nora.
J''aime le piano, mais une partie de ma chanson est très difficile.'), '

Est-ce que Mei est professeur ou infirmière ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Est-ce que Mei est professeur ou infirmière ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '3. De la musique la nuit'
  AND substr(body, 1, 62) = 'Mei est infirmière, et elle commence le travail tôt le matin.
' AND instr(body, '

J''aime le piano, mais une partie de ma chanson est très difficile.') AND instr(body, '

Est-ce que Mei est professeur ou infirmière ?');
UPDATE texts SET body = 'Cette histoire parle de Diego et Luz, qui préparent une soupe pour maman.
' || replace(replace(body, '

Ma mère est malade, et mon père veut cuisiner pour elle.', '

Voici maintenant la même histoire, racontée par Luz.
Ma mère est malade, et mon père veut cuisiner pour elle.'), '

Est-ce que maman va bien ou est-ce qu''elle est malade aujourd''hui ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Est-ce que maman va bien ou est-ce qu''elle est malade aujourd''hui ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '4. Trop de sel'
  AND substr(body, 1, 30) = 'Maman est malade aujourd''hui.
' AND instr(body, '

Ma mère est malade, et mon père veut cuisiner pour elle.') AND instr(body, '

Est-ce que maman va bien ou est-ce qu''elle est malade aujourd''hui ?');
UPDATE texts SET body = 'Voici l''histoire de Grace, de son nouveau téléphone et de son petit-fils Daniel.
' || replace(replace(body, '

Je suis étudiant, et j''appelle ma mamie tous les dimanches à sept heures.', '

Voici maintenant la même histoire, racontée par Daniel.
Je suis étudiant, et j''appelle ma mamie tous les dimanches à sept heures.'), '

Où est-ce que Daniel étudie ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Daniel étudie ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '5. Le nouveau téléphone de mamie'
  AND substr(body, 1, 23) = 'Grace habite au Kenya.
' AND instr(body, '

Je suis étudiant, et j''appelle ma mamie tous les dimanches à sept heures.') AND instr(body, '

Où est-ce que Daniel étudie ?');
UPDATE texts SET body = 'Cette histoire parle d''un garçon nommé Yusuf et de son livre de la bibliothèque.
' || replace(replace(body, '

Mon fils Yusuf aime lire, mais il n''aime pas faire le ménage.', '

Voici maintenant la même histoire, racontée par la maman de Yusuf.
Mon fils Yusuf aime lire, mais il n''aime pas faire le ménage.'), '

Quel âge a Yusuf ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel âge a Yusuf ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '6. Le livre sous le lit'
  AND substr(body, 1, 55) = 'Yusuf a neuf ans, et il a un livre de la bibliothèque.
' AND instr(body, '

Mon fils Yusuf aime lire, mais il n''aime pas faire le ménage.') AND instr(body, '

Quel âge a Yusuf ?');
UPDATE texts SET body = 'C''est l''histoire d''Hana, qui vend des parapluies au marché.
' || replace(replace(body, '

Je vends des bijoux à côté d''Hana au marché.', '

Voici maintenant la même histoire, racontée par la femme à côté d''Hana.
Je vends des bijoux à côté d''Hana au marché.'), '

Qu''est-ce qu''Hana vend au marché ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce qu''Hana vend au marché ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '7. Des parapluies au soleil'
  AND substr(body, 1, 36) = 'Hana vend des parapluies au marché.
' AND instr(body, '

Je vends des bijoux à côté d''Hana au marché.') AND instr(body, '

Qu''est-ce qu''Hana vend au marché ?');
UPDATE texts SET body = 'Voici l''histoire de Peter, qui travaille la nuit dans un petit hôtel.
' || replace(replace(body, '

Je suis en vacances, et mon avion a beaucoup de retard.', '

Voici maintenant la même histoire, racontée par le client de l''hôtel.
Je suis en vacances, et mon avion a beaucoup de retard.'), '

Où est-ce que Peter travaille la nuit ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Peter travaille la nuit ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '8. La chambre douze'
  AND substr(body, 1, 57) = 'Peter travaille la nuit à la réception d''un petit hôtel.
' AND instr(body, '

Je suis en vacances, et mon avion a beaucoup de retard.') AND instr(body, '

Où est-ce que Peter travaille la nuit ?');
UPDATE texts SET body = 'Cette histoire parle d''Anika et de la plante verte à côté de son bureau.
' || replace(replace(body, '

Mon bureau est à côté du bureau d''Anika.', '

Voici maintenant la même histoire, racontée par un collègue d''Anika.
Mon bureau est à côté du bureau d''Anika.'), '

Où est-ce qu''Anika travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce qu''Anika travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '9. La plante verte'
  AND substr(body, 1, 67) = 'Anika travaille dans un bureau avec des chiffres toute la journée.
' AND instr(body, '

Mon bureau est à côté du bureau d''Anika.') AND instr(body, '

Où est-ce qu''Anika travaille ?');
UPDATE texts SET body = 'C''est l''histoire de Tariq, un homme grand et fort qui va chez le dentiste.
' || replace(replace(body, '

Aujourd''hui, je suis chez le dentiste avec mon père.', '

Voici maintenant la même histoire, racontée par la petite fille.
Aujourd''hui, je suis chez le dentiste avec mon père.'), '

Qu''est-ce que Tariq fait comme travail ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que Tariq fait comme travail ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '10. La plus courageuse'
  AND substr(body, 1, 59) = 'Tariq construit des maisons, et il est très grand et fort.
' AND instr(body, '

Aujourd''hui, je suis chez le dentiste avec mon père.') AND instr(body, '

Qu''est-ce que Tariq fait comme travail ?');
UPDATE texts SET body = 'Voici l''histoire d''Elena, une boulangère qui a un gros problème.
' || replace(replace(body, '

Mon bébé ne dort pas beaucoup la nuit.', '

Voici maintenant la même histoire, racontée par madame Pappas, la voisine.
Mon bébé ne dort pas beaucoup la nuit.'), '

Quel est le travail d''Elena ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel est le travail d''Elena ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '11. Du pain à six heures'
  AND substr(body, 1, 44) = 'Elena est boulangère dans une petite ville.
' AND instr(body, '

Mon bébé ne dort pas beaucoup la nuit.') AND instr(body, '

Quel est le travail d''Elena ?');
UPDATE texts SET body = 'C''est l''histoire de Nils, un vieux marin qui adore la pêche.
' || replace(replace(body, '

Mon grand-père aime acheter des appareils électroniques.', '

Voici maintenant la même histoire, racontée par Liv.
Mon grand-père aime acheter des appareils électroniques.'), '

Qu''est-ce que Nils adore ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que Nils adore ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '12. Le gros poisson'
  AND substr(body, 1, 63) = 'Nils est un vieux marin, et maintenant il a beaucoup de temps.
' AND instr(body, '

Mon grand-père aime acheter des appareils électroniques.') AND instr(body, '

Qu''est-ce que Nils adore ?');
UPDATE texts SET body = 'Cette histoire parle d''Amara et de son premier jour dans un nouveau restaurant.
' || replace(replace(body, '

Je déjeune ici toutes les semaines, et je commande toujours la même salade.', '

Voici maintenant la même histoire, racontée par l''homme à la table cinq.
Je déjeune ici toutes les semaines, et je commande toujours la même salade.'), '

Où est-ce qu''Amara travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce qu''Amara travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '13. La table cinq'
  AND substr(body, 1, 71) = 'Aujourd''hui, c''est le premier jour d''Amara dans un nouveau restaurant.
' AND instr(body, '

Je déjeune ici toutes les semaines, et je commande toujours la même salade.') AND instr(body, '

Où est-ce qu''Amara travaille ?');
UPDATE texts SET body = 'Voici l''histoire de Luca, qui apporte un colis dans les collines.
' || replace(replace(body, '

Je monte et je descends cette route à vélo tous les jours.', '

Voici maintenant la même histoire, racontée par la fille à vélo.
Je monte et je descends cette route à vélo tous les jours.'), '

Quel est le travail de Luca ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel est le travail de Luca ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '14. La carte en papier'
  AND substr(body, 1, 64) = 'Luca conduit un petit camion, et il apporte des colis aux gens.
' AND instr(body, '

Je monte et je descends cette route à vélo tous les jours.') AND instr(body, '

Quel est le travail de Luca ?');
UPDATE texts SET body = 'Cette histoire parle d''Ines, une étudiante, et de son sac très lourd.
' || replace(replace(body, '

J''aime vraiment beaucoup le sport.', '

Voici maintenant la même histoire, racontée par Marco.
J''aime vraiment beaucoup le sport.'), '

Où est-ce qu''Ines déménage ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce qu''Ines déménage ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '15. Le sac lourd'
  AND substr(body, 1, 65) = 'Ines est étudiante, et elle déménage dans un nouvel appartement.
' AND instr(body, '

J''aime vraiment beaucoup le sport.') AND instr(body, '

Où est-ce qu''Ines déménage ?');
UPDATE texts SET body = 'C''est l''histoire de Kofi et de sa place dans un train.
' || replace(replace(body, '

Je rentre chez moi pour voir ma famille.', '

Voici maintenant la même histoire, racontée par la femme du train.
Je rentre chez moi pour voir ma famille.'), '

Où est-ce que Kofi doit être aujourd''hui ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Kofi doit être aujourd''hui ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '16. Une place, deux billets'
  AND substr(body, 1, 66) = 'Kofi vend des téléphones, et aujourd''hui il a une grande réunion.
' AND instr(body, '

Je rentre chez moi pour voir ma famille.') AND instr(body, '

Où est-ce que Kofi doit être aujourd''hui ?');
UPDATE texts SET body = 'Voici l''histoire de Rosa et des devoirs de maths de sa fille.
' || replace(replace(body, '

Ma mère veut m''aider, mais elle s''énerve.', '

Voici maintenant la même histoire, racontée par Lupe.
Ma mère veut m''aider, mais elle s''énerve.'), '

Où est-ce que Rosa travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Rosa travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '17. Les maths à la table de la cuisine'
  AND substr(body, 1, 74) = 'Rosa travaille dans une usine qui fait des claviers pour les ordinateurs.
' AND instr(body, '

Ma mère veut m''aider, mais elle s''énerve.') AND instr(body, '

Où est-ce que Rosa travaille ?');
UPDATE texts SET body = 'Cette histoire parle d''Ivan, qui a beaucoup trop de tomates.
' || replace(replace(body, '

J''aime bien mon voisin Ivan, mais je ne peux plus manger de tomates.', '

Voici maintenant la même histoire, racontée par une voisine d''Ivan.
J''aime bien mon voisin Ivan, mais je ne peux plus manger de tomates.'), '

Qu''est-ce qu''Ivan a derrière sa maison ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce qu''Ivan a derrière sa maison ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '18. Tellement de tomates'
  AND substr(body, 1, 43) = 'Ivan a un petit jardin derrière sa maison.
' AND instr(body, '

J''aime bien mon voisin Ivan, mais je ne peux plus manger de tomates.') AND instr(body, '

Qu''est-ce qu''Ivan a derrière sa maison ?');
UPDATE texts SET body = 'Voici l''histoire de Farid, de Mona et de la fenêtre de leur bureau.
' || replace(replace(body, '

Je travaille près de Farid et Mona, et j''ai un problème.', '

Voici maintenant la même histoire, racontée par quelqu''un qui travaille avec eux.
Je travaille près de Farid et Mona, et j''ai un problème.'), '

Où est-ce que Farid et Mona travaillent ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Farid et Mona travaillent ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '19. Ouverte ou fermée'
  AND substr(body, 1, 47) = 'Farid et Mona travaillent dans le même bureau.
' AND instr(body, '

Je travaille près de Farid et Mona, et j''ai un problème.') AND instr(body, '

Où est-ce que Farid et Mona travaillent ?');
UPDATE texts SET body = 'C''est l''histoire d''Arthur, qui ne trouve pas ses lunettes.
' || replace(replace(body, '

Mon mari perd ses lunettes tous les jours.', '

Voici maintenant la même histoire, racontée par June, la femme d''Arthur.
Mon mari perd ses lunettes tous les jours.'), '

Quel âge a Arthur ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel âge a Arthur ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '20. Les lunettes d''Arthur'
  AND substr(body, 1, 55) = 'Arthur a soixante-quinze ans, et il ne travaille plus.
' AND instr(body, '

Mon mari perd ses lunettes tous les jours.') AND instr(body, '

Quel âge a Arthur ?');
UPDATE texts SET body = 'C''est l''histoire de Nadia, d''un gâteau d''anniversaire et d''une amie du bureau.
' || replace(replace(body, '

Mon amie Nadia se rappelle tous les anniversaires au bureau.', '

Voici maintenant la même histoire, racontée par Maya, l''amie de Nadia.
Mon amie Nadia se rappelle tous les anniversaires au bureau.'), '

Où est-ce que Nadia travaillait ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Nadia travaillait ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '21. Un jour trop tôt'
  AND substr(body, 1, 63) = 'Nadia travaillait pour un dentiste dans un cabinet très animé.
' AND instr(body, '

Mon amie Nadia se rappelle tous les anniversaires au bureau.') AND instr(body, '

Où est-ce que Nadia travaillait ?');
UPDATE texts SET body = 'C''est l''histoire de Samuel, un nouveau professeur, et de son premier matin à l''école.
' || replace(replace(body, '

Nous voulions faire une blague au nouveau professeur.', '

Voici maintenant la même histoire, racontée par Mary, une élève.
Nous voulions faire une blague au nouveau professeur.'), '

Qui était Samuel ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui était Samuel ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '22. Le nouveau professeur'
  AND substr(body, 1, 82) = 'Samuel était un nouveau professeur de sciences dans une petite école de la ville.
' AND instr(body, '

Nous voulions faire une blague au nouveau professeur.') AND instr(body, '

Qui était Samuel ?');
UPDATE texts SET body = 'Voici l''histoire de Marta, qui trouve une vieille lettre sous son lit.
' || replace(replace(body, '

Avant, ma sœur écrivait des histoires tous les soirs.', '

Voici maintenant la même histoire, racontée par quelqu''un de la famille de Marta.
Avant, ma sœur écrivait des histoires tous les soirs.'), '

Où est-ce que Marta travaillait ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Marta travaillait ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '23. Une lettre à moi-même'
  AND substr(body, 1, 52) = 'Marta travaillait au bureau d''une compagnie de bus.
' AND instr(body, '

Avant, ma sœur écrivait des histoires tous les soirs.') AND instr(body, '

Où est-ce que Marta travaillait ?');
UPDATE texts SET body = 'C''est l''histoire d''Ali, un chauffeur de taxi, qui doit aller à une fête.
' || replace(replace(body, '

Mon fils n''est jamais en retard, alors j''étais inquiète.', '

Voici maintenant la même histoire, racontée par la mère d''Ali.
Mon fils n''est jamais en retard, alors j''étais inquiète.'), '

Qui allait être à la fête ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui allait être à la fête ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '24. Le pneu crevé'
  AND substr(body, 1, 77) = 'Ali conduisait un taxi en ville, mais aujourd''hui c''était son jour de congé.
' AND instr(body, '

Mon fils n''est jamais en retard, alors j''étais inquiète.') AND instr(body, '

Qui allait être à la fête ?');
UPDATE texts SET body = 'Voici l''histoire de Priya, qui veut apprendre à nager.
' || replace(replace(body, '

J''ai douze ans, et j''apprends aux gens à nager avec ma tante.', '

Voici maintenant la même histoire, racontée par la petite monitrice de Priya.
J''ai douze ans, et j''apprends aux gens à nager avec ma tante.'), '

Où est-ce que Priya travaillait ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Priya travaillait ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '25. Dans l''eau'
  AND substr(body, 1, 74) = 'Priya dirigeait un petit magasin de vêtements dans une ville très animée.
' AND instr(body, '

J''ai douze ans, et j''apprends aux gens à nager avec ma tante.') AND instr(body, '

Où est-ce que Priya travaillait ?');
UPDATE texts SET body = 'C''est l''histoire de Jonas et de sa machine à laver en panne.
' || replace(replace(body, '

Mon frère a souvent de bonnes idées, mais pas le week-end dernier.', '

Voici maintenant la même histoire, racontée par la sœur de Jonas.
Mon frère a souvent de bonnes idées, mais pas le week-end dernier.'), '

Qu''est-ce qui s''est arrêté un samedi ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce qui s''est arrêté un samedi ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '26. La machine à laver'
  AND substr(body, 1, 85) = 'Un samedi, la machine à laver de Jonas s''est arrêtée avec tous ses vêtements dedans.
' AND instr(body, '

Mon frère a souvent de bonnes idées, mais pas le week-end dernier.') AND instr(body, '

Qu''est-ce qui s''est arrêté un samedi ?');
UPDATE texts SET body = 'Voici l''histoire de Chen, un gardien de nuit qui entend un bruit étrange.
' || replace(replace(body, '

Je me suis réveillé tôt et j''ai trouvé un lit vide dans mon jardin.', '

Voici maintenant la même histoire, racontée par le fermier d''à côté.
Je me suis réveillé tôt et j''ai trouvé un lit vide dans mon jardin.'), '

Où est-ce que Chen travaillait ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Chen travaillait ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '27. Le bruit dans la nuit'
  AND substr(body, 1, 65) = 'Chen était gardien de nuit dans un grand magasin d''alimentation.
' AND instr(body, '

Je me suis réveillé tôt et j''ai trouvé un lit vide dans mon jardin.') AND instr(body, '

Où est-ce que Chen travaillait ?');
UPDATE texts SET body = 'C''est l''histoire de Fatima, de ses enfants et d''une boîte devant la porte.
' || replace(replace(body, '

Notre voisine est rentrée tard, et nous lui avons apporté la boîte.', '

Voici maintenant la même histoire, racontée par un des garçons de Fatima.
Notre voisine est rentrée tard, et nous lui avons apporté la boîte.'), '

Avec qui est-ce que Fatima habitait ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Avec qui est-ce que Fatima habitait ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '28. La boîte qui parlait'
  AND substr(body, 1, 69) = 'Fatima habitait avec ses deux garçons et son bébé, une petite fille.
' AND instr(body, '

Notre voisine est rentrée tard, et nous lui avons apporté la boîte.') AND instr(body, '

Avec qui est-ce que Fatima habitait ?');
UPDATE texts SET body = 'Voici l''histoire de Walter, qui veut participer à la course de la ville.
' || replace(replace(body, '

Mon mari ne nous écoute jamais, ni moi ni le médecin.', '

Voici maintenant la même histoire, racontée par la femme de Walter.
Mon mari ne nous écoute jamais, ni moi ni le médecin.'), '

Qui était Walter ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui était Walter ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '29. La dernière place'
  AND substr(body, 1, 68) = 'Walter était facteur à la retraite, et il avait soixante-trois ans.
' AND instr(body, '

Mon mari ne nous écoute jamais, ni moi ni le médecin.') AND instr(body, '

Qui était Walter ?');
UPDATE texts SET body = 'C''est l''histoire de Sofia et de la vieille chaise verte de son père.
' || replace(replace(body, '

Je suis une femme qui achète et vend de vieilles choses.', '

Voici maintenant la même histoire, racontée par l''acheteuse de la chaise.
Je suis une femme qui achète et vend de vieilles choses.'), '

Qu''est-ce que Sofia faisait comme travail ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que Sofia faisait comme travail ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '30. La chaise verte'
  AND substr(body, 1, 64) = 'Sofia coupait les cheveux dans un petit salon d''une rue animée.
' AND instr(body, '

Je suis une femme qui achète et vend de vieilles choses.') AND instr(body, '

Qu''est-ce que Sofia faisait comme travail ?');
UPDATE texts SET body = 'Voici l''histoire de Kwame, un fermier qui attend la pluie.
' || replace(replace(body, '

Mon petit-fils aime beaucoup sa radio.', '

Voici maintenant la même histoire, racontée par la grand-mère de Kwame.
Mon petit-fils aime beaucoup sa radio.'), '

Qu''est-ce que la radio a dit lundi ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que la radio a dit lundi ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '31. Demain, il va pleuvoir'
  AND substr(body, 1, 57) = 'Kwame avait une petite ferme et un grand sac de graines.
' AND instr(body, '

Mon petit-fils aime beaucoup sa radio.') AND instr(body, '

Qu''est-ce que la radio a dit lundi ?');
UPDATE texts SET body = 'C''est l''histoire de Dina et d''un homme très fatigué qui entre dans son magasin.
' || replace(replace(body, '

Je ne vais pas oublier la semaine dernière.', '

Voici maintenant la même histoire, racontée par l''homme qui avait une toux.
Je ne vais pas oublier la semaine dernière.'), '

Qui travaillait dans le magasin de médicaments ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui travaillait dans le magasin de médicaments ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '32. Lisez l''étiquette'
  AND substr(body, 1, 68) = 'Dina travaillait dans un petit magasin qui vendait des médicaments.
' AND instr(body, '

Je ne vais pas oublier la semaine dernière.') AND instr(body, '

Qui travaillait dans le magasin de médicaments ?');
UPDATE texts SET body = 'Voici l''histoire de Leila, de son premier emploi et de sa première paie.
' || replace(replace(body, '

Ma fille a son premier emploi.', '

Voici maintenant la même histoire, racontée par le père de Leila.
Ma fille a son premier emploi.'), '

Qu''est-ce que Leila a commencé le mois dernier ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que Leila a commencé le mois dernier ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '33. La première paie'
  AND substr(body, 1, 74) = 'Leila a commencé son premier emploi dans un grand bureau le mois dernier.
' AND instr(body, '

Ma fille a son premier emploi.') AND instr(body, '

Qu''est-ce que Leila a commencé le mois dernier ?');
UPDATE texts SET body = 'C''est l''histoire du petit Pablo et de sa dent qui bouge.
' || replace(replace(body, '

Mon petit frère a perdu une dent aujourd''hui, ou il l''a presque perdue.', '

Voici maintenant la même histoire, racontée par la grande sœur de Pablo.
Mon petit frère a perdu une dent aujourd''hui, ou il l''a presque perdue.'), '

Quel âge avait Pablo ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel âge avait Pablo ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '34. La dent perdue'
  AND substr(body, 1, 56) = 'Pablo avait six ans, et il avait une dent qui bougeait.
' AND instr(body, '

Mon petit frère a perdu une dent aujourd''hui, ou il l''a presque perdue.') AND instr(body, '

Quel âge avait Pablo ?');
UPDATE texts SET body = 'Voici l''histoire de Hassan, qui aide une famille à changer de maison.
' || replace(replace(body, '

La semaine dernière, nous avons changé d''appartement, et je ne vais jamais l''oublier.', '

Voici maintenant la même histoire, racontée par la mère de la famille.
La semaine dernière, nous avons changé d''appartement, et je ne vais jamais l''oublier.'), '

Quel était le travail de Hassan ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel était le travail de Hassan ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '35. La boîte numéro neuf'
  AND substr(body, 1, 68) = 'Le travail de Hassan, c''était d''aider les gens à changer de maison.
' AND instr(body, '

La semaine dernière, nous avons changé d''appartement, et je ne vais jamais l''oublier.') AND instr(body, '

Quel était le travail de Hassan ?');
UPDATE texts SET body = 'C''est l''histoire d''Olga et d''un vieil homme qu''elle voit tous les matins.
' || replace(replace(body, '

J''habite dans cette rue depuis trente ans.', '

Voici maintenant la même histoire, racontée par le vieil homme au chien.
J''habite dans cette rue depuis trente ans.'), '

Qui prenait des photos de la rue ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui prenait des photos de la rue ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '36. La même rue'
  AND substr(body, 1, 64) = 'Olga voyageait beaucoup et prenait des photos pour son travail.
' AND instr(body, '

J''habite dans cette rue depuis trente ans.') AND instr(body, '

Qui prenait des photos de la rue ?');
UPDATE texts SET body = 'Voici l''histoire de Raj et du plat qu''il apporte au bureau.
' || replace(replace(body, '

Raj est le pire menteur de notre bureau.', '

Voici maintenant la même histoire, racontée par quelqu''un qui travaille avec Raj.
Raj est le pire menteur de notre bureau.'), '

Qu''est-ce que les gens ont apporté au bureau vendredi ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce que les gens ont apporté au bureau vendredi ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '37. Le déjeuner au bureau'
  AND substr(body, 1, 71) = 'Vendredi, tout le monde au bureau a apporté à manger pour le déjeuner.
' AND instr(body, '

Raj est le pire menteur de notre bureau.') AND instr(body, '

Qu''est-ce que les gens ont apporté au bureau vendredi ?');
UPDATE texts SET body = 'C''est l''histoire d''Emil, d''une vieille veste et d''un vieux billet de train.
' || replace(replace(body, '

Quand j''étais jeune, je voulais être acteur.', '

Voici maintenant la même histoire, racontée par le grand-père d''Emil.
Quand j''étais jeune, je voulais être acteur.'), '

Qu''est-ce qu''Emil a trouvé dans la boîte ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce qu''Emil a trouvé dans la boîte ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '38. La veste de grand-père'
  AND substr(body, 1, 72) = 'Emil a trouvé la vieille veste marron de son grand-père dans une boîte.
' AND instr(body, '

Quand j''étais jeune, je voulais être acteur.') AND instr(body, '

Qu''est-ce qu''Emil a trouvé dans la boîte ?');
UPDATE texts SET body = 'Voici l''histoire de Lucia, du vieux M. Silva et d''un perroquet vert.
' || replace(replace(body, '

J''ai Coco depuis quinze ans.', '

Voici maintenant la même histoire, racontée par M. Silva.
J''ai Coco depuis quinze ans.'), '

Qui avait un perroquet ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qui avait un perroquet ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '39. Ce que l''oiseau a dit'
  AND substr(body, 1, 62) = 'Lucia avait un nouveau travail : s''occuper du vieux M. Silva.
' AND instr(body, '

J''ai Coco depuis quinze ans.') AND instr(body, '

Qui avait un perroquet ?');
UPDATE texts SET body = 'C''est l''histoire d''Astrid, une vétérinaire, un matin d''hiver sous la neige.
' || replace(replace(body, '

Je vais vous parler de la matinée la plus longue de mon année.', '

Voici maintenant la même histoire, racontée par le fermier.
Je vais vous parler de la matinée la plus longue de mon année.'), '

Quel était le travail d''Astrid ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel était le travail d''Astrid ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '40. De la neige sur la route'
  AND substr(body, 1, 48) = 'Astrid était vétérinaire dans une petite ville.
' AND instr(body, '

Je vais vous parler de la matinée la plus longue de mon année.') AND instr(body, '

Quel était le travail d''Astrid ?');
UPDATE texts SET body = 'C''est l''histoire de Rafael, un livreur dont le téléphone s''éteint tout le temps.
' || replace(replace(body, '

La semaine dernière, mon frère Rafael voulait acheter un nouveau téléphone.', '

Voici maintenant la même histoire, racontée par la sœur de Rafael.
La semaine dernière, mon frère Rafael voulait acheter un nouveau téléphone.'), '

Pourquoi est-ce que le téléphone de Rafael doit marcher toute la journée ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que le téléphone de Rafael doit marcher toute la journée ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '41. Le réparer ou en acheter un nouveau'
  AND substr(body, 1, 104) = 'Rafael livre des repas dans toute la ville, donc son téléphone est la chose la plus importante qu''il a.
' AND instr(body, '

La semaine dernière, mon frère Rafael voulait acheter un nouveau téléphone.') AND instr(body, '

Pourquoi est-ce que le téléphone de Rafael doit marcher toute la journée ?');
UPDATE texts SET body = 'Voici l''histoire de Thu, qui veut acheter une machine à coudre rapide.
' || replace(replace(body, '

Je suis la tante de Thu, et je veux vous dire ce que j''ai ressenti ce soir-là.', '

Voici maintenant la même histoire, racontée par la tante de Thu.
Je suis la tante de Thu, et je veux vous dire ce que j''ai ressenti ce soir-là.'), '

Pourquoi est-ce que Thu a mal aux doigts ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que Thu a mal aux doigts ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '42. La machine à coudre'
  AND substr(body, 1, 84) = 'Thu travaille sur un petit stand au marché, où elle répare des vêtements à la main.
' AND instr(body, '

Je suis la tante de Thu, et je veux vous dire ce que j''ai ressenti ce soir-là.') AND instr(body, '

Pourquoi est-ce que Thu a mal aux doigts ?');
UPDATE texts SET body = 'C''est l''histoire de Noor, allergique aux noix, et d''une invitation à dîner.
' || replace(replace(body, '

Mon fils Sam a bon cœur, mais il a tendance à oublier des choses.', '

Voici maintenant la même histoire, racontée par la mère de Sam.
Mon fils Sam a bon cœur, mais il a tendance à oublier des choses.'), '

À quoi est-ce que Noor est allergique ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
À quoi est-ce que Noor est allergique ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '43. Pas de noix, s''il vous plaît'
  AND substr(body, 1, 70) = 'Noor fait des études à l''université, et elle est allergique aux noix.
' AND instr(body, '

Mon fils Sam a bon cœur, mais il a tendance à oublier des choses.') AND instr(body, '

À quoi est-ce que Noor est allergique ?');
UPDATE texts SET body = 'Notre histoire parle de Bilal, qui se met soudain à aller au travail à pied.
' || replace(replace(body, '

Quand mon docteur m''a dit de marcher, je ne l''ai dit à personne à la maison.', '

Voici maintenant la même histoire, racontée par Bilal, le père.
Quand mon docteur m''a dit de marcher, je ne l''ai dit à personne à la maison.'), '

Comment est-ce que Bilal va au travail depuis des années ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Comment est-ce que Bilal va au travail depuis des années ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '44. Pourquoi papa marche'
  AND substr(body, 1, 72) = 'Bilal est comptable, et depuis des années, il va au travail en voiture.
' AND instr(body, '

Quand mon docteur m''a dit de marcher, je ne l''ai dit à personne à la maison.') AND instr(body, '

Comment est-ce que Bilal va au travail depuis des années ?');
UPDATE texts SET body = 'Cette histoire parle d''Irina et Koji, qui partagent un bureau sans jamais se voir.
' || replace(replace(body, '

Je m''appelle Koji, et je vais vous raconter l''histoire de mon point de vue.', '

Voici maintenant la même histoire, racontée par Koji.
Je m''appelle Koji, et je vais vous raconter l''histoire de mon point de vue.'), '

Pourquoi est-ce qu''Irina écrit le premier mot ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce qu''Irina écrit le premier mot ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '45. Le bureau partagé'
  AND substr(body, 1, 94) = 'Irina et Koji utilisent le même bureau dans une entreprise, même s''ils ne se sont jamais vus.
' AND instr(body, '

Je m''appelle Koji, et je vais vous raconter l''histoire de mon point de vue.') AND instr(body, '

Pourquoi est-ce qu''Irina écrit le premier mot ?');
UPDATE texts SET body = 'Voici l''histoire de Mateo, qui trouve un piano gratuit pour sa fille.
' || replace(replace(body, '

Mon père dit que le piano a été la chose gratuite la plus chère de sa vie.', '

Voici maintenant la même histoire, racontée par la fille de Mateo.
Mon père dit que le piano a été la chose gratuite la plus chère de sa vie.'), '

Pourquoi est-ce que la fille de Mateo a un piano ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que la fille de Mateo a un piano ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '46. Un piano gratuit'
  AND substr(body, 1, 66) = 'Mateo est mécanicien, et sa fille veut un piano depuis longtemps.
' AND instr(body, '

Mon père dit que le piano a été la chose gratuite la plus chère de sa vie.') AND instr(body, '

Pourquoi est-ce que la fille de Mateo a un piano ?');
UPDATE texts SET body = 'C''est l''histoire d''Aisha, qui retourne à l''école à cinquante ans.
' || replace(replace(body, '

Je n''avais pas étudié depuis plus de trente ans quand je suis entrée dans cette salle de classe.', '

Voici maintenant la même histoire, racontée par Aisha.
Je n''avais pas étudié depuis plus de trente ans quand je suis entrée dans cette salle de classe.'), '

Pourquoi est-ce qu''Aisha n''a jamais passé l''examen final ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce qu''Aisha n''a jamais passé l''examen final ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '47. L''école du soir'
  AND substr(body, 1, 86) = 'Aisha a cinquante ans, elle a un petit-fils, et elle a décidé de retourner à l''école.
' AND instr(body, '

Je n''avais pas étudié depuis plus de trente ans quand je suis entrée dans cette salle de classe.') AND instr(body, '

Pourquoi est-ce qu''Aisha n''a jamais passé l''examen final ?');
UPDATE texts SET body = 'Notre histoire parle de deux voisins, Ana et Viktor, et d''un prunier.
' || replace(replace(body, '

J''habite à côté, et j''observe Ana et Viktor depuis de nombreux étés.', '

Voici maintenant la même histoire, racontée par quelqu''un qui habite à côté.
J''habite à côté, et j''observe Ana et Viktor depuis de nombreux étés.'), '

Où est-ce que le prunier pousse ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que le prunier pousse ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '48. L''arbre fruitier'
  AND substr(body, 1, 72) = 'Ana et Viktor sont voisins, et il y a un petit mur entre leurs jardins.
' AND instr(body, '

J''habite à côté, et j''observe Ana et Viktor depuis de nombreux étés.') AND instr(body, '

Où est-ce que le prunier pousse ?');
UPDATE texts SET body = 'C''est l''histoire de Joy, une caissière très attentive qui fait une erreur.
' || replace(replace(body, '

Je voyage beaucoup pour le travail, et je regarde rarement ma monnaie.', '

Voici maintenant la même histoire, racontée par le client.
Je voyage beaucoup pour le travail, et je regarde rarement ma monnaie.'), '

Où est-ce que Joy travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Joy travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '49. Trop de monnaie'
  AND substr(body, 1, 89) = 'Joy est caissière dans un petit magasin près de l''aéroport, et elle fait très attention.
' AND instr(body, '

Je voyage beaucoup pour le travail, et je regarde rarement ma monnaie.') AND instr(body, '

Où est-ce que Joy travaille ?');
UPDATE texts SET body = 'Voici l''histoire de Minh, qui veut une semaine sans écrans.
' || replace(replace(body, '

Dans notre famille, nous parlons encore de la semaine où papa a inventé sa règle.', '

Voici maintenant la même histoire, racontée par la fille de Minh.
Dans notre famille, nous parlons encore de la semaine où papa a inventé sa règle.'), '

Pourquoi est-ce que Minh invente la nouvelle règle ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que Minh invente la nouvelle règle ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '50. Une semaine sans écrans'
  AND substr(body, 1, 69) = 'Minh pense que sa famille passe trop de temps à regarder des écrans.
' AND instr(body, '

Dans notre famille, nous parlons encore de la semaine où papa a inventé sa règle.') AND instr(body, '

Pourquoi est-ce que Minh invente la nouvelle règle ?');
UPDATE texts SET body = 'Cette histoire parle de Karim, dont la cousine Samira vient passer deux jours.
' || replace(replace(body, '

Je voulais rester seulement deux jours, parce que je ne voulais pas être un problème.', '

Voici maintenant la même histoire, racontée par Samira, la cousine de Karim.
Je voulais rester seulement deux jours, parce que je ne voulais pas être un problème.'), '

Pourquoi est-ce que Samira appelle Karim ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que Samira appelle Karim ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '51. La cousine qui est restée'
  AND substr(body, 1, 95) = 'Karim travaille la nuit comme boulanger en France, donc il dort d''habitude pendant la journée.
' AND instr(body, '

Je voulais rester seulement deux jours, parce que je ne voulais pas être un problème.') AND instr(body, '

Pourquoi est-ce que Samira appelle Karim ?');
UPDATE texts SET body = 'C''est l''histoire de Mina et Jun, une sœur et un frère dans la même chambre.
' || replace(replace(body, '

Ma sœur pense qu''elle est la cheffe de tout, alors elle a fait une ligne.', '

Voici maintenant la même histoire, racontée par Jun, le frère de Mina.
Ma sœur pense qu''elle est la cheffe de tout, alors elle a fait une ligne.'), '

Où est-ce que Mina et Jun habitent ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Mina et Jun habitent ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '52. Une chambre pour deux'
  AND substr(body, 1, 87) = 'Mina et son frère Jun sont deux enfants en Corée du Sud, et ils partagent une chambre.
' AND instr(body, '

Ma sœur pense qu''elle est la cheffe de tout, alors elle a fait une ligne.') AND instr(body, '

Où est-ce que Mina et Jun habitent ?');
UPDATE texts SET body = 'Voici l''histoire de la docteure Mensah, qui veut être tranquille pendant son jour de repos.
' || replace(replace(body, '

Je ne voulais pas déranger la docteure, parce que tout le monde sait que le lundi est son jour de repos à elle.', '

Voici maintenant la même histoire, racontée par le père du bébé.
Je ne voulais pas déranger la docteure, parce que tout le monde sait que le lundi est son jour de repos à elle.'), '

Pourquoi est-ce que la docteure Mensah est assise sous l''arbre ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce que la docteure Mensah est assise sous l''arbre ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '53. Le jour de repos de la docteure'
  AND substr(body, 1, 124) = 'La docteure Mensah travaille avec beaucoup de dévouement dans un village au Ghana, et aujourd''hui, c''est son jour de repos.
' AND instr(body, '

Je ne voulais pas déranger la docteure, parce que tout le monde sait que le lundi est son jour de repos à elle.') AND instr(body, '

Pourquoi est-ce que la docteure Mensah est assise sous l''arbre ?');
UPDATE texts SET body = 'C''est l''histoire de Ruth, qui s''ennuie beaucoup pendant une longue réunion.
' || replace(replace(body, '

Je travaillais avec succès dans l''entreprise depuis des années, et je n''avais jamais envoyé un message à la mauvaise personne.', '

Voici maintenant la même histoire, racontée par Ruth.
Je travaillais avec succès dans l''entreprise depuis des années, et je n''avais jamais envoyé un message à la mauvaise personne.'), '

Où est-ce que Ruth travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Ruth travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '54. Envoyé au chef'
  AND substr(body, 1, 89) = 'Ruth est réceptionniste dans une entreprise en Australie qui vend des chaises de jardin.
' AND instr(body, '

Je travaillais avec succès dans l''entreprise depuis des années, et je n''avais jamais envoyé un message à la mauvaise personne.') AND instr(body, '

Où est-ce que Ruth travaille ?');
UPDATE texts SET body = 'Notre histoire parle du coach André et de son équipe de foot d''enfants.
' || replace(replace(body, '

Je m''appelle Amina, et je n''avais pas oublié un seul but marqué par l''autre équipe.', '

Voici maintenant la même histoire, racontée par Amina, la meilleure joueuse.
Je m''appelle Amina, et je n''avais pas oublié un seul but marqué par l''autre équipe.'), '

Qu''est-ce qu''André fait au Cameroun ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Qu''est-ce qu''André fait au Cameroun ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '55. La photo de l''équipe'
  AND substr(body, 1, 79) = 'André entraîne une équipe de foot d''enfants dans une petite ville au Cameroun.
' AND instr(body, '

Je m''appelle Amina, et je n''avais pas oublié un seul but marqué par l''autre équipe.') AND instr(body, '

Qu''est-ce qu''André fait au Cameroun ?');
UPDATE texts SET body = 'Cette histoire parle de Dmitri, un professeur bloqué dans un aéroport à cause du brouillard.
' || replace(replace(body, '

J''avais une réunion très importante en ville, et j''avais prévu chaque minute.', '

Voici maintenant la même histoire, racontée par l''homme d''affaires.
J''avais une réunion très importante en ville, et j''avais prévu chaque minute.'), '

Pourquoi est-ce qu''aucun avion ne peut quitter l''aéroport ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Pourquoi est-ce qu''aucun avion ne peut quitter l''aéroport ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '56. Du brouillard à l''aéroport'
  AND substr(body, 1, 101) = 'Dmitri est professeur en Géorgie, et il prend l''avion pour aller voir sa sœur dans une grande ville.
' AND instr(body, '

J''avais une réunion très importante en ville, et j''avais prévu chaque minute.') AND instr(body, '

Pourquoi est-ce qu''aucun avion ne peut quitter l''aéroport ?');
UPDATE texts SET body = 'Voici l''histoire de Carmen, qui veut faire la soupe de sa grand-mère.
' || replace(replace(body, '

Ma fille est très douée avec les moteurs, mais une soupe n''est pas un moteur.', '

Voici maintenant la même histoire, racontée par la mère de Carmen.
Ma fille est très douée avec les moteurs, mais une soupe n''est pas un moteur.'), '

Quel est le travail de Carmen ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel est le travail de Carmen ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '57. L''ingrédient qui manque'
  AND substr(body, 1, 81) = 'Carmen répare les bus de la ville en Espagne, et elle sait réparer presque tout.
' AND instr(body, '

Ma fille est très douée avec les moteurs, mais une soupe n''est pas un moteur.') AND instr(body, '

Quel est le travail de Carmen ?');
UPDATE texts SET body = 'C''est l''histoire de Tunde, qui doit faire un discours pour un ami.
' || replace(replace(body, '

Je m''appelle Emeka, et je n''aime pas les discours, surtout quand ils parlent de moi.', '

Voici maintenant la même histoire, racontée par Emeka, l''ami de Tunde.
Je m''appelle Emeka, et je n''aime pas les discours, surtout quand ils parlent de moi.'), '

Où est-ce que Tunde travaille ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Où est-ce que Tunde travaille ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '58. Trois minutes'
  AND substr(body, 1, 113) = 'Tunde travaille dans un grand entrepôt au Nigeria, où il porte des boîtes et charge des voitures et des camions.
' AND instr(body, '

Je m''appelle Emeka, et je n''aime pas les discours, surtout quand ils parlent de moi.') AND instr(body, '

Où est-ce que Tunde travaille ?');
UPDATE texts SET body = 'C''est l''histoire de Zofia, quatre-vingts ans, et de son nouveau voisin Sami.
' || replace(replace(body, '

Je ne parlais pas beaucoup anglais quand je suis arrivé, et j''étais trop timide pour demander quelque chose.', '

Voici maintenant la même histoire, racontée par Sami, le nouveau voisin.
Je ne parlais pas beaucoup anglais quand je suis arrivé, et j''étais trop timide pour demander quelque chose.'), '

Quel âge a Zofia ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel âge a Zofia ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '59. Des mots par-dessus la clôture'
  AND substr(body, 1, 64) = 'Zofia a quatre-vingts ans, mais elle est toujours très occupée.
' AND instr(body, '

Je ne parlais pas beaucoup anglais quand je suis arrivé, et j''étais trop timide pour demander quelque chose.') AND instr(body, '

Quel âge a Zofia ?');
UPDATE texts SET body = 'Cette histoire parle de Yara, une bibliothécaire dont la petite bibliothèque risque de fermer.
' || replace(replace(body, '

Je suis venu à la réunion avec des chiffres sur les coûts et la demande, car la ville m''avait demandé d''économiser de l''argent.', '

Voici maintenant la même histoire, racontée par l''homme de la ville.
Je suis venu à la réunion avec des chiffres sur les coûts et la demande, car la ville m''avait demandé d''économiser de l''argent.'), '

Quel est le travail de Yara ?', '

Et maintenant, quelques questions sur l''histoire. Vous pouvez répondre, ou simplement écouter.
Quel est le travail de Yara ?')
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '60. La petite bibliothèque'
  AND substr(body, 1, 107) = 'Yara est bibliothécaire en Jordanie, et elle travaille dans la même petite bibliothèque depuis des années.
' AND instr(body, '

Je suis venu à la réunion avec des chiffres sur les coûts et la demande, car la ville m''avait demandé d''économiser de l''argent.') AND instr(body, '

Quel est le travail de Yara ?');
