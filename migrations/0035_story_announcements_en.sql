-- Everyday Stories, en: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'This is a story about Lena and a little boy with an old red bicycle.
' || replace(replace(body, '

I have my grandfather''s old bicycle.', '

Now the same story, told by Leo.
I have my grandfather''s old bicycle.'), '

Does Lena have a restaurant?', '

Now some questions about the story. You can answer them, or just listen.
Does Lena have a restaurant?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '1. The Old Red Bicycle'
  AND substr(body, 1, 32) = 'Lena has a small bicycle store.
' AND instr(body, '

I have my grandfather''s old bicycle.') AND instr(body, '

Does Lena have a restaurant?');
UPDATE texts SET body = 'Here is a story about Omar, a bus driver in a big city.
' || replace(replace(body, '

Today is my first day at my new job.', '

Now the same story, told by the man in the new suit.
Today is my first day at my new job.'), '

Does Omar drive a car or a bus?', '

Now some questions about the story. You can answer them, or just listen.
Does Omar drive a car or a bus?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '2. The Lunch Box on the Bus'
  AND substr(body, 1, 33) = 'Omar drives a bus in a big city.
' AND instr(body, '

Today is my first day at my new job.') AND instr(body, '

Does Omar drive a car or a bus?');
UPDATE texts SET body = 'This is a story about Mei, a nurse who hears music at night.
' || replace(replace(body, '

I like the piano, but one part of my song is very hard.', '

Now the same story, told by Nora.
I like the piano, but one part of my song is very hard.'), '

Is Mei a teacher or a nurse?', '

Now some questions about the story. You can answer them, or just listen.
Is Mei a teacher or a nurse?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '3. Music at Night'
  AND substr(body, 1, 58) = 'Mei is a nurse, and she starts work early in the morning.
' AND instr(body, '

I like the piano, but one part of my song is very hard.') AND instr(body, '

Is Mei a teacher or a nurse?');
UPDATE texts SET body = 'This story is about Diego and Luz, who cook soup for Mom.
' || replace(replace(body, '

My mom is sick, and my dad wants to cook for her.', '

Now the same story, told by Luz.
My mom is sick, and my dad wants to cook for her.'), '

Is Mom well or sick today?', '

Now some questions about the story. You can answer them, or just listen.
Is Mom well or sick today?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '4. Too Much Salt'
  AND substr(body, 1, 19) = 'Mom is sick today.
' AND instr(body, '

My mom is sick, and my dad wants to cook for her.') AND instr(body, '

Is Mom well or sick today?');
UPDATE texts SET body = 'Here is a story about Grace, her new phone, and her grandson Daniel.
' || replace(replace(body, '

I am a student, and I call my grandma every Sunday at seven.', '

Now the same story, told by Daniel.
I am a student, and I call my grandma every Sunday at seven.'), '

Where does Daniel study?', '

Now some questions about the story. You can answer them, or just listen.
Where does Daniel study?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '5. Grandma''s New Phone'
  AND substr(body, 1, 22) = 'Grace lives in Kenya.
' AND instr(body, '

I am a student, and I call my grandma every Sunday at seven.') AND instr(body, '

Where does Daniel study?');
UPDATE texts SET body = 'This story is about a boy named Yusuf and his library book.
' || replace(replace(body, '

My son Yusuf likes reading, but he does not like cleaning.', '

Now the same story, told by Yusuf''s mom.
My son Yusuf likes reading, but he does not like cleaning.'), '

How old is Yusuf?', '

Now some questions about the story. You can answer them, or just listen.
How old is Yusuf?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '6. The Book Under the Bed'
  AND substr(body, 1, 52) = 'Yusuf is nine years old, and he has a library book.
' AND instr(body, '

My son Yusuf likes reading, but he does not like cleaning.') AND instr(body, '

How old is Yusuf?');
UPDATE texts SET body = 'This is a story about Hana, who sells umbrellas at a market.
' || replace(replace(body, '

I sell jewelry next to Hana at the market.', '

Now the same story, told by the woman next to Hana.
I sell jewelry next to Hana at the market.'), '

What does Hana sell at the market?', '

Now some questions about the story. You can answer them, or just listen.
What does Hana sell at the market?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '7. Umbrellas in the Sun'
  AND substr(body, 1, 34) = 'Hana sells umbrellas at a market.
' AND instr(body, '

I sell jewelry next to Hana at the market.') AND instr(body, '

What does Hana sell at the market?');
UPDATE texts SET body = 'Here is a story about Peter, who works at a small hotel at night.
' || replace(replace(body, '

I am on vacation, and my airplane is very late.', '

Now the same story, told by the hotel guest.
I am on vacation, and my airplane is very late.'), '

Where does Peter work at night?', '

