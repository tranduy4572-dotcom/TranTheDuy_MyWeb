<?php
require_once __DIR__ . "/../config/databasePDO.php";
require_once __DIR__ . "/../models/Products.php";

class ProductDAO
{
    private PDO $conn;

    public function __construct(?PDO $conn = null)
    {
        $this->conn = $conn ?? DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM products ORDER BY id DESC");
        return array_map(fn (array $row): Product => $this->hydrate($row), $stmt->fetchAll(PDO::FETCH_ASSOC));
    }

    public function getById(int $id): ?Product
    {
        $stmt = $this->conn->prepare("SELECT * FROM products WHERE id = :id LIMIT 1");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row === false ? null : $this->hydrate($row);
    }

    public function insert(Product $product): bool
    {
        $sql = "INSERT INTO products
                    (category_id, brand_id, sku, name, slug, price, sale_price, quantity,
                     image, description, is_featured, status)
                VALUES
                    (:category_id, :brand_id, :sku, :name, :slug, :price, :sale_price, :quantity,
                     :image, :description, :is_featured, :status)";
        $stmt = $this->conn->prepare($sql);
        $saved = $stmt->execute($this->values($product));

        if ($saved) {
            $product->id = (int) $this->conn->lastInsertId();
        }
        return $saved;
    }

    public function update(Product $product): bool
    {
        if ($product->id === null) {
            return false;
        }

        $sql = "UPDATE products
                SET category_id = :category_id, brand_id = :brand_id, sku = :sku,
                    name = :name, slug = :slug, price = :price, sale_price = :sale_price,
                    quantity = :quantity, image = :image, description = :description,
                    is_featured = :is_featured, status = :status
                WHERE id = :id";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute($this->values($product) + ["id" => $product->id]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM products WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }

    private function values(Product $product): array
    {
        return [
            "category_id" => $product->categoryId,
            "brand_id" => $product->brandId,
            "sku" => $product->sku,
            "name" => $product->name,
            "slug" => $product->slug,
            "price" => $product->price,
            "sale_price" => $product->salePrice,
            "quantity" => $product->quantity,
            "image" => $product->image,
            "description" => $product->description,
            "is_featured" => $product->isFeatured,
            "status" => $product->status,
        ];
    }

    private function hydrate(array $row): Product
    {
        $product = new Product((int) $row["category_id"], $row["name"]);
        $product->id = (int) $row["id"];
        $product->brandId = $row["brand_id"] === null ? null : (int) $row["brand_id"];
        $product->sku = $row["sku"];
        $product->slug = $row["slug"];
        $product->price = (float) $row["price"];
        $product->salePrice = $row["sale_price"] === null ? null : (float) $row["sale_price"];
        $product->quantity = (int) $row["quantity"];
        $product->image = $row["image"];
        $product->description = $row["description"];
        $product->isFeatured = (int) $row["is_featured"];
        $product->status = (int) $row["status"];
        $product->createdAt = $row["created_at"];
        $product->updatedAt = $row["updated_at"];
        return $product;
    }
}
