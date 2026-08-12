const express = require("express");
const mysql = require("mysql2/promise");

const app = express();

app.use(express.json());

const PORT = 5000;

// MySQL connection pool
const db = mysql.createPool({
  host: "foodexpress-mysql",
  port: 3306,
  user: "root",
  password: "redhat",
  database: "fooddelivery",
  waitForConnections: true,
  connectionLimit: 10
});

// Health check
app.get("/health", (req, res) => {
  res.json({
    status: "UP",
    service: "food-delivery-backend"
  });
});

// Get restaurants
app.get("/api/restaurants", async (req, res) => {
  try {
    const [restaurants] = await db.query(
      "SELECT * FROM restaurants"
    );

    res.json(restaurants);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      error: "Failed to fetch restaurants"
    });
  }
});

// Get menu for a restaurant
app.get("/api/restaurants/:id/menu", async (req, res) => {
  try {
    const restaurantId = req.params.id;

    const [menu] = await db.query(
      "SELECT * FROM menu_items WHERE restaurant_id = ?",
      [restaurantId]
    );

    res.json(menu);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      error: "Failed to fetch menu"
    });
  }
});

// Place an order
app.post("/api/orders", async (req, res) => {
  const { items } = req.body;

  if (!items || items.length === 0) {
    return res.status(400).json({
      error: "Cart is empty"
    });
  }

  const connection = await db.getConnection();

  try {
    await connection.beginTransaction();

    let totalAmount = 0;

    // Calculate total from database prices
    for (const item of items) {
      const [rows] = await connection.query(
        "SELECT price FROM menu_items WHERE id = ?",
        [item.id]
      );

      if (rows.length === 0) {
        throw new Error(`Menu item ${item.id} not found`);
      }

      totalAmount += Number(rows[0].price) * item.quantity;
    }

    // Create order
    const [orderResult] = await connection.query(
      `INSERT INTO orders
       (total_amount, status)
       VALUES (?, 'PLACED')`,
      [totalAmount]
    );

    const orderId = orderResult.insertId;

    // Add items to order_items
    for (const item of items) {
      const [rows] = await connection.query(
        "SELECT price FROM menu_items WHERE id = ?",
        [item.id]
      );

      await connection.query(
        `INSERT INTO order_items
         (order_id, menu_item_id, quantity, price)
         VALUES (?, ?, ?, ?)`,
        [
          orderId,
          item.id,
          item.quantity,
          rows[0].price
        ]
      );
    }

    await connection.commit();

    res.status(201).json({
      message: "Order placed successfully",
      orderId: orderId,
      totalAmount: totalAmount
    });

  } catch (error) {

    await connection.rollback();

    console.error(error);

    res.status(500).json({
      error: "Failed to place order"
    });

  } finally {

    connection.release();

  }
});
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Food Delivery Backend running on port ${PORT}`);
});