Now some questions about the story. You can answer them, or just listen.
Where does Peter work at night?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '8. Room Twelve'
  AND substr(body, 1, 51) = 'Peter works at the desk of a small hotel at night.
' AND instr(body, '

I am on vacation, and my airplane is very late.') AND instr(body, '

Where does Peter work at night?');
UPDATE texts SET body = 'This story is about Anika and the green plant next to her desk.
' || replace(replace(body, '

My desk is next to Anika''s desk.', '

Now the same story, told by a man at Anika''s office.
My desk is next to Anika''s desk.'), '

Where does Anika work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Anika work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '9. The Green Plant'
  AND substr(body, 1, 47) = 'Anika works in an office with numbers all day.
' AND instr(body, '

My desk is next to Anika''s desk.') AND instr(body, '

Where does Anika work?');
UPDATE texts SET body = 'This is a story about Tariq, a strong man who goes to the dentist.
' || replace(replace(body, '

Today I am at the dentist with my dad.', '

Now the same story, told by the little girl.
Today I am at the dentist with my dad.'), '

What does Tariq do for work?', '

Now some questions about the story. You can answer them, or just listen.
What does Tariq do for work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '10. The Brave One'
  AND substr(body, 1, 52) = 'Tariq builds houses, and he is very big and strong.
' AND instr(body, '

Today I am at the dentist with my dad.') AND instr(body, '

What does Tariq do for work?');
UPDATE texts SET body = 'Here is a story about Elena, a baker with a big problem.
' || replace(replace(body, '

My baby does not sleep much at night.', '

Now the same story, told by Mrs. Pappas, the neighbor.
My baby does not sleep much at night.'), '

What is Elena''s job?', '

Now some questions about the story. You can answer them, or just listen.
What is Elena''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '11. Bread at Six'
  AND substr(body, 1, 34) = 'Elena is a baker in a small city.
' AND instr(body, '

My baby does not sleep much at night.') AND instr(body, '

What is Elena''s job?');
UPDATE texts SET body = 'This is a story about Nils, an old sailor who loves fishing.
' || replace(replace(body, '

My grandfather likes buying electronics.', '

Now the same story, told by Liv.
My grandfather likes buying electronics.'), '

What does Nils love?', '

Now some questions about the story. You can answer them, or just listen.
What does Nils love?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '12. The Big Fish'
  AND substr(body, 1, 53) = 'Nils is an old sailor, and now he has a lot of time.
' AND instr(body, '

My grandfather likes buying electronics.') AND instr(body, '

What does Nils love?');
UPDATE texts SET body = 'This story is about Amara and her first day at a new restaurant.
' || replace(replace(body, '

I eat lunch here every week, and I always order the same salad.', '

Now the same story, told by the man at table five.
I eat lunch here every week, and I always order the same salad.'), '

Where does Amara work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Amara work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '13. Table Five'
  AND substr(body, 1, 48) = 'Today is Amara''s first day at a new restaurant.
' AND instr(body, '

I eat lunch here every week, and I always order the same salad.') AND instr(body, '

Where does Amara work?');
UPDATE texts SET body = 'Here is a story about Luca, who takes a package into the hills.
' || replace(replace(body, '

I ride my bicycle up and down this road every day.', '

Now the same story, told by the girl on the bicycle.
I ride my bicycle up and down this road every day.'), '

What is Luca''s job?', '

Now some questions about the story. You can answer them, or just listen.
What is Luca''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '14. The Paper Map'
  AND substr(body, 1, 60) = 'Luca drives a small truck, and he takes packages to people.
' AND instr(body, '

I ride my bicycle up and down this road every day.') AND instr(body, '

What is Luca''s job?');
UPDATE texts SET body = 'This story is about Ines, a student, and her very heavy bag.
' || replace(replace(body, '

I really enjoy exercise.', '

Now the same story, told by Marco.
I really enjoy exercise.'), '

Where is Ines moving?', '

Now some questions about the story. You can answer them, or just listen.
Where is Ines moving?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '15. The Heavy Bag'
  AND substr(body, 1, 59) = 'Ines is a student, and she is moving into a new apartment.
' AND instr(body, '

I really enjoy exercise.') AND instr(body, '

Where is Ines moving?');
UPDATE texts SET body = 'This is a story about Kofi and his seat on a train.
' || replace(replace(body, '

I am going home to see my family.', '

Now the same story, told by the woman in the seat.
I am going home to see my family.'), '

Where does Kofi have to be today?', '

Now some questions about the story. You can answer them, or just listen.
Where does Kofi have to be today?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '16. One Seat, Two Tickets'
  AND substr(body, 1, 51) = 'Kofi sells phones, and today he has a big meeting.
' AND instr(body, '

I am going home to see my family.') AND instr(body, '

