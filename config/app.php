<?php
if (!defined("PROJECT_ROOT")) {
    define("PROJECT_ROOT", dirname(__DIR__));
}

$scriptPath = str_replace("\\", "/", $_SERVER["SCRIPT_NAME"] ?? "");
$projectFolder = "/" . basename(PROJECT_ROOT);
$projectPosition = strrpos($scriptPath, $projectFolder);

if ($projectPosition === false) {
    $basePath = rtrim(dirname($scriptPath), "/.");
} else {
    $basePath = substr($scriptPath, 0, $projectPosition + strlen($projectFolder));
}

if (!defined("BASE_URL")) {
    define("BASE_URL", rtrim($basePath, "/"));
}
