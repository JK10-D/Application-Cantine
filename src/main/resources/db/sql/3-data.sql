-- Supprime toutes les données
-------
DELETE FROM menu_plat;
DELETE FROM menu;
DELETE FROM plat_ingredient;
DELETE FROM ingredient;
DELETE FROM unite;
DELETE FROM plat;
DELETE FROM type_plat;
DELETE FROM compte;


-- Ajoute  une extension à PostgreSQL
-------
CREATE SCHEMA IF NOT EXISTS ext;
CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA ext;


-- compte
-------

INSERT INTO compte (id_compte, pseudo, empreinte_mdp, email, role_admin, role_gestion ) VALUES
( 1, 'admin', ext.crypt( 'admin', ext.gen_salt('bf')), 'admin@mail.com', TRUE, TRUE ),
( 2, 'chef', ext.crypt( 'chef', ext.gen_salt('bf')), 'chef@mail.com', FALSE, TRUE ),
( 3, 'job', ext.crypt( 'job', ext.gen_salt('bf')), 'job@mail.com', FALSE, TRUE ),
( 4, 'max', ext.crypt('max', ext.gen_salt('bf')), 'max@mail.com', FALSE, FALSE ),
( 5, 'mika', ext.crypt('mika', ext.gen_salt('bf')), 'mika@mail.com', FALSE, FALSE ),
( 6, 'tom', ext.crypt('tom', ext.gen_salt('bf')), 'tom@mail.com', FALSE, FALSE ),
( 7, 'eva', ext.crypt('eva', ext.gen_salt('bf')), 'eva@mail.com', FALSE, FALSE ),
( 8, 'lulu', ext.crypt('lulu', ext.gen_salt('bf')), 'lulu@mail.com', FALSE, FALSE ),
( 9, 'nina', ext.crypt('nina', ext.gen_salt('bf')), 'nina@mail.com', FALSE, FALSE ),
(10, 'kim', ext.crypt('kim', ext.gen_salt('bf')), 'kim@mail.com', FALSE, FALSE ),
(11, 'jules', ext.crypt('jules', ext.gen_salt('bf')), 'jules@mail.com', FALSE, FALSE),
(12, 'raph', ext.crypt('raph', ext.gen_salt('bf')), 'raph@mail.com', FALSE, FALSE),
(13, 'chris', ext.crypt('chris', ext.gen_salt('bf')), 'chris@mail.com', FALSE, FALSE),
(14, 'dan', ext.crypt('dan', ext.gen_salt('bf')), 'dan@mail.com', FALSE, FALSE),
(15, 'dany', ext.crypt('dany', ext.gen_salt('bf')), 'dany@mail.com', FALSE, FALSE),
(16, 'steph', ext.crypt('steph', ext.gen_salt('bf')), 'steph@mail.com', FALSE, FALSE),
(17, 'fran', ext.crypt('fran', ext.gen_salt('bf')), 'fran@mail.com', FALSE, FALSE),
(18, 'fred', ext.crypt('fred', ext.gen_salt('bf')), 'fred@mail.com', FALSE, FALSE),
(19, 'luc', ext.crypt('luc', ext.gen_salt('bf')), 'luc@mail.com', FALSE, FALSE),
(20, 'paul', ext.crypt('paul', ext.gen_salt('bf')), 'paul@mail.com', FALSE, FALSE),
(21, 'gwen', ext.crypt('gwen', ext.gen_salt('bf')), 'gwen@mail.com', FALSE, FALSE),
(22, 'emi', ext.crypt('emi', ext.gen_salt('bf')), 'emi@mail.com', FALSE, FALSE),
(23, 'tim', ext.crypt('tim', ext.gen_salt('bf')), 'tim@mail.com', FALSE, FALSE),
(24, 'math', ext.crypt('math', ext.gen_salt('bf')), 'math@mail.com', FALSE, FALSE),
(25, 'vic', ext.crypt('vic', ext.gen_salt('bf')), 'vic@mail.com', FALSE, FALSE),
(26, 'vince', ext.crypt('vince', ext.gen_salt('bf')), 'vince@mail.com', FALSE, FALSE),
(27, 'rick', ext.crypt('rick', ext.gen_salt('bf')), 'rick@mail.com', FALSE, FALSE),
(28, 'kiki', ext.crypt('kiki', ext.gen_salt('bf')), 'kiki@mail.com', FALSE, FALSE),
(29, 'coco', ext.crypt('coco', ext.gen_salt('bf')), 'coco@mail.com', FALSE, FALSE),
(30, 'mimi', ext.crypt('mimi', ext.gen_salt('bf')), 'mimi@mail.com', FALSE, FALSE),
(31, 'lili', ext.crypt('lili', ext.gen_salt('bf')), 'lili@mail.com', FALSE, FALSE),
(32, 'gigi', ext.crypt('gigi', ext.gen_salt('bf')), 'gigi@mail.com', FALSE, FALSE),
(33, 'titi', ext.crypt('titi', ext.gen_salt('bf')), 'titi@mail.com', FALSE, FALSE),
(34, 'fifi', ext.crypt('fifi', ext.gen_salt('bf')), 'fifi@mail.com', FALSE, FALSE),
(35, 'mick', ext.crypt('mick', ext.gen_salt('bf')), 'mick@mail.com', FALSE, FALSE),
(36, 'juju', ext.crypt('juju', ext.gen_salt('bf')), 'juju@mail.com', FALSE, FALSE),
(37, 'toto', ext.crypt('toto', ext.gen_salt('bf')), 'toto@mail.com', FALSE, FALSE),
(38, 'nino', ext.crypt('nino', ext.gen_salt('bf')), 'nino@mail.com', FALSE, FALSE),
(39, 'bibi', ext.crypt('bibi', ext.gen_salt('bf')), 'bibi@mail.com', FALSE, FALSE),
(40, 'fafa', ext.crypt('fafa', ext.gen_salt('bf')), 'fafa@mail.com', FALSE, FALSE),
(41, 'philou', ext.crypt('philou', ext.gen_salt('bf')), 'philou@mail.com', FALSE, FALSE),
(42, 'tony', ext.crypt('tony', ext.gen_salt('bf')), 'tony@mail.com', FALSE, FALSE),
(43, 'bernie', ext.crypt('bernie', ext.gen_salt('bf')), 'bernie@mail.com', FALSE, FALSE),
(44, 'cathy', ext.crypt('cathy', ext.gen_salt('bf')), 'cathy@mail.com', FALSE, FALSE),
(45, 'chacha', ext.crypt('chacha', ext.gen_salt('bf')), 'chacha@mail.com', FALSE, FALSE),
(46, 'clem', ext.crypt('clem', ext.gen_salt('bf')), 'clem@mail.com', FALSE, FALSE),
(47, 'dam', ext.crypt('dam', ext.gen_salt('bf')), 'dam@mail.com', FALSE, FALSE),
(48, 'eddy', ext.crypt('eddy', ext.gen_salt('bf')), 'eddy@mail.com', FALSE, FALSE),
(49, 'gaby', ext.crypt('gaby', ext.gen_salt('bf')), 'gaby@mail.com', FALSE, FALSE),
(50, 'gui', ext.crypt('gui', ext.gen_salt('bf')), 'gui@mail.com', FALSE, FALSE),
(51, 'lena', ext.crypt('lena', ext.gen_salt('bf')), 'lena@mail.com', FALSE, FALSE),
(52, 'isa', ext.crypt('isa', ext.gen_salt('bf')), 'isa@mail.com', FALSE, FALSE),
(53, 'jeje', ext.crypt('jeje', ext.gen_salt('bf')), 'jeje@mail.com', FALSE, FALSE),
(54, 'nathy', ext.crypt('nathy', ext.gen_salt('bf')), 'nathy@mail.com', FALSE, FALSE),
(55, 'oli', ext.crypt('oli', ext.gen_salt('bf')), 'oli@mail.com', FALSE, FALSE),
(56, 'pat', ext.crypt('pat', ext.gen_salt('bf')), 'pat@mail.com', FALSE, FALSE),
(57, 'remy', ext.crypt('remy', ext.gen_salt('bf')), 'remy@mail.com', FALSE, FALSE),
(58, 'seb', ext.crypt('seb', ext.gen_salt('bf')), 'seb@mail.com', FALSE, FALSE),
(59, 'xavi', ext.crypt('xavi', ext.gen_salt('bf')), 'xavi@mail.com', FALSE, FALSE),
(60, 'yoyo', ext.crypt('yoyo', ext.gen_salt('bf')), 'yoyo@mail.com', FALSE, FALSE),
(61, 'yves', ext.crypt('yves', ext.gen_salt('bf')), 'yves@mail.com', FALSE, FALSE),
(62, 'auri', ext.crypt('auri', ext.gen_salt('bf')), 'auri@mail.com', FALSE, FALSE),
(63, 'sevy', ext.crypt('sevy', ext.gen_salt('bf')), 'sevy@mail.com', FALSE, FALSE),
(64, 'valou', ext.crypt('valou', ext.gen_salt('bf')), 'valou@mail.com', FALSE, FALSE),
(65, 'quino', ext.crypt('quino', ext.gen_salt('bf')), 'quino@mail.com', FALSE, FALSE),
(66, 'meli', ext.crypt('meli', ext.gen_salt('bf')), 'meli@mail.com', FALSE, FALSE),
(67, 'caro', ext.crypt('caro', ext.gen_salt('bf')), 'caro@mail.com', FALSE, FALSE),
(68, 'domi', ext.crypt('domi', ext.gen_salt('bf')), 'domi@mail.com', FALSE, FALSE),
(69, 'fabi', ext.crypt('fabi', ext.gen_salt('bf')), 'fabi@mail.com', FALSE, FALSE),
(70, 'flo', ext.crypt('flo', ext.gen_salt('bf')), 'flo@mail.com', FALSE, FALSE),
(71, 'gege', ext.crypt('gege', ext.gen_salt('bf')), 'gege@mail.com', FALSE, FALSE),
(72, 'hugi', ext.crypt('hugi', ext.gen_salt('bf')), 'hugi@mail.com', FALSE, FALSE),
(73, 'jem', ext.crypt('jem', ext.gen_salt('bf')), 'jem@mail.com', FALSE, FALSE),
(74, 'jus', ext.crypt('jus', ext.gen_salt('bf')), 'jus@mail.com', FALSE, FALSE),
(75, 'kev', ext.crypt('kev', ext.gen_salt('bf')), 'kev@mail.com', FALSE, FALSE),
(76, 'laury', ext.crypt('laury', ext.gen_salt('bf')), 'laury@mail.com', FALSE, FALSE),
(77, 'ludo', ext.crypt('ludo', ext.gen_salt('bf')), 'ludo@mail.com', FALSE, FALSE),
(78, 'mano', ext.crypt('mano', ext.gen_salt('bf')), 'mano@mail.com', FALSE, FALSE),
(79, 'mari', ext.crypt('mari', ext.gen_salt('bf')), 'mari@mail.com', FALSE, FALSE),
(80, 'mel', ext.crypt('mel', ext.gen_salt('bf')), 'mel@mail.com', FALSE, FALSE),
(81, 'morg', ext.crypt('morg', ext.gen_salt('bf')), 'morg@mail.com', FALSE, FALSE),
(82, 'nade', ext.crypt('nade', ext.gen_salt('bf')), 'nade@mail.com', FALSE, FALSE),
(83, 'paco', ext.crypt('paco', ext.gen_salt('bf')), 'paco@mail.com', FALSE, FALSE),
(84, 'pato', ext.crypt('pato', ext.gen_salt('bf')), 'pato@mail.com', FALSE, FALSE),
(85, 'rom', ext.crypt('rom', ext.gen_salt('bf')), 'rom@mail.com', FALSE, FALSE),
(86, 'sandy', ext.crypt('sandy', ext.gen_salt('bf')), 'sandy@mail.com', FALSE, FALSE),
(87, 'solly', ext.crypt('solly', ext.gen_salt('bf')), 'solly@mail.com', FALSE, FALSE),
(88, 'suzy', ext.crypt('suzy', ext.gen_salt('bf')), 'suzy@mail.com', FALSE, FALSE),
(89, 'vero', ext.crypt('vero', ext.gen_salt('bf')), 'vero@mail.com', FALSE, FALSE),
(90, 'willy', ext.crypt('willy', ext.gen_salt('bf')), 'willy@mail.com', FALSE, FALSE),
(91, 'yassy', ext.crypt('yassy', ext.gen_salt('bf')), 'yassy@mail.com', FALSE, FALSE),
(92, 'zoe', ext.crypt('zoe', ext.gen_salt('bf')), 'zoe@mail.com', FALSE, FALSE),
(93, 'aime', ext.crypt('aime', ext.gen_salt('bf')), 'aime@mail.com', FALSE, FALSE),
(94, 'ellie', ext.crypt('ellie', ext.gen_salt('bf')), 'ellie@mail.com', FALSE, FALSE),
(95, 'izzy', ext.crypt('izzy', ext.gen_salt('bf')), 'izzy@mail.com', FALSE, FALSE),
(96, 'berna', ext.crypt('berna', ext.gen_salt('bf')), 'berna@mail.com', FALSE, FALSE),
(97, 'arny', ext.crypt('arny', ext.gen_salt('bf')), 'arny@mail.com', FALSE, FALSE),
(98, 'vivi', ext.crypt('vivi', ext.gen_salt('bf')), 'vivi@mail.com', FALSE, FALSE),
(99, 'gus', ext.crypt('gus', ext.gen_salt('bf')), 'gus@mail.com', FALSE, FALSE),
(100, 'sisi', ext.crypt('sisi', ext.gen_salt('bf')), 'sisi@mail.com', FALSE, FALSE),
(101, 'lolo', ext.crypt('lolo', ext.gen_salt('bf')), 'lolo@mail.com', FALSE, FALSE),
(102, 'bob', ext.crypt('bob', ext.gen_salt('bf')), 'bob@mail.com', FALSE, FALSE),
(103, 'nico', ext.crypt('nico', ext.gen_salt('bf')), 'nico@mail.com', FALSE, FALSE),
(104, 'leo', ext.crypt('leo', ext.gen_salt('bf')), 'leo@mail.com', FALSE, FALSE),
(105, 'ben', ext.crypt('ben', ext.gen_salt('bf')), 'ben@mail.com', FALSE, FALSE),
(106, 'sam', ext.crypt('sam', ext.gen_salt('bf')), 'sam@mail.com', FALSE, FALSE);