Where does Kofi have to be today?');
UPDATE texts SET body = 'Here is a story about Rosa and her daughter''s math homework.
' || replace(replace(body, '

My mom wants to help me, but she gets frustrated.', '

Now the same story, told by Lupe.
My mom wants to help me, but she gets frustrated.'), '

Where does Rosa work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Rosa work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '17. Math at the Kitchen Table'
  AND substr(body, 1, 60) = 'Rosa works in a factory that makes keyboards for computers.
' AND instr(body, '

My mom wants to help me, but she gets frustrated.') AND instr(body, '

Where does Rosa work?');
UPDATE texts SET body = 'This story is about Ivan, who has too many tomatoes.
' || replace(replace(body, '

I like my neighbor Ivan, but I cannot eat more tomatoes.', '

Now the same story, told by one of Ivan''s neighbors.
I like my neighbor Ivan, but I cannot eat more tomatoes.'), '

What does Ivan have behind his house?', '

Now some questions about the story. You can answer them, or just listen.
What does Ivan have behind his house?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '18. So Many Tomatoes'
  AND substr(body, 1, 42) = 'Ivan has a small garden behind his house.
' AND instr(body, '

I like my neighbor Ivan, but I cannot eat more tomatoes.') AND instr(body, '

What does Ivan have behind his house?');
UPDATE texts SET body = 'Here is a story about Farid, Mona, and the window in their office.
' || replace(replace(body, '

I work near Farid and Mona, and I have a problem.', '

Now the same story, told by someone who works with them.
I work near Farid and Mona, and I have a problem.'), '

Where do Farid and Mona work?', '

Now some questions about the story. You can answer them, or just listen.
Where do Farid and Mona work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '19. Open or Closed'
  AND substr(body, 1, 40) = 'Farid and Mona work in the same office.
' AND instr(body, '

I work near Farid and Mona, and I have a problem.') AND instr(body, '

Where do Farid and Mona work?');
UPDATE texts SET body = 'This is a story about Arthur, who cannot find his glasses.
' || replace(replace(body, '

My husband loses his glasses every day.', '

Now the same story, told by June, Arthur''s wife.
My husband loses his glasses every day.'), '

How old is Arthur?', '

Now some questions about the story. You can answer them, or just listen.
How old is Arthur?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '20. Arthur''s Glasses'
  AND substr(body, 1, 59) = 'Arthur is seventy-five years old, and he doesn''t work now.
' AND instr(body, '

My husband loses his glasses every day.') AND instr(body, '

How old is Arthur?');
UPDATE texts SET body = 'This is a story about Nadia, a birthday cake, and her friend at work.
' || replace(replace(body, '

My friend Nadia remembers every birthday in our office.', '

Now the same story, told by Maya, Nadia''s friend.
My friend Nadia remembers every birthday in our office.'), '

Where did Nadia work?', '

Now some questions about the story. You can answer them, or just listen.
Where did Nadia work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '21. A Day Too Early'
  AND substr(body, 1, 45) = 'Nadia worked for a dentist in a busy office.
' AND instr(body, '

My friend Nadia remembers every birthday in our office.') AND instr(body, '

Where did Nadia work?');
UPDATE texts SET body = 'This is a story about Samuel, a new teacher, and his first morning at school.
' || replace(replace(body, '

We wanted to play a trick on the new teacher.', '

Now the same story, told by Mary, a girl in the class.
We wanted to play a trick on the new teacher.'), '

Who was Samuel?', '

Now some questions about the story. You can answer them, or just listen.
Who was Samuel?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '22. The New Teacher'
  AND substr(body, 1, 57) = 'Samuel was a new science teacher in a small city school.
' AND instr(body, '

We wanted to play a trick on the new teacher.') AND instr(body, '

Who was Samuel?');
UPDATE texts SET body = 'Here is a story about Marta, who finds an old letter under her bed.
' || replace(replace(body, '

My sister used to write fiction every night.', '

Now the same story, told by someone in Marta''s family.
My sister used to write fiction every night.'), '

Where did Marta work?', '

Now some questions about the story. You can answer them, or just listen.
Where did Marta work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '23. A Letter to Myself'
  AND substr(body, 1, 45) = 'Marta worked in the office of a bus company.
' AND instr(body, '

My sister used to write fiction every night.') AND instr(body, '

Where did Marta work?');
UPDATE texts SET body = 'This is a story about Ali, a taxi driver, and a trip to a party.
' || replace(replace(body, '

My son is never late, so I was worried.', '

Now the same story, told by Ali''s mother.
My son is never late, so I was worried.'), '

Who was going to be at the party?', '

Now some questions about the story. You can answer them, or just listen.
Who was going to be at the party?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '24. The Flat Tire'
  AND substr(body, 1, 57) = 'Ali drove a taxi in the city, but today was his day off.
