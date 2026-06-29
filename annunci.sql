CREATE TABLE `utenti` (
  `id_utenti` integer,
  `nome` varchar(255),
  `cognome` varchar(255),
  `email` varchar(255),
  `password` varchar(255),
  `data_di_nascita` datetime,
  `ruolo` enum
);

CREATE TABLE `annuncio` (
  `id_annuncio` integer,
  `titolo` varchar(255),
  `descrizione` text,
  `id_categoria` integer,
  `id_utente` integer,
  `id_revisore` integer,
  `data_di_inserimento` datetime,
  `accettato` bool,
  `rifiutato` bool
);

CREATE TABLE `categoria` (
  `id_categoria` integer,
  `nome` varchar(255)
);

ALTER TABLE `utenti` ADD FOREIGN KEY (`id_utenti`) REFERENCES `annuncio` (`id_utente`);

ALTER TABLE `utenti` ADD FOREIGN KEY (`id_utenti`) REFERENCES `annuncio` (`id_revisore`);

ALTER TABLE `categoria` ADD FOREIGN KEY (`id_categoria`) REFERENCES `annuncio` (`id_categoria`);
