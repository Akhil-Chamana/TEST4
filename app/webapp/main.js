// Service URLs
const SERVICE_URLS = {
    PRODUCTS: "/sap/odata/terminal/Products",
    CUSTOMERS: "/sap/odata/terminal/Customers",
    ORDERS: "/sap/odata/terminal/Orders",
    ORDERITEMS: "/sap/odata/terminal/OrderItems",
    ORDERSUMMARY: "/sap/odata/terminal/OrderSummary"
};

// Generic fetch function
async function fetchData(url) {
    const res = await fetch(url);
    if (!res.ok) throw new Error(`Failed to fetch ${url}: ${res.statusText}`);
    return res.json();
}

// Load Products
async function loadProducts() {
    try {
        const data = await fetchData(SERVICE_URLS.PRODUCTS);
        const container = document.getElementById("products-container");
        container.innerHTML = "";

        data.value.forEach(p => {
            const card = document.createElement("div");
            card.className = "card";
            card.innerHTML = `
                <h3>${p.name}</h3>
                <p>Description: ${p.description}</p>
                <p>Price: $${p.price}</p>
                <p>Stock: ${p.stock}</p>
            `;
            container.appendChild(card);
        });
    } catch (err) {
        console.error("Error loading products:", err);
    }
}

// Load Orders (from OrderSummary)
async function loadOrders() {
    try {
        const data = await fetchData(SERVICE_URLS.ORDERSUMMARY);
        const container = document.getElementById("orders-container");
        container.innerHTML = "";

        data.value.forEach(o => {
            const card = document.createElement("div");
            card.className = "card";
            card.innerHTML = `
                <h3>Order Item ID: ${o.OrderItemID}</h3>
                <p>Customer: ${o.CustomerName}</p>
                <p>Product: ${o.ProductName}</p>
                <p>Quantity: ${o.quantity}</p>
                <p>Unit Price: $${o.unitPrice}</p>
                <p>Total Amount: $${o.totalAmount}</p>
                <p>Order Date: ${o.orderDate}</p>
            `;
            container.appendChild(card);
        });
    } catch (err) {
        console.error("Error loading orders:", err);
    }
}

// Add a new product
async function addProduct(event) {
    event.preventDefault(); // prevent form reload

    const form = event.target;
    const newProduct = {
        name: form.name.value,
        description: form.description.value,
        price: parseFloat(form.price.value),
        stock: parseInt(form.stock.value)
    };

    try {
        const res = await fetch(SERVICE_URLS.PRODUCTS, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(newProduct)
        });

        if (!res.ok) {
            const err = await res.json();
            throw new Error(err.message || "Failed to add product");
        }

        // Refresh product list
        loadProducts();
        form.reset();
        alert("Product added successfully!");
    } catch (err) {
        console.error("Error adding product:", err);
        alert("Error adding product: " + err.message);
    }
}

// Initialize on page load
window.onload = () => {
    loadProducts();
    loadOrders();

    // Attach form submit
    const productForm = document.getElementById("product-form");
    productForm.addEventListener("submit", addProduct);
};