' AND instr(body, '

My son is never late, so I was worried.') AND instr(body, '

Who was going to be at the party?');
UPDATE texts SET body = 'Here is a story about Priya, who wants to learn how to swim.
' || replace(replace(body, '

I am twelve, and I teach swimming with my aunt.', '

Now the same story, told by Priya''s coach, a girl of twelve.
I am twelve, and I teach swimming with my aunt.'), '

Where did Priya work?', '

Now some questions about the story. You can answer them, or just listen.
Where did Priya work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '25. Into the Water'
  AND substr(body, 1, 52) = 'Priya managed a small clothing shop in a busy city.
' AND instr(body, '

I am twelve, and I teach swimming with my aunt.') AND instr(body, '

Where did Priya work?');
UPDATE texts SET body = 'This is a story about Jonas and his broken washing machine.
' || replace(replace(body, '

My brother usually has good ideas, but not last weekend.', '

Now the same story, told by Jonas''s sister.
My brother usually has good ideas, but not last weekend.'), '

What stopped one Saturday?', '

Now some questions about the story. You can answer them, or just listen.
What stopped one Saturday?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '26. The Washing Machine'
  AND substr(body, 1, 75) = 'One Saturday, Jonas''s washing machine stopped with all his clothes inside.
' AND instr(body, '

My brother usually has good ideas, but not last weekend.') AND instr(body, '

What stopped one Saturday?');
UPDATE texts SET body = 'Here is a story about Chen, a night guard who hears a strange noise.
' || replace(replace(body, '

I woke up early and found an empty bed in my yard.', '

Now the same story, told by the farmer next door.
I woke up early and found an empty bed in my yard.'), '

Where did Chen work?', '

Now some questions about the story. You can answer them, or just listen.
Where did Chen work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '27. The Night Noise'
  AND substr(body, 1, 44) = 'Chen was a night guard at a big food store.
' AND instr(body, '

I woke up early and found an empty bed in my yard.') AND instr(body, '

Where did Chen work?');
UPDATE texts SET body = 'This is a story about Fatima, her children, and a box at the door.
' || replace(replace(body, '

Our neighbor came home late, and we took her the box.', '

Now the same story, told by one of Fatima''s boys.
Our neighbor came home late, and we took her the box.'), '

Who did Fatima live with?', '

Now some questions about the story. You can answer them, or just listen.
Who did Fatima live with?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '28. The Box That Talked'
  AND substr(body, 1, 50) = 'Fatima lived with her two boys and her baby girl.
' AND instr(body, '

Our neighbor came home late, and we took her the box.') AND instr(body, '

Who did Fatima live with?');
UPDATE texts SET body = 'Here is a story about Walter, who wants to run in a city race.
' || replace(replace(body, '

My husband never listens to me or to the doctor.', '

Now the same story, told by Walter''s wife.
My husband never listens to me or to the doctor.'), '

Who was Walter?', '

Now some questions about the story. You can answer them, or just listen.
Who was Walter?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '29. Last Place'
  AND substr(body, 1, 54) = 'Walter was a retired postman, and he was sixty-three.
' AND instr(body, '

My husband never listens to me or to the doctor.') AND instr(body, '

Who was Walter?');
UPDATE texts SET body = 'This is a story about Sofia and her father''s old green chair.
' || replace(replace(body, '

I am a woman who buys and sells old things.', '

Now the same story, told by the woman who bought the chair.
I am a woman who buys and sells old things.'), '

What did Sofia do for work?', '

Now some questions about the story. You can answer them, or just listen.
What did Sofia do for work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '30. The Green Chair'
  AND substr(body, 1, 49) = 'Sofia cut hair in a small shop on a busy street.
' AND instr(body, '

I am a woman who buys and sells old things.') AND instr(body, '

What did Sofia do for work?');
UPDATE texts SET body = 'Here is a story about Kwame, a farmer who is waiting for rain.
' || replace(replace(body, '

My grandson loves his radio.', '

Now the same story, told by Kwame''s grandmother.
My grandson loves his radio.'), '

What did the radio say on Monday?', '

Now some questions about the story. You can answer them, or just listen.
What did the radio say on Monday?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '31. Rain Tomorrow'
  AND substr(body, 1, 47) = 'Kwame had a small farm and a big bag of seeds.
' AND instr(body, '

My grandson loves his radio.') AND instr(body, '

What did the radio say on Monday?');
UPDATE texts SET body = 'This is a story about Dina and a very tired man who visits her store.
' || replace(replace(body, '

I will not forget last week.', '

Now the same story, told by the man with the cough.
I will not forget last week.'), '

Who worked in the medicine store?', '

Now some questions about the story. You can answer them, or just listen.
Who worked in the medicine store?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '32. Read the Label'
  AND substr(body, 1, 49) = 'Dina worked in a small store that sold medicine.
