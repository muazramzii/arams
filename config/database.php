<?php
// ============================================================
//  ARAMS — Database Configuration
//  Universiti Tun Hussein Onn Malaysia (UTHM)
// ============================================================

// XAMPP defaults. The live server overrides them with a file that is never
// committed, because this repo and the web root must not hold the password.
$dbConfig = ['host' => 'localhost', 'user' => 'root', 'pass' => '', 'name' => 'arams_uthm'];
foreach ([
    dirname(__DIR__, 2) . '/arams-database.php',  // live: beside public_html, not inside it
    __DIR__ . '/database.local.php',              // local override, git-ignored
] as $dbConfigFile) {
    if (@is_file($dbConfigFile)) {               // @: open_basedir may forbid the parent folder
        $dbConfig = array_merge($dbConfig, require $dbConfigFile);
        break;
    }
}

define('DB_HOST',     $dbConfig['host']);
define('DB_USER',     $dbConfig['user']);
define('DB_PASS',     $dbConfig['pass']);
define('DB_NAME',     $dbConfig['name']);
define('DB_CHARSET',  'utf8mb4');

function getDB(): PDO {
    static $pdo = null;
    if ($pdo === null) {
        $dsn = "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=" . DB_CHARSET;
        $options = [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ];
        try {
            $pdo = new PDO($dsn, DB_USER, DB_PASS, $options);
        } catch (PDOException $e) {
            die(json_encode(['success' => false, 'message' => 'Database connection failed: ' . $e->getMessage()]));
        }
    }
    return $pdo;
}
