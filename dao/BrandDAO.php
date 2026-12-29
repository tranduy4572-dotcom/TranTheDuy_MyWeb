<?php
require_once __DIR__ . "/../config/databasePDO.php";
require_once __DIR__ . "/../models/Brands.php";

class BrandDAO
{
    private PDO $conn;

    public function __construct(?PDO $conn = null)
    {
        $this->conn = $conn ?? DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM brands ORDER BY id DESC");
        return array_map(fn (array $row): Brand => $this->hydrate($row), $stmt->fetchAll(PDO::FETCH_ASSOC));
    }

    public function getById(int $id): ?Brand
    {
        $stmt = $this->conn->prepare("SELECT * FROM brands WHERE id = :id LIMIT 1");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row === false ? null : $this->hydrate($row);
    }

    public function insert(Brand $brand): bool
    {
        $sql = "INSERT INTO brands (name, slug, description, image, status)
                VALUES (:name, :slug, :description, :image, :status)";
        $stmt = $this->conn->prepare($sql);
        $saved = $stmt->execute([
            "name" => $brand->name,
            "slug" => $brand->slug,
            "description" => $brand->description,
            "image" => $brand->image,
            "status" => $brand->status,
        ]);

        if ($saved) {
            $brand->id = (int) $this->conn->lastInsertId();
        }
        return $saved;
    }

    public function update(Brand $brand): bool
    {
        if ($brand->id === null) {
            return false;
        }

        $sql = "UPDATE brands
                SET name = :name, slug = :slug, description = :description,
                    image = :image, status = :status
                WHERE id = :id";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            "id" => $brand->id,
            "name" => $brand->name,
            "slug" => $brand->slug,
            "description" => $brand->description,
            "image" => $brand->image,
            "status" => $brand->status,
        ]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM brands WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }

    private function hydrate(array $row): Brand
    {
        $brand = new Brand($row["name"]);
        $brand->id = (int) $row["id"];
        $brand->slug = $row["slug"];
        $brand->description = $row["description"];
        $brand->image = $row["image"];
        $brand->status = (int) $row["status"];
        $brand->createdAt = $row["created_at"];
        $brand->updatedAt = $row["updated_at"];
        return $brand;
    }
}