' AND instr(body, '

I will not forget last week.') AND instr(body, '

Who worked in the medicine store?');
UPDATE texts SET body = 'Here is a story about Leila, her first job, and her first pay.
' || replace(replace(body, '

My daughter has her first job.', '

Now the same story, told by Leila''s father.
My daughter has her first job.'), '

What did Leila start last month?', '

Now some questions about the story. You can answer them, or just listen.
What did Leila start last month?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '33. The First Pay'
  AND substr(body, 1, 56) = 'Leila started her first job at a big office last month.
' AND instr(body, '

My daughter has her first job.') AND instr(body, '

What did Leila start last month?');
UPDATE texts SET body = 'This is a story about a little boy named Pablo and his loose tooth.
' || replace(replace(body, '

My little brother lost a tooth today, or almost lost it.', '

Now the same story, told by Pablo''s big sister.
My little brother lost a tooth today, or almost lost it.'), '

How old was Pablo?', '

Now some questions about the story. You can answer them, or just listen.
How old was Pablo?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '34. The Missing Tooth'
  AND substr(body, 1, 51) = 'Pablo was six years old, and he had a loose tooth.
' AND instr(body, '

My little brother lost a tooth today, or almost lost it.') AND instr(body, '

How old was Pablo?');
UPDATE texts SET body = 'Here is a story about Hassan, who helps a family move to a new home.
' || replace(replace(body, '

Last week we moved to a new apartment, and I will never forget it.', '

Now the same story, told by the mother of the family.
Last week we moved to a new apartment, and I will never forget it.'), '

What was Hassan''s job?', '

Now some questions about the story. You can answer them, or just listen.
What was Hassan''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '35. Box Number Nine'
  AND substr(body, 1, 45) = 'Hassan had a job moving people to new homes.
' AND instr(body, '

Last week we moved to a new apartment, and I will never forget it.') AND instr(body, '

What was Hassan''s job?');
UPDATE texts SET body = 'This is a story about Olga and an old man she sees every morning.
' || replace(replace(body, '

I have been living on this street for thirty years.', '

Now the same story, told by the old man with the dog.
I have been living on this street for thirty years.'), '

Who took pictures of the street?', '

Now some questions about the story. You can answer them, or just listen.
Who took pictures of the street?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '36. The Same Street'
  AND substr(body, 1, 51) = 'Olga traveled a lot and took pictures for her job.
' AND instr(body, '

I have been living on this street for thirty years.') AND instr(body, '

Who took pictures of the street?');
UPDATE texts SET body = 'Here is a story about Raj and the food he brings to the office.
' || replace(replace(body, '

Raj is the worst liar in our office.', '

Now the same story, told by someone who works with Raj.
Raj is the worst liar in our office.'), '

What did people bring to the office on Friday?', '

Now some questions about the story. You can answer them, or just listen.
What did people bring to the office on Friday?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '37. The Office Lunch'
  AND substr(body, 1, 57) = 'On Friday everyone at the office brought food for lunch.
' AND instr(body, '

Raj is the worst liar in our office.') AND instr(body, '

What did people bring to the office on Friday?');
UPDATE texts SET body = 'This is a story about Emil, an old jacket, and an old train ticket.
' || replace(replace(body, '

When I was young, I wanted to be an actor.', '

Now the same story, told by Emil''s grandfather.
When I was young, I wanted to be an actor.'), '

What did Emil find in the box?', '

Now some questions about the story. You can answer them, or just listen.
What did Emil find in the box?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '38. Grandfather''s Jacket'
  AND substr(body, 1, 56) = 'Emil found his grandfather''s old brown jacket in a box.
' AND instr(body, '

When I was young, I wanted to be an actor.') AND instr(body, '

What did Emil find in the box?');
UPDATE texts SET body = 'Here is a story about Lucia, old Mr. Silva, and a green parrot.
' || replace(replace(body, '

I''ve had Coco for fifteen years.', '

Now the same story, told by Mr. Silva.
I''ve had Coco for fifteen years.'), '

Who had a parrot?', '

Now some questions about the story. You can answer them, or just listen.
Who had a parrot?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '39. What the Bird Said'
  AND substr(body, 1, 50) = 'Lucia had a new job taking care of old Mr. Silva.
' AND instr(body, '

I''ve had Coco for fifteen years.') AND instr(body, '

Who had a parrot?');
UPDATE texts SET body = 'This is a story about Astrid, an animal doctor, on a snowy winter morning.
' || replace(replace(body, '

I will tell you about the longest morning of my year.', '

Now the same story, told by the farmer with the sick cow.
I will tell you about the longest morning of my year.'), '

What was Astrid''s job?', '

