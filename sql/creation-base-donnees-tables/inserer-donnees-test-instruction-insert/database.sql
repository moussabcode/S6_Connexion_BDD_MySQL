CREATE DATABASE IF NOT EXISTS blog_n1 DEFAULT CHARACTER SET utf8mb6 COLLATE utf8mb4_general_ci;
use blog_n1;

CREATE TABLE IF NOT EXISTS utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARchar(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,

);
CREATE TABLE IF NOT EXISTS auteurs (
    id int AUTO_increment PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    image_profil VARCHAR(255) DEFAULT NULL
);
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  libelle VARCHAR(50) NOT NULL,
  couleur VARCHAR(20) NOT NULL DEFAULT 'bleu'
);
CREATE TABLE IF NOT EXISTS articles (
  id int AUTO_INCREMENT PRIMARY KEY,
  titre VARCHAR(255) NOT NULL,
  contenu TEXT NOT NULL,
  image VARCHAR(255) DEFAULT NULL,
  date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  categorie_id INT NOT NULL,
  auteur_id INT NOT NULL,
  CONSTRAINT fk_article_categorie FOREIGN KEY (categorie_id) REFERENCES categorie(id) ON DELETE CASCADE,
  CONSTRAINT fk_article_auteur FOREIGN KEY (auteur_id) REFERENCES auteur(id) ON DELETE CASCADE,
);

insert INTO utilisateurs (nom,prenom,email,mot_de_passe) VALUE
('Admin','super','admin@blog.local','fgimFPjîoJOJ');
INSERT INTO categories (libelle, couleur) VALUES
('Développement', 'bleu'),
('UI / UX', 'rose'),
('Management', 'vert');

INSERT INTO auteurs (nom, prenom, image_profil) VALUES
('Ali', 'Madani', 'author.jpg');

INSERT INTO articles (titre, contenu, image, date_creation, categorie_id, auteur_id) VALUES
('Le métier de développeur et ses principales missions', 'Le développeur crée des applications...', 'article-example.png', '2026-02-14 10:00:00', 1, 1),
('Design UI/UX : Les bases pour commencer', 'L’expérience utilisateur est primordiale...', 'article-example.png', '2026-02-15 14:30:00', 2, 1);