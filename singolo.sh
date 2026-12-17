# Controllo se è stato inserito un utente
if [ $# -ne 1 ]; then
    echo "Devi inserire un solo utente"
    exit 1
fi

# Salvo il nome dell'utente
utente=$1

# Creo la cartella www
mkdir -p www

# Creo la cartella dell'utente
mkdir www/$utente

# Controllo se la cartella è stata creata
if [ $? -ne 0 ]; then
    echo "Errore: la cartella esiste già"
    echo "Codice errore: 1"
    exit 1
fi

# Copio il file favicon
cp favicon.ico www/$utente/

# Imposto i permessi
chmod 666 www/$utente/favicon.ico
chmod 444 www/$utente/favicon.ico
chmod 755 www/$utente

echo "Utente creato correttamente"
