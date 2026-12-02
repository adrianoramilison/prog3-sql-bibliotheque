--exo1--
select *
from cours
where niveau = 'L2'
order by coefficient , code;

--exo2--
select *
from etudiant
where id_groupe is null;

--exo3--
select et.matricule, et.nom, et.prenom, n.valeur
from evaluation e
         join cours c on c.id_cours = e.id_cours
         join note n on n.id_evaluation = e.id_evaluation
        join etudiant et on et.id_etudiant = n.id_etudiant
where c.code = 'WEB1' and e.type_evaluation = 'EXAMEN'
order by n.valeur desc nulls last;

--exo4--
select c.intitule, e.nom, e.prenom
from cours c
    left join enseignant e on e.id_enseignant = c.id_enseignant;

--exo5--
select c.intitule, e.nom, e.prenom
from enseignant e
    right join cours c on c.id_enseignant = e.id_enseignant;

--exo6--
select e.nom, e.prenom
from enseignant e
    left join cours c on c.id_enseignant = e.id_enseignant
where c.id_cours is null;

--exo7--
select g.nom, e.nom, e.prenom
from etudiant e
    right join groupe g on g.id_groupe = e.id_groupe;

--exo8--
select *
from etudiant e
    left join note n on n.id_etudiant = e.id_etudiant
where n.id_evaluation is null;

--exo9--
select c.code, e.type_evaluation, e.date_evaluation
from evaluation e
    left join note n on n.id_evaluation = e.id_evaluation
    join cours c on c.id_cours = e.id_cours
where n.id_evaluation is null;

--exo10--
select c.code, e.type_evaluation, count(*) as nb_notes, count(*) filter ( where n.valeur is null) as nb_absents, ROUND(AVG(n.valeur)::numeric, 2) AS moyenne
from evaluation e
    join note n on n.id_evaluation = e.id_evaluation
    join cours c on e.id_cours = c.id_cours
group by c.code, e.type_evaluation;

--exo11--
select count(e.matricule) as nb_etudiants
from groupe g
    left join etudiant e on e.id_groupe = g.id_groupe
group by g.id_groupe;

--exo12--
select e.id_evaluation, ROUND(AVG(n.valeur)::numeric, 2) AS moyenne
from evaluation e
    join note n on n.id_evaluation = e.id_evaluation
group by e.id_evaluation
having ROUND(AVG(n.valeur)::numeric, 2) < 11
order by moyenne;

--exo13--
select n.valeur, case when n.valeur < 10 or n.valeur is null then 'ajourne' when n.valeur < 14 then 'assez bien' when n.valeur < 16 then 'bien' else 'tres bien' end as mention
from evaluation e
    join note n on n.id_evaluation = e.id_evaluation
    join cours c on c.id_cours = e.id_cours
where e.type_evaluation = 'EXAMEN' and c.code = 'MATH2'
order by n.valeur desc nulls last;

--exo14--
select count(case when n.valeur >= 10 then 1 end) as note_aumoins_10, count(case when n.valeur < 10 then 1 end) as note_inferieur_10, count(case when n.valeur is null then 1 end) as nb_absents, c.code
from evaluation e
    join note n on n.id_evaluation = e.id_evaluation
    join cours c on c.id_cours = e.id_cours
group by e.id_evaluation, c.code;

--exo15--
select et.id_etudiant, et.nom, et.prenom, round(sum(case when e.type_evaluation = 'CC' then 0.4 * n.valeur when e.type_evaluation = 'EXAMEN' then 0.6 * n.valeur else 0 end):: numeric, 2 )as moyenne
from note n
    join etudiant et on et.id_etudiant = n.id_etudiant
    join evaluation e on e.id_evaluation = n.id_evaluation
    join cours c on c.id_cours = e.id_cours
where c.code = 'PROG1'
group by et.id_etudiant, et.nom, et.prenom
order by moyenne desc;

--exo16--
select ROUND(AVG(moyenne)::numeric, 2) AS moyenne_promotion, count(case when moyenne >= 10 then 1 end) as nb_passant, count(*) as total_etudiants
from (select et.id_etudiant, et.nom, et.prenom, round(sum(case when e.type_evaluation = 'CC' then 0.4 * n.valeur when e.type_evaluation = 'EXAMEN' then 0.6 * n.valeur else 0 end):: numeric, 2 )as moyenne
      from note n
               join etudiant et on et.id_etudiant = n.id_etudiant
               join evaluation e on e.id_evaluation = n.id_evaluation
               join cours c on c.id_cours = e.id_cours
      where c.code = 'PROG1'
      group by et.id_etudiant, et.nom, et.prenom
      order by moyenne desc) as resultats_prog1;

--exo17--
select case when moyenne < 10 or moyenne is null then 'ajourne' when moyenne < 12 then 'passable' when moyenne < 14 then 'assez bien' when moyenne < 16 then 'bien' else 'tres bien' end as repartition, count(*) as nb_etudiants
from(select et.id_etudiant, et.nom, et.prenom, round(sum(case when e.type_evaluation = 'CC' then 0.4 * n.valeur when e.type_evaluation = 'EXAMEN' then 0.6 * n.valeur else 0 end):: numeric, 2 )as moyenne
     from note n
              join etudiant et on et.id_etudiant = n.id_etudiant
              join evaluation e on e.id_evaluation = n.id_evaluation
              join cours c on c.id_cours = e.id_cours
     where c.code = 'PROG1'
     group by et.id_etudiant, et.nom, et.prenom
     order by moyenne desc) as resultats_prog1
group by repartition;

--exo18--
select ROUND(AVG(moyenne)::numeric, 2) AS moyenne_promotion, count(case when moyenne >= 10 then 1 end) as nb_passant, count(*) as total_etudiants, code
from (select c.code, et.id_etudiant, et.nom, et.prenom, round(sum(case when e.type_evaluation = 'CC' then 0.4 * n.valeur when e.type_evaluation = 'EXAMEN' then 0.6 * n.valeur else 0 end):: numeric, 2 )as moyenne
      from note n
               join etudiant et on et.id_etudiant = n.id_etudiant
               join evaluation e on e.id_evaluation = n.id_evaluation
               join cours c on c.id_cours = e.id_cours
      group by et.id_etudiant, et.nom, et.prenom, c.code
      having count(case when e.type_evaluation = 'EXAMEN' then 1 end) > 0) as resultat
      group by code
      order by moyenne_promotion desc;