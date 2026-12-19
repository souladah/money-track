INSERT INTO categories (name, description) VALUES
('Alimentation', 'Courses alimentaires, supermarché, boulangerie et restaurants'),
('Transport', 'Carburant, transports en commun, péages et entretien véhicule'),
('Logement', 'Loyer, électricité, eau, internet et entretien maison'),
('Santé', 'Consultations médicales, pharmacie et mutuelle'),
('Salaire', 'Revenus mensuels principaux, primes et revenus complémentaires'),
('Loisirs', 'Cinéma, sport, sorties, voyages et abonnements');

INSERT INTO transactions (amount, description, type, transaction_date, category_id) VALUES
(2800.00, 'Salaire mensuel Septembre', 'income', '2026-09-01 09:00:00', 5),
(750.00, 'Loyer appartement Septembre', 'expense', '2026-09-03 10:15:00', 3),
(65.40, 'Courses hebdomadaires supermarché', 'expense', '2026-09-05 17:30:00', 1),
(45.00, 'Abonnement transport mensuel', 'expense', '2026-09-07 08:20:00', 2),
(32.50, 'Déjeuner restaurant collègue', 'expense', '2026-09-12 13:10:00', 1),
(24.00, 'Place de cinéma et pop-corn', 'expense', '2026-09-18 20:45:00', 6),
(55.00, 'Consultation médecin généraliste', 'expense', '2026-09-22 11:00:00', 4),
(150.00, 'Mission freelance développement web', 'income', '2026-09-28 16:00:00', 5),
(2800.00, 'Salaire mensuel Octobre', 'income', '2026-10-01 09:00:00', 5),
(750.00, 'Loyer appartement Octobre', 'expense', '2026-10-03 10:00:00', 3),
(82.15, 'Plein de carburant station', 'expense', '2026-10-06 18:10:00', 2),
(94.80, 'Courses alimentaires du mois', 'expense', '2026-10-10 11:45:00', 1),
(29.99, 'Facture abonnement internet fibre', 'expense', '2026-10-14 07:30:00', 3),
(18.70, 'Achat médicaments pharmacie', 'expense', '2026-10-19 16:20:00', 4),
(60.00, 'Abonnement salle de sport', 'expense', '2026-10-24 14:00:00', 6),
(2850.00, 'Salaire mensuel Novembre', 'income', '2026-11-01 09:00:00', 5),
(750.00, 'Loyer appartement Novembre', 'expense', '2026-11-03 10:05:00', 3),
(112.30, 'Grandes courses alimentaires', 'expense', '2026-11-08 16:40:00', 1),
(120.00, 'Facture électricité bimestrielle', 'expense', '2026-11-12 09:15:00', 3),
(35.00, 'Billet de train week-end', 'expense', '2026-11-15 07:50:00', 2),
(85.00, 'Dîner anniversaire restaurant', 'expense', '2026-11-20 21:30:00', 6),
(40.00, 'Remboursement mutuelle santé', 'income', '2026-11-25 12:00:00', 4),
(27.40, 'Boulangerie et produits frais', 'expense', '2026-11-29 10:30:00', 1),
(2850.00, 'Salaire mensuel Décembre', 'income', '2026-12-01 09:00:00', 5),
(750.00, 'Loyer appartement Décembre', 'expense', '2026-12-03 10:00:00', 3),
(500.00, 'Prime annuelle de fin d année', 'income', '2026-12-05 15:30:00', 5),
(78.90, 'Courses alimentaires décembre', 'expense', '2026-12-07 17:15:00', 1),
(68.00, 'Plein essence autoroute', 'expense', '2026-12-10 14:20:00', 2),
(42.50, 'Soins dentaires et pharmacie', 'expense', '2026-12-12 11:30:00', 4),
(130.00, 'Achat billets spectacle et loisirs', 'expense', '2026-12-15 19:00:00', 6);

UPDATE transactions
SET amount = 72.90,
    description = 'Courses hebdomadaires supermarché (rectifié)'
WHERE id = 3;

DELETE FROM transactions
WHERE id = 6;

DELETE FROM categories WHERE id = 1;