ALTER TABLE compte      ALTER COLUMN id_compte     RESTART WITH 107;


-- type_plat
	-------

INSERT INTO type_plat (id_type_plat, nom, rang ) VALUES
(1, 'Dessert', 3),
(2, 'Plat principal', 2),
(3, 'Entrée', 1);

ALTER TABLE type_plat   ALTER COLUMN id_type_plat  RESTART WITH 4;


-- plat
-------

-- 30 Entrées (id_plat 1 à 30)
INSERT INTO plat (id_plat, nom, nb_personnes, cout, id_type_plat) VALUES
(1,  'Salade de quinoa aux légumes',           4, 12.50, 3),
(2,  'Salade de tomates et basilic',           4, 12.00, 3),
(3,  'Soupe froide de concombre',              4, 11.50, 3),
(4,  'Velouté de carottes et gingembre',       4, 11.00, 3),
(5,  'Salade d’asperges et pois',              4, 12.00, 3),
(6,  'Taboulé aux herbes fraîches',            4, 10.50, 3),
(7,  'Carpaccio de betterave et orange',       4, 13.00, 3),
(8,  'Salade de roquette et noix',             4, 12.50, 3),
(9,  'Salade de lentilles et carottes râpées', 4, 11.50, 3),
(10, 'Salade de pois cassés',                  4, 11.00, 3),
(11, 'Salade de fenouil et agrumes',           4, 12.00, 3),
(12, 'Salade de concombre, menthe et yaourt',     4, 12.50, 3),
(13, 'Salade de radis et citron',              4, 11.50, 3),
(14, 'Salade de pois chiches, tomates et concombre', 4, 12.00, 3),
(15, 'Soupe de courgettes à la menthe',        4, 12.50, 3),
(16, 'Salade de betteraves et feta',           4, 12.00, 3),
(17, 'Soupe de légumes verts',                 4, 11.50, 3),
(18, 'Salade de haricots verts et tomates séchées', 4, 12.00, 3),
(19, 'Soupe de poivrons grillés',              4, 11.50, 3),
(20, 'Salade de courgettes crues et parmesan', 4, 12.50, 3),
(21, 'Salade de cresson aux agrumes',          4, 12.00, 3),
(22, 'Soupe froide de melon et menthe',        4, 12.50, 3),
(23, 'Salade de carottes râpées et raisins secs', 4, 11.50, 3),
(24, 'Soupe de radis et pomme',                4, 11.00, 3),
(25, 'Salade de chou rouge et pomme verte',    4, 12.00, 3),
(26, 'Salade de petits pois et menthe',        4, 11.50, 3),
(27, 'Soupe de brocoli froid',                 4, 12.00, 3),
(28, 'Salade de courgette et menthe',          4, 11.50, 3),
(29, 'Velouté d’aubergine froide',             4, 12.00, 3),
(30, 'Salade de poivrons colorés',             4, 12.50, 3);

