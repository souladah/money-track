
<?php
// configurer muysli pour detecter les erreur 1 de mysql et 2 transform les erreur en except
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$host = 'db';
$dbname = getenv('MYSQL_DATABASE');
$username = 'root';
$password = getenv('MYSQL_ROOT_PASSWORD');


try {
    $conn = new mysqli($host, $username, $password, $dbname);
    $conn->set_charset("utf8mb4");// encodage 


} catch (mysqli_sql_exception $e) {

    die("Erreur de connexion à la base de données.".$e);

}
