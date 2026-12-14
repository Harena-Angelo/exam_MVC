<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

session_start();
require _DIR_ . '/../vendor/autoload.php';

$config = require _DIR_ . '/../app/config/config.php';

Flight::register('db', PDO::class,
    [$config['db_dsn'], $config['db_user'], $config['db_pass']],
    function (PDO $pdo) {
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    }
);

Flight::set('flight.views.path', $config['views_path']);

require _DIR_ . '/../app/config/routes.php';

Flight::start();
