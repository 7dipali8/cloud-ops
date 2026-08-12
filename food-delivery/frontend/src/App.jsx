import { useEffect, useState } from "react";

function App() {
  const [restaurants, setRestaurants] = useState([]);
  const [selectedRestaurant, setSelectedRestaurant] = useState(null);
  const [menu, setMenu] = useState([]);
  const [cart, setCart] = useState([]);

  useEffect(() => {
    fetch("/api/restaurants")
      .then((res) => res.json())
      .then((data) => setRestaurants(data))
      .catch((err) => console.error(err));
  }, []);

  const viewMenu = (restaurant) => {
    setSelectedRestaurant(restaurant);

    fetch(`/api/restaurants/${restaurant.id}/menu`)
      .then((res) => res.json())
      .then((data) => setMenu(data))
      .catch((err) => console.error(err));
  };

  const addToCart = (item) => {
    setCart((currentCart) => {
      const existingItem = currentCart.find(
        (cartItem) => cartItem.id === item.id
      );

      if (existingItem) {
        return currentCart.map((cartItem) =>
          cartItem.id === item.id
            ? {
                ...cartItem,
                quantity: cartItem.quantity + 1
              }
            : cartItem
        );
      }

      return [
        ...currentCart,
        {
          ...item,
          quantity: 1
        }
      ];
    });
  };

  const increaseQuantity = (id) => {
    setCart((currentCart) =>
      currentCart.map((item) =>
        item.id === id
          ? { ...item, quantity: item.quantity + 1 }
          : item
      )
    );
  };

  const decreaseQuantity = (id) => {
    setCart((currentCart) =>
      currentCart
        .map((item) =>
          item.id === id
            ? { ...item, quantity: item.quantity - 1 }
            : item
        )
        .filter((item) => item.quantity > 0)
    );
  };

  const removeFromCart = (id) => {
    setCart((currentCart) =>
      currentCart.filter((item) => item.id !== id)
    );
  };

  const totalItems = cart.reduce(
    (total, item) => total + item.quantity,
    0
  );

  const totalPrice = cart.reduce(
    (total, item) =>
      total + Number(item.price) * item.quantity,
    0
  );
	const placeOrder = async () => {
  if (cart.length === 0) {
    alert("Your cart is empty");
    return;
  }

  try {
    const response = await fetch("/api/orders", {
      method: "POST",
      headers: {
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        items: cart.map((item) => ({
          id: item.id,
          quantity: item.quantity
        }))
      })
    });

    const data = await response.json();

    if (!response.ok) {
      throw new Error(data.error);
    }

    alert(
      `Order placed successfully!\nOrder ID: ${data.orderId}\nTotal: ₹${data.totalAmount}`
    );

    setCart([]);

  } catch (error) {

    console.error(error);

    alert("Failed to place order");

  }
};

  return (
    <div className="app">

      {/* HEADER */}

      <header className="header">

        <div>
          <h1>🍔 FoodExpress</h1>
          <p>Fast, fresh and reliable food delivery</p>
        </div>

        <div className="cart-summary">
          🛒 Cart: {totalItems} item(s)
          <br />
          ₹{totalPrice.toFixed(2)}
        </div>

      </header>

      {/* HERO */}

      <section className="hero">

        <h2>Hungry? We've got you covered.</h2>

        <p>
          Order delicious food from your favorite restaurants.
        </p>

        <input
          type="text"
          placeholder="Search restaurants or food..."
        />

      </section>

      {/* RESTAURANTS */}

      <main>

        <h2>Popular Restaurants</h2>

        <div className="restaurant-grid">

          {restaurants.map((restaurant) => (

            <div
              className="restaurant-card"
              key={restaurant.id}
            >

              <div className="food-icon">
                🍛
              </div>

              <h3>{restaurant.name}</h3>

              <p>{restaurant.cuisine}</p>

              <p>⭐ {restaurant.rating}</p>

              <p>🛵 {restaurant.delivery_time}</p>

              <button
                onClick={() => viewMenu(restaurant)}
              >
                View Menu
              </button>

            </div>

          ))}

        </div>

        {/* MENU */}

        {selectedRestaurant && (

          <section className="menu">

            <h2>
              {selectedRestaurant.name} Menu
            </h2>

            {menu.map((item) => (

              <div
                className="menu-item"
                key={item.id}
              >

                <div>
                  <h3>{item.name}</h3>

                  <p>
                    {item.description}
                  </p>

                  <strong>
                    ₹{Number(item.price).toFixed(2)}
                  </strong>
                </div>

                <button
                  onClick={() => addToCart(item)}
                >
                  Add to Cart
                </button>

              </div>

            ))}

          </section>

        )}

        {/* CART */}

        {cart.length > 0 && (

          <section className="cart-section">

            <h2>🛒 Your Cart</h2>

            {cart.map((item) => (

              <div
                className="cart-item"
                key={item.id}
              >

                <div>

                  <h3>{item.name}</h3>

                  <p>
                    ₹{Number(item.price).toFixed(2)}
                  </p>

                </div>

                <div className="quantity">

                  <button
                    onClick={() =>
                      decreaseQuantity(item.id)
                    }
                  >
                    −
                  </button>

                  <span>{item.quantity}</span>

                  <button
                    onClick={() =>
                      increaseQuantity(item.id)
                    }
                  >
                    +
                  </button>

                </div>

                <strong>
                  ₹
                  {(
                    Number(item.price) *
                    item.quantity
                  ).toFixed(2)}
                </strong>

                <button
                  onClick={() =>
                    removeFromCart(item.id)
                  }
                >
                  Remove
                </button>

              </div>

            ))}

            <div className="cart-total">

              <h2>
                Total: ₹{totalPrice.toFixed(2)}
              </h2>
		<button
                  className="order-button"
                 onClick={placeOrder}
                 >
                  Place Order
              </button>


            </div>

          </section>

        )}

      </main>

      <footer>

        <h3>FoodExpress</h3>

        <p>
          Fast • Fresh • Reliable
        </p>

        <p>
          © 2026 FoodExpress
        </p>

      </footer>

    </div>
  );
}

export default App;
