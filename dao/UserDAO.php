<?php
require_once __DIR__ . "/../config/databasePDO.php";
require_once __DIR__ . "/../models/Users.php";

class UserDAO
{
    private PDO $conn;

    public function __construct(?PDO $conn = null)
    {
        $this->conn = $conn ?? DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query(
            "SELECT id, fullname, username, email, password_hash, phone, address, avatar,
                    role, status, created_at, updated_at
             FROM users ORDER BY id DESC"
        );
        return array_map(fn (array $row): User => $this->hydrate($row), $stmt->fetchAll(PDO::FETCH_ASSOC));
    }

    public function getById(int $id): ?User
    {
        $stmt = $this->conn->prepare("SELECT * FROM users WHERE id = :id LIMIT 1");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row === false ? null : $this->hydrate($row);
    }

    /**
     * Inserts a user. The User constructor's fourth argument can be either a
     * plain password or a password_hash() result; plain passwords are hashed here.
     */
    public function insert(User $user): bool
    {
        $sql = "INSERT INTO users
                    (fullname, username, email, password_hash, phone, address, avatar, role, status)
                VALUES
                    (:fullname, :username, :email, :password_hash, :phone, :address, :avatar, :role, :status)";
        $stmt = $this->conn->prepare($sql);
        $saved = $stmt->execute([
            "fullname" => $user->fullname,
            "username" => $user->username,
            "email" => $user->email,
            "password_hash" => $this->ensurePasswordHash($user->passwordHash),
            "phone" => $user->phone,
            "address" => $user->address,
            "avatar" => $user->avatar,
            "role" => $user->role,
            "status" => $user->status,
        ]);

        if ($saved) {
            $user->id = (int) $this->conn->lastInsertId();
            $user->passwordHash = $this->ensurePasswordHash($user->passwordHash);
        }
        return $saved;
    }

    public function update(User $user): bool
    {
        if ($user->id === null) {
            return false;
        }

        $sql = "UPDATE users
                SET fullname = :fullname, username = :username, email = :email,
                    phone = :phone, address = :address, avatar = :avatar,
                    role = :role, status = :status
                WHERE id = :id";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            "id" => $user->id,
            "fullname" => $user->fullname,
            "username" => $user->username,
            "email" => $user->email,
            "phone" => $user->phone,
            "address" => $user->address,
            "avatar" => $user->avatar,
            "role" => $user->role,
            "status" => $user->status,
        ]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM users WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }

    private function ensurePasswordHash(string $passwordOrHash): string
    {
        $info = password_get_info($passwordOrHash);
        return $info["algo"] !== null
            ? $passwordOrHash
            : password_hash($passwordOrHash, PASSWORD_DEFAULT);
    }

    private function hydrate(array $row): User
    {
        $user = new User($row["fullname"], $row["username"], $row["email"], $row["password_hash"]);
        $user->id = (int) $row["id"];
        $user->phone = $row["phone"];
        $user->address = $row["address"];
        $user->avatar = $row["avatar"];
        $user->role = $row["role"];
        $user->status = (int) $row["status"];
        $user->createdAt = $row["created_at"];
        $user->updatedAt = $row["updated_at"];
        return $user;
    }
}
