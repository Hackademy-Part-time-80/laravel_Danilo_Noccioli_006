CREATE TABLE `utenti` (
  `id_utenti` integer,
  `name` varchar(255),
  `surname` varchar(255),
  `email` varchar(255),
  `password` varchar(255),
  `data_di_nascita` datetime,
  `domicilio` integer,
  `numero_di_telefono` integer
);

CREATE TABLE `libri` (
  `id_libri` integer,
  `titolo` varchar(255),
  `autore` integer,
  `anno_di_pubblicazione` integer,
  `quantita_in_magazzino` integer
);

CREATE TABLE `ordini` (
  `id_ordini` integer,
  `identificativo_utente` integer,
  `identificativo_libro` integer,
  `data_ordine` datetime,
  `pagamento` bool,
  `indirizzo_spedizione` integer
);

CREATE TABLE `autore` (
  `id_autore` integer,
  `name` varchar(255),
  `surname` varchar(255),
  `editor_id` integer
);

CREATE TABLE `redattori` (
  `id_redattori` integer,
  `name` varchar(255),
  `città` varchar(255)
);

CREATE TABLE `indirizzo` (
  `id_indirizzo` integer,
  `citta` varchar(255),
  `paese` varchar(255),
  `cap` integer
);

CREATE TABLE `pagamento` (
  `id_pagamento` integer,
  `pagato` varchar(255),
  `in_attesa` varchar(255),
  `nessun_pagamento` varchar(255),
  `rimborsato` varchar(255)
);

CREATE TABLE `dettagli_ordini` (
  `id_dettagli` integer,
  `id_ordini` varchar(255),
  `id_libro` varchar(255),
  `quantita` varchar(255),
  `prezzo_unitario` varchar(255),
  `data_spadizione` varchar(255)
);

ALTER TABLE `dettagli_ordini` ADD FOREIGN KEY (`id_dettagli`) REFERENCES `ordini` (`id_ordini`);

ALTER TABLE `utenti` ADD FOREIGN KEY (`id_utenti`) REFERENCES `ordini` (`identificativo_utente`);

ALTER TABLE `libri` ADD FOREIGN KEY (`id_libri`) REFERENCES `ordini` (`identificativo_libro`);

ALTER TABLE `dettagli_ordini` ADD FOREIGN KEY (`data_spadizione`) REFERENCES `ordini` (`data_ordine`);

ALTER TABLE `pagamento` ADD FOREIGN KEY (`id_pagamento`) REFERENCES `ordini` (`pagamento`);

ALTER TABLE `indirizzo` ADD FOREIGN KEY (`id_indirizzo`) REFERENCES `ordini` (`indirizzo_spedizione`);

ALTER TABLE `indirizzo` ADD FOREIGN KEY (`id_indirizzo`) REFERENCES `utenti` (`domicilio`);

ALTER TABLE `autore` ADD FOREIGN KEY (`id_autore`) REFERENCES `libri` (`autore`);

ALTER TABLE `redattori` ADD FOREIGN KEY (`id_redattori`) REFERENCES `autore` (`editor_id`);