Now some questions about the story. You can answer them, or just listen.
What was Astrid''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '40. Snow on the Road'
  AND substr(body, 1, 45) = 'Astrid was an animal doctor in a small town.
' AND instr(body, '

I will tell you about the longest morning of my year.') AND instr(body, '

What was Astrid''s job?');
UPDATE texts SET body = 'This is a story about Rafael, a delivery driver whose phone keeps dying.
' || replace(replace(body, '

My brother Rafael wanted to buy a new phone last week.', '

Now the same story, told by Rafael''s sister.
My brother Rafael wanted to buy a new phone last week.'), '

Why does Rafael''s phone need to work all day?', '

Now some questions about the story. You can answer them, or just listen.
Why does Rafael''s phone need to work all day?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '41. Fix It or Buy It'
  AND substr(body, 1, 85) = 'Rafael delivers food all over town, so his phone is the most important thing he has.
' AND instr(body, '

My brother Rafael wanted to buy a new phone last week.') AND instr(body, '

Why does Rafael''s phone need to work all day?');
UPDATE texts SET body = 'Here is a story about Thu, who wants to buy a fast sewing machine.
' || replace(replace(body, '

I am Thu''s aunt, and I want to tell you how I felt that evening.', '

Now the same story, told by Thu''s aunt.
I am Thu''s aunt, and I want to tell you how I felt that evening.'), '

Why do Thu''s fingers hurt?', '

Now some questions about the story. You can answer them, or just listen.
Why do Thu''s fingers hurt?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '42. The Sewing Machine'
  AND substr(body, 1, 68) = 'Thu works at a small market stall, where she fixes clothes by hand.
' AND instr(body, '

I am Thu''s aunt, and I want to tell you how I felt that evening.') AND instr(body, '

Why do Thu''s fingers hurt?');
UPDATE texts SET body = 'This is a story about Noor, who can''t eat nuts, and a dinner invitation.
' || replace(replace(body, '

My son Sam has a good heart, but he tends to forget things.', '

Now the same story, told by Sam''s mother.
My son Sam has a good heart, but he tends to forget things.'), '

What is Noor allergic to?', '

Now some questions about the story. You can answer them, or just listen.
What is Noor allergic to?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '43. No Nuts, Please'
  AND substr(body, 1, 65) = 'Noor is studying at the university, and she is allergic to nuts.
' AND instr(body, '

My son Sam has a good heart, but he tends to forget things.') AND instr(body, '

What is Noor allergic to?');
UPDATE texts SET body = 'Our next story is about Bilal, who suddenly starts walking to work.
' || replace(replace(body, '

When my doctor told me to walk, I didn''t tell anyone at home.', '

Now the same story, told by Bilal, the father.
When my doctor told me to walk, I didn''t tell anyone at home.'), '

How has Bilal gone to work for years?', '

Now some questions about the story. You can answer them, or just listen.
How has Bilal gone to work for years?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '44. Why Dad Walks'
  AND substr(body, 1, 69) = 'Bilal is an accountant, and for years he has driven his car to work.
' AND instr(body, '

When my doctor told me to walk, I didn''t tell anyone at home.') AND instr(body, '

How has Bilal gone to work for years?');
UPDATE texts SET body = 'This story is about Irina and Koji, who share a desk but never meet.
' || replace(replace(body, '

I''m Koji, and I will tell you about this from my perspective.', '

Now the same story, told by Koji.
I''m Koji, and I will tell you about this from my perspective.'), '

Why does Irina write the first note?', '

Now some questions about the story. You can answer them, or just listen.
Why does Irina write the first note?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '45. The Shared Desk'
  AND substr(body, 1, 77) = 'Irina and Koji use the same desk in an office, although they have never met.
' AND instr(body, '

I''m Koji, and I will tell you about this from my perspective.') AND instr(body, '

Why does Irina write the first note?');
UPDATE texts SET body = 'Here is a story about Mateo, who finds a free piano for his daughter.
' || replace(replace(body, '

My dad says that the piano was the most expensive free thing in his life.', '

Now the same story, told by Mateo''s daughter.
My dad says that the piano was the most expensive free thing in his life.'), '

Why does Mateo''s daughter get a piano?', '

Now some questions about the story. You can answer them, or just listen.
Why does Mateo''s daughter get a piano?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '46. A Free Piano'
  AND substr(body, 1, 74) = 'Mateo is a mechanic, and his daughter has wanted a piano for a long time.
' AND instr(body, '

My dad says that the piano was the most expensive free thing in his life.') AND instr(body, '

Why does Mateo''s daughter get a piano?');
UPDATE texts SET body = 'This is a story about Aisha, who goes back to school at fifty.
' || replace(replace(body, '

I hadn''t studied for over thirty years when I walked into that classroom.', '