-- 50 Plats principaux (id_plat 31 à 80)
INSERT INTO plat (id_plat, nom, nb_personnes, cout, id_type_plat) VALUES
(31, 'Ratatouille',                            4, 12.50, 2),
(32, 'Quiche aux légumes',                     4, 12.50, 2),
(33, 'Lasagnes végétariennes',                 4, 13.00, 2),
(34, 'Curry de légumes',                       4, 11.50, 2),
(35, 'Chili sin carne',                        4, 12.00, 2),
(36, 'Tofu sauté aux légumes',                 4, 12.50, 2),
(37, 'Burger végétarien aux haricots noirs',   4, 13.00, 2),
(38, 'Pâtes aux épinards et ricotta',          4, 12.50, 2),
(39, 'Falafels',                               4, 11.00, 2),
(40, 'Couscous aux légumes',                   4, 13.00, 2),
(41, 'Soupe de lentilles corail',              4, 11.50, 2),
(42, 'Tian de légumes',                        4, 12.00, 2),
(43, 'Gnocchis à la sauce tomate',             4, 12.50, 2),
(44, 'Pâtes au pesto de basilic',              4, 13.00, 2),
(45, 'Galettes de légumes',                    4, 11.50, 2),
(46, 'Wrap aux légumes grillés',               4, 12.00, 2),
(47, 'Moussaka végétarienne',                  4, 13.50, 2),
(48, 'Pizza aux légumes',                      4, 14.00, 2),
(49, 'Gratin de courgettes et tomates',        4, 12.50, 2),
(50, 'Poivrons farcis au riz',                 4, 13.00, 2),
(51, 'Tajine de légumes',                      4, 13.50, 2),
(52, 'Pâtes primavera',                        4, 12.00, 2),
(53, 'Salade de pois chiches et tomates',      4, 11.50, 2),
(54, 'Curry de pois chiches (Chana Masala)',   4, 12.00, 2),
(55, 'Buddha bowl aux légumes',                4, 13.00, 2),
(56, 'Risotto aux champignons',                4, 14.00, 2),
(57, 'Crêpes aux épinards et ricotta',         4, 12.50, 2),
(58, 'Pâtes à la puttanesca végétarienne',     4, 13.00, 2),
(59, 'Boulettes de lentilles',                 4, 12.00, 2),
(60, 'Salade de pâtes méditerranéenne',        4, 12.50, 2),
(61, 'Tofu mariné grillé',                     4, 13.00, 2),
(62, 'Soupe minestrone',                       4, 12.00, 2),
(63, 'Curry de lentilles (Dal)',               4, 11.50, 2),
(64, 'Tempura de légumes',                     4, 12.50, 2),
(65, 'Sandwich au houmous et légumes',         4, 11.00, 2),
(66, 'Curry thaï de légumes',                  4, 13.00, 2),
(67, 'Gratin dauphinois végétarien',           4, 12.50, 2),
(68, 'Pâtes à la crème de poivrons',           4, 13.00, 2),
(69, 'Curry de tofu et légumes',               4, 12.50, 2),
(70, 'Brochettes de légumes grillés',          4, 13.00, 2),
(71, 'Burger de haricots rouges',              4, 12.00, 2),
(72, 'Gaspacho andalou',                       4, 11.50, 2),
(73, 'Gratin de chou-fleur',                   4, 12.50, 2),
(74, 'Tagliatelles aux champignons',           4, 13.00, 2),
(75, 'Poêlée de légumes méditerranéens',       4, 12.50, 2),
(76, 'Ragoût de légumes',                      4, 13.00, 2),
(77, 'Curry d’aubergines',                     4, 12.50, 2),
(78, 'Salade de légumes rôtis',                4, 12.00, 2),
(79, 'Galettes de quinoa',                     4, 12.50, 2),
(80, 'Tofu à l’asiatique',                     4, 13.00, 2);

-- 20 Desserts (id_plat 81 à 100)
INSERT INTO plat (id_plat, nom, nb_personnes, cout, id_type_plat) VALUES
(81, 'Salade de fruits frais',                4, 10.00, 1),
(82, 'Mousse au chocolat végétalienne',       4, 11.50, 1),
(83, 'Brownies végétaliens',                  4, 12.00, 1),
(84, 'Tarte aux pommes végétarienne',         4, 12.50, 1),
(85, 'Crumble aux fruits rouges',             4, 11.50, 1),
(86, 'Gâteau à l''orange',                    4, 12.00, 1),
(87, 'Cheesecake végétalien',                 4, 13.00, 1),
(88, 'Panna cotta au lait de coco',           4, 12.50, 1),
(89, 'Glace à la banane',                     4, 11.00, 1),
(90, 'Sorbet à la mangue',                    4, 11.50, 1),
(91, 'Tiramisu végétarien',                   4, 12.00, 1),
(92, 'Clafoutis aux cerises',                 4, 12.50, 1),
(93, 'Moelleux au chocolat',                  4, 13.00, 1),
(94, 'Macarons végétaliens',                  4, 12.00, 1),
(95, 'Compote de poires épicée',              4, 11.50, 1),
(96, 'Biscotti aux amandes',                  4, 12.00, 1),
(97, 'Flan végétal',                          4, 11.50, 1),
(98, 'Salade de fruits exotiques',            4, 11.00, 1),
(99, 'Gaufres végétariennes aux fruits',      4, 12.50, 1),
(100, 'Crème brûlée végétalienne',            4, 13.00, 1);

ALTER TABLE plat        ALTER COLUMN id_plat       RESTART WITH 101;



-- unite
-------

INSERT INTO unite (id_unite, nom, abrev ) VALUES
(  1, 'unité', 'u' ),
(  2, 'kilogramme', 'kg' ),
(  3, 'litre', 'l' );

ALTER TABLE unite       ALTER COLUMN id_unite      RESTART WITH 4;


-- ingredient
-------

