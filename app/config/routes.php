<?php 
Flight::route('GET /test-db', function () {
    $n = Flight::db()->query('SELECT COUNT(*) AS n FROM moto')->fetch()['n'];
    echo "Connexion OK : $n moto(s) dans la base";
});