CREATE TABLE `utenti` (
  `id_utenti` integer,
  `nome_utente` varchar(255),
  `email` varchar(255),
  `password` varchar(255),
  `foto_profilo` varchar(255)
);

CREATE TABLE `post` (
  `id_post` integer,
  `contenuto_post` text,
  `data_pubblicazione` datetime,
  `identificativo_utente` integer
);

CREATE TABLE `like` (
  `id_utente` integer,
  `identificativo_utente` integer,
  `identificativo_post` integer,
  `data_like` datetime
);

ALTER TABLE `post` ADD FOREIGN KEY (`identificativo_utente`) REFERENCES `utenti` (`id_utenti`);

ALTER TABLE `like` ADD FOREIGN KEY (`identificativo_post`) REFERENCES `post` (`id_post`);

ALTER TABLE `like` ADD FOREIGN KEY (`identificativo_utente`) REFERENCES `utenti` (`id_utenti`);