INSERT INTO ingredient (id_ingredient, nom, id_unite, quantite_stock, prix_unitaire, perissable, stockage) VALUES
(1,  'Quinoa',                2, 10.0,  8.40, false, 'A'),
(2,  'Tomate',                2, 20.0,  3.30, true,  'F'),
(3,  'Concombre',             2, 25.0,  1.50, true,  'F'),
(4,  'Feuille de menthe',     2,  2.0,  4.10, true,  'F'),
(5,  'Échalote',              2, 10.0,  1.50, false, 'A'),
(6,  'Oignon',                2, 20.0,  1.50, false, 'A'),
(7,  'Huile d''olive',        3,  5.0,  1.50, false, 'A'),
(8,  'Sel fin',               2,  5.0,  1.15, false, 'A'),
(9,  'Poivre moulu',          2,  2.0, 31.50, false, 'A'),
(10, 'Lentilles vertes',      2, 15.0,  2.50, false, 'A'),
(11, 'Carotte',               2, 20.0,  1.20, true,  'F'),
(12, 'Céleri',                2, 15.0,  1.80, true,  'F'),
(13, 'Ail',                   2, 10.0,  3.00, false, 'A'),
(14, 'Pomme de terre',        2, 30.0,  1.00, true,  'F'),
(15, 'Courgette',             2, 20.0,  2.00, true,  'F'),
(16, 'Poivron rouge',         2, 15.0,  2.50, true,  'F'),
(17, 'Champignon de Paris',   2, 10.0,  3.00, true,  'F'),
(18, 'Épinards frais',        2, 10.0,  2.80, true,  'F'),
(19, 'Fromage feta',          2,  5.0,  6.00, true,  'F'),
(20, 'Pois chiches',          2, 15.0,  2.20, false, 'A'),
(21, 'Yaourt nature',         3,  5.0,  2.00, true,  'F'),
(22, 'Farine de blé',         2, 25.0,  1.00, false, 'A'),
(23, 'Levure chimique',       2,  5.0, 15.00, false, 'A'),
(24, 'Lait',                  3, 10.0,  0.90, true,  'F'),
(25, 'Beurre',                2,  5.0,  7.00, true,  'F'),
(26, 'Sucre',                 2, 10.0,  1.20, false, 'A'),
(27, 'Chocolat noir',         2,  4.0, 18.00, false, 'A'),
(28, 'Noix',                  2,  3.0, 15.00, false, 'A'),
(29, 'Riz basmati',           2, 20.0,  2.50, false, 'A'),
(30, 'Lait de coco',          3,  6.0, 3.50, true,  'F'),
(31, 'Curry en poudre',       2,  2.0, 20.00, false, 'A'),
(32, 'Pâtes',                 2, 15.0,  1.50, false, 'A'),
(33, 'Basilic frais',         2,  2.0, 15.00, true,  'F'),
(34, 'Mozzarella',            2,  4.0, 10.00, true,  'F'),
(35, 'Sauce tomate',          3,  8.0,  2.00, false, 'A'),
(36, 'Haricots rouges',       2, 10.0,  2.80, false, 'A'),
(37, 'Maïs en grains',        2,  5.0,  1.50, false, 'A'),
(38, 'Avocat',                2,  8.0,  3.00, true,  'F'),
(39, 'Citron vert',           2, 10.0,  1.20, true,  'F'),
(40, 'Coriandre fraîche',     2,  2.0, 15.00, true,  'F'),
(41, 'Tofu',                  2,  5.0,  5.00, true,  'F'),
(42, 'Sauce soja',            3,  3.0,  6.00, false, 'A'),
(43, 'Gingembre frais',       2,  2.0, 12.00, true,  'F'),
(44, 'Nouilles de riz',       2, 10.0,  2.00, false, 'A'),
(45, 'Pâte de curry rouge',   2,  2.0, 25.00, false, 'A'),
(46, 'Lait concentré sucré',  3,  3.0,  3.00, false, 'A'),
(47, 'Aubergine',             2,  8.0,  2.50, true,  'F'),
(48, 'Betterave',             2, 10.0,  2.00, true,  'F'),
(49, 'Brocoli',               2,  8.0,  3.00, true,  'F'),
(50, 'Chou-fleur',            2,  8.0,  3.00, true,  'F'),
(51, 'Courge butternut',       2,  6.0,  2.00, true,  'F'),
(52, 'Persil frais',          2,  2.0, 10.00, true,  'F'),
(53, 'Ciboulette',            2,  1.0, 10.00, true,  'F'),
(54, 'Thym',                  2,  1.0, 12.00, true,  'F'),
(55, 'Romarin',               2,  1.0, 12.00, true,  'F'),
(56, 'Origan',                2,  1.0, 12.00, true,  'F'),
(57, 'Miso',                  3,  2.0,  4.50, false, 'A'),
(58, 'Sirop d''érable',       3,  2.0,  6.00, false, 'A'),
(59, 'Banane',                2, 15.0,  1.00, true,  'F'),
(60, 'Fraise',                2, 20.0,  1.50, true,  'F'),
(61, 'Kiwi',                  2, 10.0,  1.20, true,  'F'),
(62, 'Pamplemousse',          2,  8.0,  1.80, true,  'F'),
(63, 'Orange',                2, 12.0,  1.50, true,  'F'),
(64, 'Mûre',                  2, 10.0,  2.00, true,  'F'),
(65, 'Framboise',             2, 12.0,  2.00, true,  'F'),
(66, 'Myrtille',              2, 15.0,  2.50, true,  'F'),
(67, 'Vanille',               2,  1.0, 20.00, false, 'A'),
(68, 'Cannelle',              2,  1.0, 15.00, false, 'A'),
(69, 'Muscade',               2,  1.0, 15.00, false, 'A'),
(70, 'Extrait de citron',     3,  1.0, 10.00, false, 'A'),
(71, 'Cerise',                2, 10.0,  3.00, true, 'F'),
(72, 'Mascarpone végétalien', 2, 2.0, 12.00, true, 'F'),
(73, 'Amande',                2, 5.0, 15.00, true, 'F'),
(74, 'Noisette',              2, 5.0, 14.00, true, 'F'),
(75, 'Pistache',              2, 3.0, 18.00, true, 'F'),
(76, 'Cresson',               2, 2.0,  5.00, true, 'F'),
(77, 'Raisins secs',          2, 2.0,  4.00, false, 'A'),
(78, 'Biscuit cuillère',      2, 20.0, 0.50, true, 'F'),
(79, 'Chocolat blanc',        2, 4.0, 20.00, false, 'A'),
(80, 'Crème végétale',        3, 5.0,  3.00, true, 'F'),
(81, 'Asperge',               2,  5.0, 3.00,  true,  'F'),
(82, 'Fenouil',               2,  4.0, 2.50,  true,  'F'),
(83, 'Haricots verts',        2,  6.0, 2.00,  true,  'F'),
(84, 'Tomates séchées',       2,  2.0, 6.00,  false, 'A'),
(85, 'Parmesan',              2,  3.0, 8.00,  true,  'F'),
(86, 'Melon',                 2, 10.0, 2.50,  true,  'F'),
(87, 'Pomme',                 2, 15.0, 1.50,  true,  'F'),
(88, 'Pomme verte',           2, 15.0, 1.80,  true,  'F'),
(89, 'Petits pois',           2,  5.0, 2.20,  true,  'F'),
(90, 'Haricots noirs',        2,  6.0, 2.80,  false, 'A'),
(91, 'Ricotta',               2,  4.0, 4.50,  true,  'F'),
(92, 'Gnocchis',              2,  5.0, 3.50,  false, 'A'),
(93, 'Riz arborio',           2,  8.0, 3.00,  false, 'A'),
(94, 'Fromage blanc',         2,  4.0, 3.50,  true,  'F'),
(95, 'Mangue',                2,  8.0, 2.50,  true,  'F'),
(96, 'Poire',                 2, 10.0, 2.00,  true,  'F'),
(97, 'Pois cassés',           2,  8.0, 2.80,  false, 'A'),
(98, 'Chou rouge',            2,  8.0, 2.83,  false, 'A'),
(99, 'Roquette',              2,  2.0, 2.80,  false, 'A'),
(100, 'Mascarpone',           2,  1.2, 18.00,  false, 'A');

ALTER TABLE ingredient  ALTER COLUMN id_ingredient RESTART WITH 101;


-- plat_ingredient
-------

-- 1. Pour les Entrées (id_plat 1 à 30)
------------------------

-- Plat 1 : Salade de quinoa aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(1, 1, 0.300),   -- Quinoa
(1, 2, 0.200),   -- Tomate
(1, 3, 0.150),   -- Concombre
(1, 4, 0.010),   -- Feuille de menthe
(1, 7, 0.010),   -- Huile d'olive
(1, 8, 0.005),   -- Sel fin
(1, 9, 0.002);   -- Poivre moulu

-- Plat 2 : Salade de tomates et basilic
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(2, 2, 0.400),   -- Tomate
(2, 33, 0.010),  -- Basilic frais
(2, 7, 0.010),   -- Huile d'olive
(2, 8, 0.005),   -- Sel fin
(2, 9, 0.002);   -- Poivre moulu

-- Plat 3 : Soupe froide de concombre
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(3, 3, 0.400),   -- Concombre
(3, 6, 0.100),   -- Oignon
(3, 7, 0.010),   -- Huile d'olive
(3, 8, 0.005);   -- Sel fin

-- Plat 4 : Velouté de carottes et gingembre
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(4, 11, 0.300),  -- Carotte
(4, 6, 0.100),   -- Oignon
(4, 43, 0.010),  -- Gingembre frais
(4, 7, 0.010),   -- Huile d'olive
(4, 8, 0.005);   -- Sel fin

-- Plat 5 : Salade d’asperges et pois
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(5, 81, 0.300),  -- Asperge
(5, 20, 0.300),  -- Pois chiches
(5, 7, 0.010),   -- Huile d'olive
(5, 8, 0.005);   -- Sel fin

-- Plat 6 : Taboulé aux herbes fraîches
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(6, 1, 0.200),   -- Quinoa
(6, 2, 0.200),   -- Tomate
(6, 3, 0.150),   -- Concombre
(6, 33, 0.010),  -- Basilic frais (ou persil frais si disponible)
(6, 7, 0.010),   -- Huile d'olive
(6, 8, 0.005);   -- Sel fin

-- Plat 7 : Carpaccio de betterave et orange
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(7, 48, 0.300),  -- Betterave
(7, 63, 0.200),  -- Orange
(7, 7, 0.010),   -- Huile d'olive
(7, 8, 0.005);   -- Sel fin

-- Plat 8 : Salade de roquette et noix
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(8, 99, 0.100),  -- Roquette
(8, 28, 0.050),  -- Noix
(8, 7, 0.010),   -- Huile d'olive
(8, 8, 0.005);   -- Sel fin

-- Plat 9 : Salade de lentilles et carottes râpées
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(9, 10, 0.300),  -- Lentilles vertes
(9, 11, 0.200),  -- Carotte
(9, 7, 0.010),   -- Huile d'olive
(9, 8, 0.005);   -- Sel fin

-- Plat 10 : Salade de pois cassés
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(10, 97, 0.300), -- Pois cassés
(10, 2, 0.250),  -- Tomate
(10, 7, 0.010),  -- Huile d'olive
(10, 8, 0.005);  -- Sel fin

-- Plat 11 : Salade de fenouil et agrumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(11, 82, 0.200), -- Fenouil
(11, 63, 0.200), -- Orange
(11, 39, 0.100), -- Citron vert
(11, 7, 0.010),  -- Huile d'olive
(11, 8, 0.005);  -- Sel fin

-- Plat 12 : Salade de concombre, menthe et yaourt
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(12, 3, 0.300),  -- Concombre
(12, 4, 0.010),  -- Feuille de menthe
(12, 21, 0.150), -- Yaourt nature
(12, 8, 0.005),  -- Sel fin
(12, 9, 0.002);  -- Poivre moulu

