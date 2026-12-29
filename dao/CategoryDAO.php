<?php
require_once __DIR__ . "/../config/databasePDO.php";
require_once __DIR__ . "/../models/Category.php";

class CategoryDAO
{
    private PDO $conn;

    public function __construct(?PDO $conn = null)
    {
        $this->conn = $conn ?? DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM categories ORDER BY id DESC");
        return array_map(fn (array $row): Category => $this->hydrate($row), $stmt->fetchAll(PDO::FETCH_ASSOC));
    }

    public function getById(int $id): ?Category
    {
        $stmt = $this->conn->prepare("SELECT * FROM categories WHERE id = :id LIMIT 1");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row === false ? null : $this->hydrate($row);
    }

    public function insert(Category $category): bool
    {
        $sql = "INSERT INTO categories (name, slug, description, image, status)
                VALUES (:name, :slug, :description, :image, :status)";
        $stmt = $this->conn->prepare($sql);
        $saved = $stmt->execute([
            "name" => $category->name,
            "slug" => $category->slug,
            "description" => $category->description,
            "image" => $category->image,
            "status" => $category->status,
        ]);

        if ($saved) {
            $category->id = (int) $this->conn->lastInsertId();
        }
        return $saved;
    }

    public function update(Category $category): bool
    {
        if ($category->id === null) {
            return false;
        }

        $sql = "UPDATE categories
                SET name = :name, slug = :slug, description = :description,
                    image = :image, status = :status
                WHERE id = :id";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            "id" => $category->id,
            "name" => $category->name,
            "slug" => $category->slug,
            "description" => $category->description,
            "image" => $category->image,
            "status" => $category->status,
        ]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM categories WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }

    private function hydrate(array $row): Category
    {
        $category = new Category($row["name"]);
        $category->id = (int) $row["id"];
        $category->slug = $row["slug"];
        $category->description = $row["description"];
        $category->image = $row["image"];
        $category->status = (int) $row["status"];
        $category->createdAt = $row["created_at"];
        $category->updatedAt = $row["updated_at"];
        return $category;
    }
}
