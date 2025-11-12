<?php
require("../db.php");

function validateID() {
        global $conn;
        if (empty($_GET["id"])) {
        http_response_code(400);
        exit;
    }

    $id = $_GET["id"];

    if (!is_numeric($id)) {
        header("Content-Type: application/json; charset=utf-8");
        http_response_code(400);
        echo json_encode(["message" => "ID is malformed"]);
        exit;
    }

    $id = intval($id, 10);

    $stmt = $conn->prepare("SELECT * FROM primarchs WHERE id = :id");
    $stmt->bindParam(":id", $id, PDO::PARAM_INT);
    $stmt->execute();
    $result = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!is_array($result)) {
        http_response_code(404);
        exit;
    }

    return $id;
}

if ($_SERVER["REQUEST_METHOD"] === "GET" && empty($_GET["id"])) {
    $headers = apache_request_headers();

    if(!isset($headers["Authorization"])) {
        http_response_code(401);
        exit;
    }

    if ($headers["Authorization"] !== "1234") {
        http_response_code(403);
        exit;
    }

    $limit = isset($_GET["limit"]) ? intval($_GET["limit"]) : 10;
    $offset = isset($_GET["offset"]) ? intval($_GET["offset"]) : 0;

    $stmt = $conn->prepare("SELECT COUNT(id) FROM primarchs");
    $stmt->execute();
    $count = $stmt->fetch(PDO::FETCH_ASSOC);

    $stmt = $conn->prepare("SELECT id, name FROM primarchs LIMIT :limit OFFSET :offset");
    $stmt->bindParam(":limit", $limit, PDO::PARAM_INT);
    $stmt->bindParam(":offset", $offset, PDO::PARAM_INT);
    $stmt->execute();
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $nextOffset = $offset + $limit;
    $prevOffset = $offset - $limit;

    $next = "http://localhost/php-db-aflevering/primarchs?offset=$nextOffset&limit=$limit";
    $prev = "http://localhost/php-db-aflevering/primarchs?offset=$prevOffset&limit=$limit";

    for ($i = 0; $i < count($results); $i++) {
        $results[$i]["url"] = "http://localhost/php-db-aflevering/primarchs/?id=" . $results[$i]["id"];
        unset($results[$i]["id"]);
    }

    header("Content-Type: application/json; charset=utf-8");
    $output = [
        "count" => $count["COUNT(id)"], 
        "next" => $nextOffset < $count["COUNT(id)"] ? $next : null,
        "prev" => $offset <= 0 ? null : $prev,
        "results" => $results
    ];
    echo json_encode($output);
}

if ($_SERVER["REQUEST_METHOD"] === "GET" && !empty($_GET["id"])) {
    $id =validateID();

    $stmt = $conn->prepare("SELECT * FROM primarchs WHERE id = :id");
    $stmt->bindParam(":id", $id, PDO::PARAM_INT);
    $stmt->execute();

    $result = $stmt->fetch(PDO::FETCH_ASSOC);

    header("Content-Type: application/json; charset=utf-8");
    echo json_encode($result);
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $number = $_POST["number"];
    $name = $_POST["name"];
    $title = $_POST["title"];
    $height = $_POST["height"];
    $legion = $_POST["legion"];
    $description = $_POST["description"];

    $stmt = $conn->prepare("INSERT INTO primarchs (`number`, `name`, `title`, `height_in_cm`, `legion`, `description`) 
                            VALUES(:number, :name, :title, :height, :legion, :description)");


    $stmt->bindParam(":number", $number, PDO::PARAM_INT);
    $stmt->bindParam(":name", $name);
    $stmt->bindParam(":title", $title);
    $stmt->bindParam(":height", $height, PDO::PARAM_INT);
    $stmt->bindParam(":legion", $legion);
    $stmt->bindParam(":description", $description);
    
    $stmt->execute();
    http_response_code(201);
}

if ($_SERVER["REQUEST_METHOD"] === "PUT") {
    $id = validateID();

    parse_str(file_get_contents("php://input"), $body);

    if (empty($body["number"])) {
        echo json_encode(["message" => "Number is required"]);
        http_response_code(400);
        exit;
    }
    if (empty($body["name"])) {
        echo json_encode(["message" => "Name is required"]);
        http_response_code(400);
        exit;
    }
    if (empty($body["title"])) {
        echo json_encode(["message" => "Title is required"]);
        http_response_code(400);
        exit;
    }
    if (empty($body["height"])) {
        echo json_encode(["message" => "Height is required"]);
        http_response_code(400);
        exit;
    }
    if (empty($body["legion"])) {
        echo json_encode(["message" => "Legion is required"]);
        http_response_code(400);
        exit;
    }
    if (empty($body["description"])) {
        echo json_encode(["message" => "Description is required"]);
        http_response_code(400);
        exit;
    }

    $stmt = $conn->prepare("UPDATE primarchs SET 
        `number` = :number, 
        `name` = :name, 
        `title` = :title, 
        `height_in_cm` = :height, 
        `legion` = :legion, 
        `description` = :description 
    WHERE id = :id");

    $stmt->bindParam(":number", $body["number"], PDO::PARAM_INT);
    $stmt->bindParam(":name", $body["name"]);
    $stmt->bindParam(":title", $body["title"]);
    $stmt->bindParam(":height", $body["height"], PDO::PARAM_INT);
    $stmt->bindParam(":legion", $body["legion"]);
    $stmt->bindParam(":description", $body["description"]);
    $stmt->bindParam(":id", $id, PDO::PARAM_INT);

    $stmt->execute();

    $stmt = $conn->prepare("SELECT * FROM primarchs WHERE id = :id");
    $stmt->bindParam(":id", $id, PDO::PARAM_INT);
    $stmt->execute();

    header("Content-Type: application/json; charset=utf-8");
    http_response_code(200);
    echo json_encode($stmt->fetch(PDO::FETCH_ASSOC));
}

if ($_SERVER["REQUEST_METHOD"] === "DELETE") {
    if (empty($_GET["id"])) {
        http_response_code(400);
        die("id needed");
    }

    $id = $_GET["id"];

    $stmt = $conn->prepare("DELETE FROM primarchs WHERE id = :id");
    $stmt->bindParam(":id", $id, PDO::PARAM_INT);

    $stmt->execute();
    http_response_code(204);
}