Now the same story, told by Aisha.
I hadn''t studied for over thirty years when I walked into that classroom.'), '

Why has Aisha never taken the final exam?', '

Now some questions about the story. You can answer them, or just listen.
Why has Aisha never taken the final exam?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '47. Night School'
  AND substr(body, 1, 78) = 'Aisha is fifty, she has a grandson, and she has decided to go back to school.
' AND instr(body, '

I hadn''t studied for over thirty years when I walked into that classroom.') AND instr(body, '

Why has Aisha never taken the final exam?');
UPDATE texts SET body = 'Our story is about two neighbors, Ana and Viktor, and one plum tree.
' || replace(replace(body, '

I live next door, and I have watched Ana and Viktor for many summers.', '

Now the same story, told by another neighbor.
I live next door, and I have watched Ana and Viktor for many summers.'), '

Where does the plum tree grow?', '

Now some questions about the story. You can answer them, or just listen.
Where does the plum tree grow?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '48. The Fruit Tree'
  AND substr(body, 1, 77) = 'Ana and Viktor are neighbors, and there is a low wall between their gardens.
' AND instr(body, '

I live next door, and I have watched Ana and Viktor for many summers.') AND instr(body, '

Where does the plum tree grow?');
UPDATE texts SET body = 'This is a story about Joy, a careful cashier who makes a mistake.
' || replace(replace(body, '

I travel a lot for work, and I rarely check my change.', '

Now the same story, told by the customer.
I travel a lot for work, and I rarely check my change.'), '

Where does Joy work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Joy work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '49. Too Much Change'
  AND substr(body, 1, 77) = 'Joy is a cashier at a small store near the airport, and she is very careful.
' AND instr(body, '

I travel a lot for work, and I rarely check my change.') AND instr(body, '

Where does Joy work?');
UPDATE texts SET body = 'Here is a story about Minh, who wants a week without screens.
' || replace(replace(body, '

Our family still talks about the week when Dad made his rule.', '

Now the same story, told by Minh''s daughter.
Our family still talks about the week when Dad made his rule.'), '

Why does Minh make the new rule?', '

Now some questions about the story. You can answer them, or just listen.
Why does Minh make the new rule?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '50. A Week Without Screens'
  AND substr(body, 1, 69) = 'Minh thinks that his family spends too much time looking at screens.
' AND instr(body, '

Our family still talks about the week when Dad made his rule.') AND instr(body, '

Why does Minh make the new rule?');
UPDATE texts SET body = 'This story is about Karim, whose cousin Samira comes to stay for two days.
' || replace(replace(body, '

I only wanted to stay for two days, because I did not want to be a problem.', '

Now the same story, told by Samira, Karim''s cousin.
I only wanted to stay for two days, because I did not want to be a problem.'), '

Why does Samira call Karim?', '

Now some questions about the story. You can answer them, or just listen.
Why does Samira call Karim?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '51. The Cousin Who Stayed'
  AND substr(body, 1, 77) = 'Karim works as a night baker in France, so he usually sleeps during the day.
' AND instr(body, '

I only wanted to stay for two days, because I did not want to be a problem.') AND instr(body, '

Why does Samira call Karim?');
UPDATE texts SET body = 'This is a story about Mina and Jun, a sister and brother sharing one room.
' || replace(replace(body, '

My sister thinks that she is the manager of everything, so she made a line.', '

Now the same story, told by Jun, Mina''s brother.
My sister thinks that she is the manager of everything, so she made a line.'), '

Where do Mina and Jun live?', '

Now some questions about the story. You can answer them, or just listen.
Where do Mina and Jun live?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '52. One Room for Two'
  AND substr(body, 1, 79) = 'Mina and her brother Jun are two kids in South Korea, and they share one room.
' AND instr(body, '

My sister thinks that she is the manager of everything, so she made a line.') AND instr(body, '

Where do Mina and Jun live?');
UPDATE texts SET body = 'Here is a story about Dr. Mensah, who wants to rest on her day off.
' || replace(replace(body, '

I did not want to bother the doctor, because everybody knows that Monday is her special day off.', '

Now the same story, told by the baby''s father.
I did not want to bother the doctor, because everybody knows that Monday is her special day off.'), '

Why does Dr. Mensah sit under the tree?', '

Now some questions about the story. You can answer them, or just listen.
Why does Dr. Mensah sit under the tree?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '53. The Doctor''s Day Off'
  AND substr(body, 1, 82) = 'Dr. Mensah is a dedicated doctor in a village in Ghana, and today is her day off.
' AND instr(body, '

I did not want to bother the doctor, because everybody knows that Monday is her special day off.') AND instr(body, '

Why does Dr. Mensah sit under the tree?');
UPDATE texts SET body = 'This is a story about Ruth, who is very bored in a long meeting.
' || replace(replace(body, '

