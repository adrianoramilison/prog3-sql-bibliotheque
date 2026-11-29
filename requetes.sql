--exo1--
select
titre, annee_parution
from livre l
where l.annee_parution > 2000 and id_categorie = 3
order by l.annee_parution;

--exo2--
select nom, prenom, email
from adherent
where email ilike 'm%';

--exo3--
select id_emprunt, id_exemplaire, date_emprunt
from emprunt
where date_emprunt between '2026-10-01' and '2026-10-31'
order by date_emprunt;

--exo4--
select distinct e.code_barre, l.titre, c.libelle, e.etat
from exemplaire e
    join livre l on l.id_livre = e.id_livre
    join categorie c on c.id_categorie = l.id_categorie
where e.etat = 'mauvais';

--exo5--
select a.nom, a.prenom, l.titre, c.libelle
from ecrire e
    join auteur a on a.id_auteur = e.id_auteur
    join livre l on l.id_livre = e.id_livre
    join categorie c on c.id_categorie = l.id_categorie
where a.nom = 'Camus' and a.prenom = 'Albert';

--exo6--
select ad.nom, ad.prenom, ad.email, em.date_emprunt, l.titre, em.date_retour
from emprunt em
    left join adherent ad on ad.id_adherent = em.id_adherent
    left join exemplaire ex on ex.id_exemplaire = em.id_exemplaire
    left join livre l on l.id_livre = ex.id_livre
where ad.nom ilike 'Rasoanaivo' and ad.prenom ilike 'LoVa';

--exo7--
select f.prenom ||''|| f.nom as filleul, p.prenom  ||''|| p.nom as parrain
from adherent f
    join adherent p on p.id_adherent = f.id_parrain
where p.nom ilike 'Rakotomalala' and p.prenom ilike 'Andrianina';

--exo8--
select l.titre, em.date_emprunt
from livre l
         left join exemplaire ex on ex.id_livre = l.id_livre
         left join emprunt em on em.id_exemplaire = ex.id_exemplaire
where em.id_emprunt is null;

--exo9--
select a.nom, a.prenom, count(e.id_livre) as nb_livres
from auteur a
    join ecrire e  on e.id_auteur = a.id_auteur
group by a.id_auteur, a.nom, a.prenom
having count(e.id_livre) >=2;

--exo10--
select count(em.id_emprunt) as nb_emprunt, l.titre
from livre l
    join exemplaire ex on ex.id_livre = l.id_livre
    join emprunt em  on em.id_exemplaire = ex.id_exemplaire
group by l.id_livre, l.titre
order by nb_emprunt desc limit 5;

--exo11--
select count(*) filter ( where em.date_retour - em.date_retour_prevue > 0 )as nb_en_retard, ad.nom, ad.prenom
from adherent ad
    left join emprunt em on em.id_adherent = ad.id_adherent
group by ad.nom, ad.prenom, ad.id_adherent
order by nb_en_retard desc;

--exo12--
select p.id_adherent, p.nom, p.prenom, count(f.id_adherent) as nb_filleuls
from adherent p
    join adherent f on f.id_parrain = p.id_adherent
group by p.id_adherent, p.nom, p.prenom;

--exo13--
select round(avg(em.date_retour - em.date_emprunt)::numeric, 1) as duree_moyenne, c.libelle
from emprunt em
    join exemplaire ex on ex.id_exemplaire = em.id_exemplaire
    join livre l on l.id_livre = ex.id_livre
    join categorie c on c.id_categorie = l.id_categorie
group by c.libelle, c.id_categorie

--exo14--
select ad.nom, ad.prenom, count(em.id_emprunt) as nb_emprunt
from adherent ad
    join emprunt em on em.id_adherent = ad.id_adherent
where em.date_retour is null
group by ad.nom, ad.prenom
having count(em.id_emprunt) > 1;

--exo15--
select c.libelle, count(distinct l.id_livre) as nb_livres, count(distinct ex.id_exemplaire) as nb_exemplaires, count(em.id_emprunt) as nb_emprunts
from categorie c
    left join livre l on l.id_categorie = c.id_categorie
    left join exemplaire ex on ex.id_livre = l.id_livre
    left join emprunt em on em.id_exemplaire = ex.id_exemplaire
group by c.id_categorie, c.libelle;






