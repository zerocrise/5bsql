<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

// Configurazione database
$host = 'localhost';
$username = 'root';
$password = '';
$default_database = 'studenti'; // Database di default se non specificato

// Parole chiave vietate
$forbiddenKeywords = [
    'INSERT', 'UPDATE', 'DELETE', 'DROP', 'CREATE', 'ALTER',
    'TRUNCATE', 'REPLACE', 'GRANT', 'REVOKE', 'EXEC', 'EXECUTE',
    'MERGE', 'UPSERT', 'CALL',  'SET', 'USE'
];

function validateQuery($query) {
    global $forbiddenKeywords;

    $upperQuery = strtoupper(trim($query));

    // Controlla parole chiave vietate
    foreach ($forbiddenKeywords as $keyword) {
        if (strpos($upperQuery, $keyword) !== false) {
            return [
                'valid' => false,
                'message' => "Operazione '$keyword' non consentita. Solo query SELECT sono permesse."
            ];
        }
    }

    // Controlla che sia una query consentita
    $allowedStarts = ['SELECT', 'SHOW', 'DESCRIBE', 'DESC', 'EXPLAIN'];
    $isAllowed = false;

    foreach ($allowedStarts as $start) {
        if (strpos($upperQuery, $start) === 0) {
            $isAllowed = true;
            break;
        }
    }

    if (!$isAllowed) {
        return [
            'valid' => false,
            'message' => 'Solo query SELECT, SHOW, DESCRIBE ed EXPLAIN sono consentite.'
        ];
    }

    return ['valid' => true, 'message' => 'Query valida'];
}

function connectToDatabase($database = null) {
    global $host, $username, $password, $default_database;

    // Usa il database specificato o quello di default
    $dbName = $database ? $database : $default_database;

    try {
        $pdo = new PDO("mysql:host=$host;dbname=$dbName;charset=utf8", $username, $password);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return ['success' => true, 'connection' => $pdo, 'database' => $dbName];
    } catch (PDOException $e) {
        return ['success' => false, 'error' => $e->getMessage(), 'database' => $dbName];
    }
}

function validateDatabaseName($dbName) {
    // Controlla che il nome del database contenga solo caratteri alfanumerici e underscore
    if (!preg_match('/^[a-zA-Z0-9_]+$/', $dbName)) {
        return false;
    }

    // Evita nomi di database di sistema MySQL
    $systemDatabases = ['information_schema', 'mysql', 'performance_schema', 'sys'];
    if (in_array(strtolower($dbName), $systemDatabases)) {
        return false;
    }

    return true;
}

// Gestione delle richieste
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    $action = $input['action'] ?? '';
    $database = $input['database'] ?? null;

    // Valida il nome del database se fornito
    if ($database && !validateDatabaseName($database)) {
        echo json_encode([
            'success' => false,
            'error' => 'Nome database non valido. Usa solo lettere, numeri e underscore.'
        ]);
        exit;
    }

    if ($action === 'test_connection') {
        $connectionResult = connectToDatabase($database);

        if ($connectionResult['success']) {
            echo json_encode([
                'success' => true,
                'message' => 'Connessione al database riuscita',
                'database' => $connectionResult['database']
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'error' => 'Impossibile connettersi al database: ' . $connectionResult['error'],
                'database' => $connectionResult['database']
            ]);
        }
    } elseif ($action === 'execute_query') {
        $query = $input['query'] ?? '';

        if (empty($query)) {
            echo json_encode([
                'success' => false,
                'error' => 'Query vuota'
            ]);
            exit;
        }

        // Valida la query
        $validation = validateQuery($query);
        if (!$validation['valid']) {
            echo json_encode([
                'success' => false,
                'error' => $validation['message']
            ]);
            exit;
        }

        // Connetti al database
        $connectionResult = connectToDatabase($database);
        if (!$connectionResult['success']) {
            echo json_encode([
                'success' => false,
                'error' => 'Impossibile connettersi al database: ' . $connectionResult['error'],
                'database' => $connectionResult['database']
            ]);
            exit;
        }

        $pdo = $connectionResult['connection'];
        $dbName = $connectionResult['database'];

        try {
            $stmt = $pdo->prepare($query);
            $stmt->execute();

            $results = $stmt->fetchAll(PDO::FETCH_ASSOC);

            echo json_encode([
                'success' => true,
                'data' => $results,
                'rows_affected' => $stmt->rowCount(),
                'database' => $dbName
            ]);
        } catch (PDOException $e) {
            echo json_encode([
                'success' => false,
                'error' => $e->getMessage(),
                'database' => $dbName
            ]);
        }
    } else {
        echo json_encode([
            'success' => false,
            'error' => 'Azione non riconosciuta'
        ]);
    }
} else {
    echo json_encode([
        'success' => false,
        'error' => 'Metodo non supportato'
    ]);
}
?>
