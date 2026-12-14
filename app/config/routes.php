<?php

Flight::route('GET /test-db', function () {
    try {
        $db = Flight::db();
        echo "Connexion PDO réussie !";
    } catch (Throwable $e) {
        echo "Erreur : " . $e->getMessage();
    }
});