I had worked successfully at the company for years, and I had never sent a wrong message before.', '

Now the same story, told by Ruth.
I had worked successfully at the company for years, and I had never sent a wrong message before.'), '

Where does Ruth work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Ruth work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '54. Sent to the Boss'
  AND substr(body, 1, 76) = 'Ruth is a receptionist for a company in Australia that sells garden chairs.
' AND instr(body, '

I had worked successfully at the company for years, and I had never sent a wrong message before.') AND instr(body, '

Where does Ruth work?');
UPDATE texts SET body = 'Our next story is about Coach André and his children''s football team.
' || replace(replace(body, '

I am Amina, and I had not forgotten a single goal that the other team scored.', '

Now the same story, told by Amina, the best player.
I am Amina, and I had not forgotten a single goal that the other team scored.'), '

What does André do in Cameroon?', '

Now some questions about the story. You can answer them, or just listen.
What does André do in Cameroon?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '55. The Team Picture'
  AND substr(body, 1, 70) = 'André coaches a children''s football team in a small town in Cameroon.
' AND instr(body, '

I am Amina, and I had not forgotten a single goal that the other team scored.') AND instr(body, '

What does André do in Cameroon?');
UPDATE texts SET body = 'This story is about Dmitri, a teacher who is stuck at a foggy airport.
' || replace(replace(body, '

I had a very important meeting in the city, and I had planned every minute.', '

Now the same story, told by the businessman.
I had a very important meeting in the city, and I had planned every minute.'), '

Why can''t any flight leave the airport?', '

Now some questions about the story. You can answer them, or just listen.
Why can''t any flight leave the airport?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '56. Fog at the Airport'
  AND substr(body, 1, 84) = 'Dmitri is a teacher in Georgia, and he is flying to a big city to visit his sister.
' AND instr(body, '

I had a very important meeting in the city, and I had planned every minute.') AND instr(body, '

Why can''t any flight leave the airport?');
UPDATE texts SET body = 'Here is a story about Carmen, who wants to make her grandmother''s soup.
' || replace(replace(body, '

My daughter is very good with engines, but a soup is not an engine.', '

Now the same story, told by Carmen''s mother.
My daughter is very good with engines, but a soup is not an engine.'), '

What is Carmen''s job?', '

Now some questions about the story. You can answer them, or just listen.
What is Carmen''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '57. The Missing Ingredient'
  AND substr(body, 1, 70) = 'Carmen fixes city buses in Spain, and she can repair almost anything.
' AND instr(body, '

My daughter is very good with engines, but a soup is not an engine.') AND instr(body, '

What is Carmen''s job?');
UPDATE texts SET body = 'This is a story about Tunde, who has to give a speech for a friend.
' || replace(replace(body, '

I am Emeka, and I don''t like speeches, especially when they are about me.', '

Now the same story, told by Emeka, Tunde''s friend.
I am Emeka, and I don''t like speeches, especially when they are about me.'), '

Where does Tunde work?', '

Now some questions about the story. You can answer them, or just listen.
Where does Tunde work?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '58. Three Minutes'
  AND substr(body, 1, 95) = 'Tunde works in a large warehouse in Nigeria, where he carries boxes and loads cars and trucks.
' AND instr(body, '

I am Emeka, and I don''t like speeches, especially when they are about me.') AND instr(body, '

Where does Tunde work?');
UPDATE texts SET body = 'This is a story about Zofia, who is eighty, and her new neighbor Sami.
' || replace(replace(body, '

I did not speak much English when I came, and I was too shy to ask for anything.', '

Now the same story, told by Sami, the new neighbor.
I did not speak much English when I came, and I was too shy to ask for anything.'), '

How old is Zofia?', '

Now some questions about the story. You can answer them, or just listen.
How old is Zofia?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '59. Words Over the Fence'
  AND substr(body, 1, 54) = 'Zofia is eighty years old, but she''s still very busy.
' AND instr(body, '

I did not speak much English when I came, and I was too shy to ask for anything.') AND instr(body, '

How old is Zofia?');
UPDATE texts SET body = 'This story is about Yara, a librarian whose small library may close.
' || replace(replace(body, '

I came to the meeting with numbers about cost and demand, because the city had asked me to save money.', '

Now the same story, told by the man from the city.
I came to the meeting with numbers about cost and demand, because the city had asked me to save money.'), '

What is Yara''s job?', '

Now some questions about the story. You can answer them, or just listen.
What is Yara''s job?')
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '60. The Little Library'
  AND substr(body, 1, 87) = 'Yara is a librarian in Jordan, and she has worked in the same small library for years.
' AND instr(body, '

I came to the meeting with numbers about cost and demand, because the city had asked me to save money.') AND instr(body, '

What is Yara''s job?');