-- Plat 13 : Salade de radis et citron
-- (Radis n'étant pas présent, on met l'accent sur le citron et l'assaisonnement)
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(13, 39, 0.100), -- Citron vert
(13, 6, 0.100),  -- Oignon
(13, 7, 0.010),  -- Huile d'olive
(13, 8, 0.005);  -- Sel fin

-- Plat 14 : Salade de pois chiches, tomates et concombre
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(14, 20, 0.300), -- Pois chiches
(14, 2, 0.250),  -- Tomate
(14, 3, 0.150),  -- Concombre
(14, 7, 0.010),  -- Huile d'olive
(14, 8, 0.005);  -- Sel fin

-- Plat 15 : Soupe de courgettes à la menthe
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(15, 15, 0.300), -- Courgette
(15, 4, 0.010),  -- Feuille de menthe
(15, 6, 0.100),  -- Oignon
(15, 7, 0.010),  -- Huile d'olive
(15, 8, 0.005);  -- Sel fin

-- Plat 16 : Salade de betteraves et feta
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(16, 48, 0.300), -- Betterave
(16, 19, 0.150), -- Fromage feta
(16, 7, 0.010),  -- Huile d'olive
(16, 8, 0.005);  -- Sel fin

-- Plat 17 : Soupe de légumes verts
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(17, 18, 0.300), -- Épinards frais
(17, 12, 0.200), -- Céleri
(17, 6, 0.100),  -- Oignon
(17, 7, 0.010),  -- Huile d'olive
(17, 8, 0.005);  -- Sel fin

-- Plat 18 : Salade de haricots verts et tomates séchées
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(18, 83, 0.300), -- Haricots verts
(18, 84, 0.200), -- Tomates séchées
(18, 7, 0.010),  -- Huile d'olive
(18, 8, 0.005);  -- Sel fin

-- Plat 19 : Soupe de poivrons grillés
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(19, 16, 0.300), -- Poivron rouge
(19, 6, 0.100),  -- Oignon
(19, 13, 0.020), -- Ail
(19, 7, 0.010),  -- Huile d'olive
(19, 8, 0.005);  -- Sel fin

-- Plat 20 : Salade de courgettes crues et parmesan
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(20, 15, 0.300), -- Courgette
(20, 85, 0.150), -- Parmesan
(20, 7, 0.010),  -- Huile d'olive
(20, 8, 0.005);  -- Sel fin

-- Plat 21 : Salade de cresson aux agrumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(21, 76, 0.100), -- Cresson
(21, 63, 0.200), -- Orange
(21, 39, 0.100), -- Citron vert
(21, 7, 0.010),  -- Huile d'olive
(21, 8, 0.005);  -- Sel fin

-- Plat 22 : Soupe froide de melon et menthe
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(22, 86, 0.300), -- Melon
(22, 4, 0.010),  -- Feuille de menthe
(22, 7, 0.010),  -- Huile d'olive
(22, 8, 0.005);  -- Sel fin

-- Plat 23 : Salade de carottes râpées et raisins secs
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(23, 11, 0.300), -- Carotte
(23, 77, 0.100), -- Raisins secs
(23, 7, 0.010),  -- Huile d'olive
(23, 8, 0.005);  -- Sel fin

-- Plat 24 : Soupe de radis et pomme
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(24, 87, 0.300), -- Pomme
(24, 6, 0.100),  -- Oignon
(24, 7, 0.010),  -- Huile d'olive
(24, 8, 0.005);  -- Sel fin

-- Plat 25 : Salade de chou rouge et pomme verte
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(25, 98, 0.300), -- Chou rouge
(25, 88, 0.200), -- Pomme verte
(25, 7, 0.010),  -- Huile d'olive
(25, 8, 0.005);  -- Sel fin

-- Plat 26 : Salade de petits pois et menthe
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(26, 89, 0.300), -- Petits pois
(26, 4, 0.010),  -- Feuille de menthe
(26, 7, 0.010),  -- Huile d'olive
(26, 8, 0.005);  -- Sel fin

-- Plat 27 : Soupe de brocoli froid
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(27, 49, 0.300), -- Brocoli
(27, 6, 0.100),  -- Oignon
(27, 7, 0.010),  -- Huile d'olive
(27, 8, 0.005);  -- Sel fin

-- Plat 28 : Salade de courgette et menthe
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(28, 15, 0.300), -- Courgette
(28, 4, 0.010),  -- Feuille de menthe
(28, 7, 0.010),  -- Huile d'olive
(28, 8, 0.005);  -- Sel fin

-- Plat 29 : Velouté d’aubergine froide
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(29, 47, 0.300), -- Aubergine
(29, 6, 0.100),  -- Oignon
(29, 7, 0.010),  -- Huile d'olive
(29, 8, 0.005);  -- Sel fin

-- Plat 30 : Salade de poivrons colorés
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(30, 16, 0.300), -- Poivron rouge
(30, 2, 0.200),  -- Tomate
(30, 7, 0.010),  -- Huile d'olive
(30, 8, 0.005);  -- Sel fin

-- 2. Pour les Plats principaux (id_plat 31 à 80)
------------------------

-- Plat 31 : Ratatouille
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(31, 2, 0.500),   -- Tomate
(31, 15, 0.300),  -- Courgette
(31, 47, 0.300),  -- Aubergine
(31, 16, 0.200),  -- Poivron rouge
(31, 6, 0.100),   -- Oignon
(31, 13, 0.020),  -- Ail
(31, 7, 0.010),   -- Huile d'olive
(31, 8, 0.005),   -- Sel fin
(31, 9, 0.002);   -- Poivre moulu

-- Plat 32 : Quiche aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(32, 6, 0.100),   -- Oignon
(32, 15, 0.200),  -- Courgette
(32, 16, 0.150),  -- Poivron rouge
(32, 2, 0.250),   -- Tomate
(32, 34, 0.150),  -- Mozzarella
(32, 8, 0.005),   -- Sel fin
(32, 9, 0.002);   -- Poivre moulu

-- Plat 33 : Lasagnes végétariennes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(33, 35, 0.300),  -- Sauce tomate
(33, 15, 0.200),  -- Courgette
(33, 47, 0.200),  -- Aubergine
(33, 6, 0.100),   -- Oignon
(33, 19, 0.150),  -- Fromage feta
(33, 33, 0.010),  -- Basilic frais
(33, 8, 0.005),   -- Sel fin
(33, 9, 0.002);   -- Poivre moulu

-- Plat 34 : Curry de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(34, 11, 0.200),  -- Carotte
(34, 15, 0.200),  -- Courgette
(34, 16, 0.150),  -- Poivron rouge
(34, 6, 0.100),   -- Oignon
(34, 30, 0.300),  -- Lait de coco
(34, 31, 0.010),  -- Curry en poudre
(34, 13, 0.020),  -- Ail
(34, 7, 0.010),   -- Huile d'olive
(34, 8, 0.005),   -- Sel fin
(34, 9, 0.002);   -- Poivre moulu

-- Plat 35 : Chili sin carne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(35, 36, 0.250),  -- Haricots rouges
(35, 20, 0.200),  -- Pois chiches
(35, 2, 0.300),   -- Tomate
(35, 6, 0.100),   -- Oignon
(35, 13, 0.020),  -- Ail
(35, 16, 0.150),  -- Poivron rouge
(35, 7, 0.010),   -- Huile d'olive
(35, 8, 0.005),   -- Sel fin
(35, 9, 0.002);   -- Poivre moulu

-- Plat 36 : Tofu sauté aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(36, 41, 0.200),  -- Tofu
(36, 6, 0.100),   -- Oignon
(36, 16, 0.150),  -- Poivron rouge
(36, 15, 0.150),  -- Courgette
(36, 42, 0.020),  -- Sauce soja
(36, 43, 0.010),  -- Gingembre frais
(36, 13, 0.020),  -- Ail
(36, 7, 0.010),   -- Huile d'olive
(36, 8, 0.005),   -- Sel fin
(36, 9, 0.002);   -- Poivre moulu

-- Plat 37 : Burger végétarien aux haricots noirs
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(37, 90, 0.300),  -- Haricots noirs
(37, 6, 0.100),   -- Oignon
(37, 13, 0.020),  -- Ail
(37, 7, 0.010),   -- Huile d'olive
(37, 8, 0.005),   -- Sel fin
(37, 9, 0.002);   -- Poivre moulu

-- Plat 38 : Pâtes aux épinards et ricotta
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(38, 32, 0.300),  -- Pâtes
(38, 18, 0.200),  -- Épinards frais
(38, 91, 0.150),  -- Ricotta
(38, 8, 0.005),   -- Sel fin
(38, 9, 0.002);   -- Poivre moulu

-- Plat 39 : Falafels
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(39, 20, 0.350),  -- Pois chiches
(39, 13, 0.020),  -- Ail
(39, 7, 0.010),   -- Huile d'olive
(39, 8, 0.005),   -- Sel fin
(39, 9, 0.002);   -- Poivre moulu

-- Plat 40 : Couscous aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(40, 2, 0.300),   -- Tomate
(40, 14, 0.400),  -- Pomme de terre
(40, 15, 0.300),  -- Courgette
(40, 12, 0.200),  -- Céleri
(40, 7, 0.010),   -- Huile d'olive
(40, 8, 0.005),   -- Sel fin
(40, 9, 0.002);   -- Poivre moulu

-- Plat 41 : Soupe de lentilles corail
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(41, 10, 0.300),  -- Lentilles vertes
(41, 11, 0.200),  -- Carotte
(41, 6, 0.100),   -- Oignon
(41, 13, 0.020),  -- Ail
(41, 7, 0.010),   -- Huile d'olive
(41, 8, 0.005),   -- Sel fin
(41, 9, 0.002);   -- Poivre moulu

-- Plat 42 : Tian de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(42, 2, 0.250),   -- Tomate
(42, 15, 0.250),  -- Courgette
(42, 16, 0.200),  -- Poivron rouge
(42, 6, 0.100),   -- Oignon
(42, 13, 0.020),  -- Ail
(42, 7, 0.010),   -- Huile d'olive
(42, 8, 0.005),   -- Sel fin
(42, 9, 0.002);   -- Poivre moulu

-- Plat 43 : Gnocchis à la sauce tomate
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(43, 92, 0.300),  -- Gnocchis
(43, 35, 0.300),  -- Sauce tomate
(43, 6, 0.100),   -- Oignon
(43, 7, 0.010),   -- Huile d'olive
(43, 8, 0.005),   -- Sel fin
(43, 9, 0.002);   -- Poivre moulu

-- Plat 44 : Pâtes au pesto de basilic
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(44, 32, 0.300),  -- Pâtes
(44, 33, 0.010),  -- Basilic frais
(44, 25, 0.050),  -- Beurre
(44, 7, 0.010),   -- Huile d'olive
(44, 8, 0.005),   -- Sel fin
(44, 9, 0.002);   -- Poivre moulu

-- Plat 45 : Galettes de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(45, 11, 0.200),  -- Carotte
(45, 15, 0.200),  -- Courgette
(45, 6, 0.100),   -- Oignon
(45, 7, 0.010),   -- Huile d'olive
(45, 8, 0.005),   -- Sel fin
(45, 9, 0.002);   -- Poivre moulu

-- Plat 46 : Wrap aux légumes grillés
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(46, 2, 0.200),   -- Tomate
(46, 15, 0.200),  -- Courgette
(46, 16, 0.150),  -- Poivron rouge
(46, 6, 0.100),   -- Oignon
(46, 7, 0.010),   -- Huile d'olive
(46, 8, 0.005);   -- Sel fin

-- Plat 47 : Moussaka végétarienne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(47, 47, 0.300),  -- Aubergine
(47, 15, 0.200),  -- Courgette
(47, 6, 0.100),   -- Oignon
(47, 13, 0.020),  -- Ail
(47, 7, 0.010),   -- Huile d'olive
(47, 8, 0.005),   -- Sel fin
(47, 9, 0.002);   -- Poivre moulu

-- Plat 48 : Pizza aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(48, 2, 0.250),   -- Tomate (pour la sauce)
(48, 15, 0.200),  -- Courgette
(48, 16, 0.150),  -- Poivron rouge
(48, 6, 0.100),   -- Oignon
(48, 34, 0.150),  -- Mozzarella
(48, 8, 0.005),   -- Sel fin
(48, 9, 0.002);   -- Poivre moulu

-- Plat 49 : Gratin de courgettes et tomates
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(49, 15, 0.300),  -- Courgette
(49, 2, 0.300),   -- Tomate
(49, 25, 0.050),  -- Beurre
(49, 8, 0.005),   -- Sel fin
(49, 9, 0.002);   -- Poivre moulu

-- Plat 50 : Poivrons farcis au riz
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(50, 16, 0.200),  -- Poivron rouge
(50, 29, 0.300),  -- Riz basmati
(50, 6, 0.100),   -- Oignon
(50, 13, 0.020),  -- Ail
(50, 7, 0.010),   -- Huile d'olive
(50, 8, 0.005);   -- Sel fin

-- Plat 51 : Tajine de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(51, 11, 0.200),  -- Carotte
(51, 14, 0.300),  -- Pomme de terre
(51, 15, 0.200),  -- Courgette
(51, 2, 0.250),   -- Tomate
(51, 7, 0.010),   -- Huile d'olive
(51, 8, 0.005),   -- Sel fin
(51, 9, 0.002);   -- Poivre moulu

-- Plat 52 : Pâtes primavera
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(52, 32, 0.300),  -- Pâtes
(52, 2, 0.200),   -- Tomate
(52, 15, 0.200),  -- Courgette
(52, 16, 0.150),  -- Poivron rouge
(52, 6, 0.100),   -- Oignon
(52, 8, 0.005),   -- Sel fin
(52, 9, 0.002);   -- Poivre moulu

-- Plat 53 : Salade de pois chiches et tomates
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(53, 20, 0.300),  -- Pois chiches
(53, 2, 0.250),   -- Tomate
(53, 7, 0.010),   -- Huile d'olive
(53, 8, 0.005),   -- Sel fin
(53, 9, 0.002);   -- Poivre moulu

-- Plat 54 : Curry de pois chiches (Chana Masala)
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(54, 20, 0.300),  -- Pois chiches
(54, 2, 0.250),   -- Tomate
(54, 6, 0.100),   -- Oignon
(54, 13, 0.020),  -- Ail
(54, 31, 0.010),  -- Curry en poudre
(54, 7, 0.010),   -- Huile d'olive
(54, 8, 0.005);   -- Sel fin

-- Plat 55 : Buddha bowl aux légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(55, 29, 0.300),  -- Riz basmati
(55, 2, 0.200),   -- Tomate
(55, 15, 0.200),  -- Courgette
(55, 11, 0.150),  -- Carotte
(55, 18, 0.150),  -- Épinards frais
(55, 7, 0.010);   -- Huile d'olive

-- Plat 56 : Risotto aux champignons
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(56, 93, 0.300),  -- Riz arborio
(56, 17, 0.300),  -- Champignon de Paris
(56, 6, 0.100),   -- Oignon
(56, 7, 0.010),   -- Huile d'olive
(56, 25, 0.050),  -- Beurre
(56, 8, 0.005),   -- Sel fin
(56, 9, 0.002);   -- Poivre moulu

-- Plat 57 : Crêpes aux épinards et ricotta
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(57, 22, 0.200),  -- Farine de blé
(57, 24, 0.200),  -- Lait
(57, 18, 0.200),  -- Épinards frais
(57, 91, 0.150),  -- Ricotta
(57, 8, 0.005),   -- Sel fin
(57, 9, 0.002);   -- Poivre moulu

-- Plat 58 : Pâtes à la puttanesca végétarienne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(58, 32, 0.300),  -- Pâtes
(58, 2, 0.250),   -- Tomate
(58, 13, 0.020),  -- Ail
(58, 7, 0.010),   -- Huile d'olive
(58, 8, 0.005),   -- Sel fin
(58, 9, 0.002);   -- Poivre moulu

-- Plat 59 : Boulettes de lentilles
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(59, 10, 0.300),  -- Lentilles vertes
(59, 13, 0.020),  -- Ail
(59, 6, 0.100),   -- Oignon
(59, 7, 0.010),   -- Huile d'olive
(59, 8, 0.005),   -- Sel fin
(59, 9, 0.002);   -- Poivre moulu

-- Plat 60 : Salade de pâtes méditerranéenne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(60, 32, 0.300),  -- Pâtes
(60, 2, 0.200),   -- Tomate
(60, 15, 0.200),  -- Courgette
(60, 6, 0.100),   -- Oignon
(60, 8, 0.005),   -- Sel fin
(60, 9, 0.002);   -- Poivre moulu

-- Plat 61 : Tofu mariné grillé
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(61, 41, 0.200),  -- Tofu
(61, 42, 0.020),  -- Sauce soja
(61, 13, 0.020),  -- Ail
(61, 7, 0.010),   -- Huile d'olive
(61, 8, 0.005),   -- Sel fin
(61, 9, 0.002);   -- Poivre moulu

-- Plat 62 : Soupe minestrone
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(62, 2, 0.300),   -- Tomate
(62, 15, 0.200),  -- Courgette
(62, 6, 0.150),   -- Oignon
(62, 12, 0.100),  -- Céleri
(62, 13, 0.020),  -- Ail
(62, 7, 0.010),   -- Huile d'olive
(62, 8, 0.005),   -- Sel fin
(62, 9, 0.002);   -- Poivre moulu

-- Plat 63 : Curry de lentilles (Dal)
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(63, 10, 0.300),  -- Lentilles vertes
(63, 11, 0.200),  -- Carotte
(63, 6, 0.100),   -- Oignon
(63, 13, 0.020),  -- Ail
(63, 31, 0.010),  -- Curry en poudre
(63, 7, 0.010),   -- Huile d'olive
(63, 8, 0.005),   -- Sel fin
(63, 9, 0.002);   -- Poivre moulu

-- Plat 64 : Tempura de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(64, 15, 0.300),  -- Courgette
(64, 16, 0.200),  -- Poivron rouge
(64, 11, 0.150),  -- Carotte
(64, 7, 0.010),   -- Huile d'olive
(64, 8, 0.005);   -- Sel fin

-- Plat 65 : Sandwich au houmous et légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(65, 20, 0.300),  -- Pois chiches
(65, 6, 0.100),   -- Oignon
(65, 13, 0.020),  -- Ail
(65, 7, 0.010),   -- Huile d'olive
(65, 8, 0.005);   -- Sel fin

-- Plat 66 : Curry thaï de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(66, 15, 0.200),  -- Courgette
(66, 16, 0.150),  -- Poivron rouge
(66, 6, 0.100),   -- Oignon
(66, 30, 0.300),  -- Lait de coco
(66, 31, 0.010),  -- Curry en poudre
(66, 7, 0.010),   -- Huile d'olive
(66, 8, 0.005);   -- Sel fin

-- Plat 67 : Gratin dauphinois végétarien
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(67, 14, 0.400),  -- Pomme de terre
(67, 24, 0.200),  -- Lait
(67, 25, 0.050),  -- Beurre
(67, 8, 0.005),   -- Sel fin
(67, 9, 0.002);   -- Poivre moulu

-- Plat 68 : Pâtes à la crème de poivrons
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(68, 32, 0.300),  -- Pâtes
(68, 16, 0.200),  -- Poivron rouge
(68, 7, 0.010),   -- Huile d'olive
(68, 8, 0.005),   -- Sel fin
(68, 9, 0.002);   -- Poivre moulu

-- Plat 69 : Curry de tofu et légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(69, 41, 0.200),  -- Tofu
(69, 15, 0.200),  -- Courgette
(69, 16, 0.150),  -- Poivron rouge
(69, 6, 0.100),   -- Oignon
(69, 30, 0.300),  -- Lait de coco
(69, 31, 0.010),  -- Curry en poudre
(69, 7, 0.010),   -- Huile d'olive
(69, 8, 0.005);   -- Sel fin

-- Plat 70 : Brochettes de légumes grillés
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(70, 15, 0.300),  -- Courgette
(70, 16, 0.200),  -- Poivron rouge
(70, 6, 0.100),   -- Oignon
(70, 7, 0.010),   -- Huile d'olive
(70, 8, 0.005);   -- Sel fin

-- Plat 71 : Burger de haricots rouges
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(71, 36, 0.300),  -- Haricots rouges
(71, 6, 0.100),   -- Oignon
(71, 13, 0.020),  -- Ail
(71, 7, 0.010),   -- Huile d'olive
(71, 8, 0.005),   -- Sel fin
(71, 9, 0.002);   -- Poivre moulu

-- Plat 72 : Gaspacho andalou
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(72, 2, 0.300),   -- Tomate
(72, 3, 0.200),   -- Concombre
(72, 6, 0.100),   -- Oignon
(72, 7, 0.010),   -- Huile d'olive
(72, 8, 0.005),   -- Sel fin
(72, 9, 0.002);   -- Poivre moulu

-- Plat 73 : Gratin de chou-fleur
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(73, 50, 0.400),  -- Chou-fleur
(73, 25, 0.050),  -- Beurre
(73, 8, 0.005),   -- Sel fin
(73, 9, 0.002);   -- Poivre moulu

-- Plat 74 : Tagliatelles aux champignons
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(74, 32, 0.300),  -- Tagliatelles (Pâtes)
(74, 17, 0.300),  -- Champignon de Paris
(74, 6, 0.100),   -- Oignon
(74, 7, 0.010),   -- Huile d'olive
(74, 8, 0.005),   -- Sel fin
(74, 9, 0.002);   -- Poivre moulu

-- Plat 75 : Poêlée de légumes méditerranéens
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(75, 2, 0.250),   -- Tomate
(75, 15, 0.250),  -- Courgette
(75, 16, 0.200),  -- Poivron rouge
(75, 6, 0.100),   -- Oignon
(75, 7, 0.010),   -- Huile d'olive
(75, 8, 0.005);   -- Sel fin

-- Plat 76 : Ragoût de légumes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(76, 2, 0.300),   -- Tomate
(76, 15, 0.250),  -- Courgette
(76, 11, 0.200),  -- Carotte
(76, 6, 0.100),   -- Oignon
(76, 7, 0.010),   -- Huile d'olive
(76, 8, 0.005);   -- Sel fin

-- Plat 77 : Curry d’aubergines
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(77, 47, 0.300),  -- Aubergine
(77, 6, 0.100),   -- Oignon
(77, 13, 0.020),  -- Ail
(77, 31, 0.010),  -- Curry en poudre
(77, 7, 0.010),   -- Huile d'olive
(77, 8, 0.005);   -- Sel fin

-- Plat 78 : Salade de légumes rôtis
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(78, 2, 0.300),   -- Tomate
(78, 15, 0.250),  -- Courgette
(78, 6, 0.100),   -- Oignon
(78, 7, 0.010),   -- Huile d'olive
(78, 8, 0.005);   -- Sel fin

-- Plat 79 : Galettes de quinoa
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(79, 1, 0.300),   -- Quinoa
(79, 6, 0.100),   -- Oignon
(79, 13, 0.020),  -- Ail
(79, 7, 0.010),   -- Huile d'olive
(79, 8, 0.005);   -- Sel fin

-- Plat 80 : Tofu à l’asiatique
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(80, 41, 0.200),  -- Tofu
(80, 42, 0.020),  -- Sauce soja
(80, 43, 0.010),  -- Gingembre frais
(80, 13, 0.020),  -- Ail
(80, 7, 0.010),   -- Huile d'olive
(80, 8, 0.005);   -- Sel fin

-- 3. Pour les Desserts (id_plat 81 à 100)
------------------------

-- Plat 81 : Salade de fruits frais
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(81, 60, 0.300),  -- Fraise
(81, 61, 0.300),  -- Kiwi
(81, 63, 0.300),  -- Orange
(81, 62, 0.300);  -- Pamplemousse

-- Plat 82 : Mousse au chocolat végétalienne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(82, 27, 0.200),  -- Chocolat noir
(82, 26, 0.100),  -- Sucre
(82, 30, 0.200);  -- Lait de coco

-- Plat 83 : Brownies végétaliens
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(83, 22, 0.300),  -- Farine de blé
(83, 26, 0.150),  -- Sucre
(83, 27, 0.200),  -- Chocolat noir
(83, 25, 0.050);  -- Beurre

-- Plat 84 : Tarte aux pommes végétarienne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(84, 87, 0.300),  -- Pomme
(84, 24, 0.200),  -- Lait
(84, 22, 0.200),  -- Farine de blé
(84, 26, 0.100),  -- Sucre
(84, 25, 0.050);  -- Beurre

-- Plat 85 : Crumble aux fruits rouges
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(85, 60, 0.300),  -- Fraise
(85, 64, 0.200),  -- Mûre
(85, 65, 0.200),  -- Framboise
(85, 26, 0.100),  -- Sucre
(85, 22, 0.200);  -- Farine de blé

-- Plat 86 : Gâteau à l'orange
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(86, 63, 0.300),  -- Orange
(86, 26, 0.150),  -- Sucre
(86, 22, 0.200),  -- Farine de blé
(86, 25, 0.050);  -- Beurre

-- Plat 87 : Cheesecake végétalien
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(87, 21, 0.300),  -- Yaourt nature
(87, 26, 0.150),  -- Sucre
(87, 22, 0.200),  -- Farine de blé
(87, 25, 0.050),  -- Beurre
(87, 72, 0.150);  -- Mascarpone végétalien

-- Plat 88 : Panna cotta au lait de coco
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(88, 30, 0.300),  -- Lait de coco
(88, 26, 0.150),  -- Sucre
(88, 57, 0.010),  -- Miso
(88, 70, 0.005);  -- Extrait de citron

-- Plat 89 : Glace à la banane
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(89, 59, 0.400),  -- Banane
(89, 26, 0.100);  -- Sucre

-- Plat 90 : Sorbet à la mangue
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(90, 95, 0.300),  -- Mangue
(90, 26, 0.100);  -- Sucre

-- Plat 91 : Tiramisu végétarien
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(91, 100, 0.300), -- Mascarpone
(91, 22, 0.200),  -- Farine de blé (pour biscuit)
(91, 26, 0.150),  -- Sucre
(91, 8, 0.005);   -- Sel fin

-- Plat 92 : Clafoutis aux cerises
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(92, 71, 0.300),  -- Cerise
(92, 22, 0.200),  -- Farine de blé
(92, 24, 0.200),  -- Lait
(92, 26, 0.150);  -- Sucre

-- Plat 93 : Moelleux au chocolat
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(93, 27, 0.300),  -- Chocolat noir
(93, 26, 0.150),  -- Sucre
(93, 22, 0.200),  -- Farine de blé
(93, 25, 0.050);  -- Beurre

-- Plat 94 : Macarons végétaliens
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(94, 22, 0.200),  -- Farine de blé
(94, 26, 0.150),  -- Sucre
(94, 23, 0.010);  -- Levure chimique

-- Plat 95 : Compote de poires épicée
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(95, 96, 0.300),  -- Poire
(95, 26, 0.150);  -- Sucre

-- Plat 96 : Biscotti aux amandes
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(96, 73, 0.100),  -- Amande
(96, 22, 0.200),  -- Farine de blé
(96, 26, 0.150);  -- Sucre

-- Plat 97 : Flan végétal
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(97, 24, 0.300),  -- Lait
(97, 26, 0.150),  -- Sucre
(97, 23, 0.010);  -- Levure chimique

-- Plat 98 : Salade de fruits exotiques
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(98, 59, 0.200),  -- Banane
(98, 60, 0.200),  -- Fraise
(98, 61, 0.200),  -- Kiwi
(98, 63, 0.200);  -- Orange

-- Plat 99 : Gaufres végétariennes aux fruits
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(99, 22, 0.200),  -- Farine de blé (pour la pâte)
(99, 24, 0.200),  -- Lait
(99, 26, 0.150),  -- Sucre
(99, 60, 0.200);  -- Fraise

-- Plat 100 : Crème brûlée végétalienne
INSERT INTO plat_ingredient (id_plat, id_ingredient, quantite) VALUES
(100, 24, 0.300), -- Lait
(100, 26, 0.150), -- Sucre
(100, 67, 0.005), -- Vanille
(100, 8, 0.005);  -- Sel fin


-- menu
-------

INSERT INTO public.menu (id_menu, date_repas, effectif) VALUES
(1, '2026-02-02', 334),
(2, '2026-02-03', 342),
(3, '2026-02-04', 355),
(4, '2026-02-05', 320),
(5, '2026-02-06', 321),
(6, '2026-02-09', 343),
(7, '2026-02-10', 331),
(8, '2026-02-11', 313),
(9, '2026-02-12', 326),
(10, '2026-02-13', 310),
(11, '2026-02-16', 332),
(12, '2026-02-17', 355),
(13, '2026-02-18', 346),
(14, '2026-02-19', 325),
(15, '2026-02-20', 324),
(16, '2026-02-23', 356),
(17, '2026-02-24', 347),
(18, '2026-02-25', 334),
(19, '2026-02-26', 320),
(20, '2026-02-27', 325),
(21, '2026-03-02', 323),
(22, '2026-03-03', 314),
(23, '2026-03-04', 357),
(24, '2026-03-05', 320),
(25, '2026-03-06', 341),
(26, '2026-03-09', 331),
(27, '2026-03-10', 324),
(28, '2026-03-11', 314),
(29, '2026-03-12', 334),
(30, '2026-03-13', 316),
(31, '2026-03-16', 312),
(32, '2026-03-17', 310),
(33, '2026-03-18', 351),
(34, '2026-03-19', 316),
(35, '2026-03-20', 338),
(36, '2026-03-23', 359),
(37, '2026-03-24', 335),
(38, '2026-03-25', 354),
(39, '2026-03-26', 310),
(40, '2026-03-27', 331),
(41, '2026-03-30', 321),
(42, '2026-03-31', 322),
(43, '2026-04-01', 333),
(44, '2026-04-02', 350),
(45, '2026-04-03', 335),
(46, '2026-04-06', 332),
(47, '2026-04-07', 342),
(48, '2026-04-08', 314),
(49, '2026-04-09', 352),
(50, '2026-04-10', 320),
(51, '2026-04-13', 352),
(52, '2026-04-14', 352),
(53, '2026-04-15', 320),
(54, '2026-04-16', 331),
(55, '2026-04-17', 312),
(56, '2026-04-20', 342),
(57, '2026-04-21', 346),
(58, '2026-04-22', 354),
(59, '2026-04-23', 353),
(60, '2026-04-24', 338),
(61, '2026-04-27', 311),
(62, '2026-04-28', 315),
(63, '2026-04-29', 320),
(64, '2026-04-30', 336),
(65, '2026-05-01', 334),
(66, '2026-05-04', 314),
(67, '2026-05-05', 322),
(68, '2026-05-06', 325),
(69, '2026-05-07', 359),
(70, '2026-05-08', 359),
(71, '2026-05-11', 334),
(72, '2026-05-12', 312),
(73, '2026-05-13', 358),
(74, '2026-05-14', 333),
(75, '2026-05-15', 337),
(76, '2026-05-18', 326),
(77, '2026-05-19', 336),
(78, '2026-05-20', 338),
(79, '2026-05-21', 320),
(80, '2026-05-22', 317),
(81, '2026-05-25', 354),
(82, '2026-05-26', 317),
(83, '2026-05-27', 344),
(84, '2026-05-28', 318),
(85, '2026-05-29', 314),
(86, '2026-06-01', 339),
(87, '2026-06-02', 354),
(88, '2026-06-03', 349);

ALTER TABLE menu       ALTER COLUMN id_menu      RESTART WITH 100;


-- menu_plat
-------

INSERT INTO public.menu_plat (id_menu, id_plat) VALUES
(1, 2),
(1, 78),
(1, 100),
(2, 8),
(2, 79),
(2, 95),
(3, 14),
(3, 36),
(3, 98),
(4, 18),
(4, 33),
(4, 96),
(5, 26),
(5, 70),
(5, 91),
(6, 12),
(6, 62),
(6, 91),
(7, 19),
(7, 32),
(7, 94),
(8, 8),
(8, 32),
(8, 89),
(9, 6),
(9, 72),
(9, 91),
(10, 18),
(10, 32),
(10, 100),
(11, 26),
(11, 65),
(11, 89),
(12, 25),
(12, 54),
(12, 91),
(13, 6),
(13, 56),
(13, 85),
(14, 19),
(14, 32),
(14, 84),
(15, 7),
(15, 31),
(15, 93),
(16, 2),
(16, 52),
(16, 90),
(17, 14),
(17, 67),
(17, 83),
(18, 5),
(18, 54),
(18, 85),
(19, 25),
(19, 67),
(19, 86),
(20, 16),
(20, 37),
(20, 99),
(21, 9),
(21, 48),
(21, 82),
(22, 9),
(22, 64),
(22, 82),
(23, 9),
(23, 74),
(23, 93),
(24, 5),
(24, 64),
(24, 94),
(25, 12),
(25, 72),
(25, 98),
(26, 2),
(26, 79),
(26, 97),
(27, 2),
(27, 75),
(27, 90),
(28, 27),
(28, 76),
(28, 87),
(29, 18),
(29, 52),
(29, 86),
(30, 25),
(30, 66),
(30, 82),
(31, 29),
(31, 68),
(31, 90),
(32, 23),
(32, 33),
(32, 93),
(33, 12),
(33, 72),
(33, 86),
(34, 13),
(34, 43),
(34, 86),
(35, 4),
(35, 32),
(35, 97),
(36, 7),
(36, 77),
(36, 90),
(37, 8),
(37, 51),
(37, 99),
(38, 30),
(38, 36),
(38, 93),
(39, 30),
(39, 70),
(39, 88),
(40, 15),
(40, 34),
(40, 83),
(41, 19),
(41, 33),
(41, 88),
(42, 18),
(42, 59),
(42, 100),
(43, 8),
(43, 63),
(43, 98),
(44, 28),
(44, 40),
(44, 89),
(45, 9),
(45, 58),
(45, 99),
(46, 2),
(46, 67),
(46, 81),
(47, 14),
(47, 41),
(47, 86),
(48, 3),
(48, 79),
(48, 93),
(49, 20),
(49, 32),
(49, 83),
(50, 13),
(50, 35),
(50, 89),
(51, 19),
(51, 54),
(51, 98),
(52, 27),
(52, 65),
(52, 97),
(53, 20),
(53, 61),
(53, 87),
(54, 27),
(54, 68),
(54, 84),
(55, 8),
(55, 79),
(55, 89),
(56, 9),
(56, 62),
(56, 89),
(57, 11),
(57, 60),
(57, 100),
(58, 10),
(58, 78),
(58, 82),
(59, 8),
(59, 45),
(59, 93),
(60, 24),
(60, 31),
(60, 95),
(61, 24),
(61, 74),
(61, 82),
(62, 23),
(62, 63),
(62, 89),
(63, 21),
(63, 80),
(63, 88),
(64, 17),
(64, 62),
(64, 93),
(65, 6),
(65, 77),
(65, 99),
(66, 11),
(66, 33),
(66, 84),
(67, 9),
(67, 54),
(67, 94),
(68, 25),
(68, 42),
(68, 86),
(69, 12),
(69, 77),
(69, 85),
(70, 12),
(70, 70),
(70, 100),
(71, 12),
(71, 68),
(71, 88),
(72, 17),
(72, 61),
(72, 88),
(73, 2),
(73, 43),
(73, 95),
(74, 8),
(74, 63),
(74, 98),
(75, 23),
(75, 46),
(75, 90),
(76, 27),
(76, 36),
(76, 82),
(77, 3),
(77, 54),
(77, 92),
(78, 11),
(78, 48),
(78, 94),
(79, 15),
(79, 57),
(79, 97),
(80, 10),
(80, 34),
(80, 98),
(81, 23),
(81, 33),
(81, 89),
(82, 10),
(82, 65),
(82, 83),
(83, 23),
(83, 32),
(83, 96),
(84, 12),
(84, 74),
(84, 99),
(85, 23),
(85, 35),
(85, 98),
(86, 12),
(86, 79),
(86, 93),
(87, 15),
(87, 61),
(87, 98),
(88, 22),
(88, 49),
(88, 83);

