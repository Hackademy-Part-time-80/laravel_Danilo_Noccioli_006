Nel primo esercizio ho collegato la pagina centrale che è ordini aggiungendo un'altra tabella dettagli_ordini dove ho messo tutti i dettagli aggiuntivi del ordine che farebbe un utente, ed ho fatto questo collegamento:

Tabella `dettagli_ordini` ----> (`id_dettagli`) ----> `ordini` (`id_ordini`)

Tabella `utenti` ----> (`id_utenti`) ----> `ordini` (`identificativo_utente`)

Tabella `libri` ---->. (`id_libri`) ----> `ordini` (`identificativo_libro`)

Tabella``dettagli_ordini` ----> (`data_spadizione`) ----> `ordini` (`data_ordine`)

Tabella `pagamento` ----> (`id_pagamento`) ----> `ordini` (`pagamento`)

Tabella `indirizzo` ----> (`id_indirizzo`) ----> `ordini` (`indirizzo_spedizione`)

Tabella `indirizzo`  ---->  (`id_indirizzo`) ----> `utenti` (`domicilio`)

Tabella `autore`  ---->  (`id_autore`) ----> `libri` (`autore`)

Tabella `redattori`  ---->  (`id_redattori`) ----> `autore` (`editor_id`)


Nel secondo esercizio la pagine centrale che era utenti ed ho fatto questo collegamento:

Tabella `post` ----> (`identificativo_utente`) ----> `utenti` (`id_utenti`)

Tabella `like` ----> (`identificativo_post`) ----> `post` (`id_post`)

Tabella `like` ----> (`identificativo_utente`) ----> `utenti` (`id_utenti`)


Nel tezo esercizio la tabella centrale è annunci, aggiugendo un id_revisore con la stessa tabella madre, però con un ruolo diverso ed ho fatto questo collegamento:

Tabella `utenti` ----> (`id_utenti`) ----> `annuncio` (`id_utente`)

Tabella `utenti` ----> (`id_utenti`) ----> `annuncio` (`id_revisore`)

Tabella `categoria` ----> (`id_categoria`) ----> `annuncio` (`id_categoria`)