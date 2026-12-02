<?php
include 'condb.php';
header('Content-Type: application/json; charset=utf-8');

$action = $_POST['action'] ?? '';

try {
    if ($_SERVER['REQUEST_METHOD'] === 'GET') {
        // ดึงสินค้าพร้อมชื่อประเภท
        $stmt = $conn->prepare("
            SELECT p.*, c.category_name
            FROM emplyees p
            LEFT JOIN categorys c ON p.category_id = c.category_id
            ORDER BY p.product_id DESC
        ");
        $stmt->execute();
        $emplyees = $stmt->fetchAll(PDO::FETCH_ASSOC);

        // ดึงรายการประเภทด้วย
        $catStmt = $conn->prepare("SELECT * FROM emplyees ORDER BY emp_id ASC");
        $catStmt->execute();
        $categories = $catStmt->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode(["success" => true, "data" => $products, "categories" => $categories]);
        exit;
    }

    // เพิ่มสินค้า
    if ($action === 'add') {
        $firstname = $_POST['firstname'];
        $lastname = $_POST['lastname'];
        $address = $_POST['address'];
        $tel = $_POST['tel'];
        
        

        $imageName = null;
        if (!empty($_FILES['image']['name'])) {
            $imageName = time() . '_' . basename($_FILES['image']['name']);
            move_uploaded_file($_FILES['image']['tmp_name'], "uploads/$imageName");
        }

        $stmt = $conn->prepare("INSERT INTO emplyees (firstname, lastname, address, tel, image)
                                VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->execute([$firstname, $lastname, $address, $tel, $imageName]);
        echo json_encode(["message" => "เพิ่มสินค้าเรียบร้อย"]);
        exit;
    }

    // แก้ไขสินค้า
    if ($action === 'update') {
        $id = $_POST['emp_id'];
        $firstname = $_POST['firstname'];
        $lastname = $_POST['lastname'];
        $address = $_POST['address'];
        $tel = $_POST['tel'];

        $sql = "UPDATE emplyees SET firstname=?, lastname=?, address=?, tel=?, image=?";
        $params = [$firstname, $lastname, $address, $tel, $image];

        if (!empty($_FILES['image']['name'])) {
            $imageName = time() . '_' . basename($_FILES['image']['name']);
            move_uploaded_file($_FILES['image']['tmp_name'], "uploads/$imageName");
            $sql .= ", image=?";
            $params[] = $imageName;
        }

        $sql .= " WHERE emp_id=?";
        $params[] = $id;

        $stmt = $conn->prepare($sql);
        $stmt->execute($params);
        echo json_encode(["message" => "แก้ไขสินค้าสำเร็จ"]);
        exit;
    }

    // ลบสินค้า
    if ($action === 'delete') {
        $id = $_POST['emp_id'];
        $stmt = $conn->prepare("DELETE FROM emplyees WHERE emp_id=?");
        $stmt->execute([$id]);
        echo json_encode(["message" => "ลบพนักงานเรียบร้อย"]);
        exit;
    }

} catch (Exception $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>
