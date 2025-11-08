<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>IQRA</title>
  <link rel="stylesheet" href="styles.css" />
  <script defer src="script.js"></script>
</head>
<body>
  <!-- NAV -->
  <header class="nav">
    <div class="nav__left">
      <div class="logo">IQRA</div>
    </div>
    <nav class="nav__links">
      <a style="color: blueviolet;" href="#home">Home</a>
      <a style="color: blueviolet;" href="#products">Products</a>
      <a style="color: blueviolet;" href="#contact">Contact</a>
    </nav>
    <div class="nav__right">
      <button id="cartBtn" class="cart-btn" aria-label="Open cart">
        🛒 <span id="cartCount">0</span>
      </button>
    </div>
  </header>

  <!-- HERO / HOME -->
  <section id="home" class="hero">
    <div class="hero__content">
      <h1>Handcrafted Stone Bracelets</h1>
      <p></p></p>
      <a href="#products" class="btn">Shop Now</a>
    </div>
    <div class="hero__image" aria-hidden="true">
      <img src="ee.jpg" alt="stone bracelets" />
    </div>
  </section>

  <!-- PRODUCTS -->
  <section id="products" class="products-section">
    <h2 style="text-align: center;">Products</h2>
    <p class="section-sub"></p>
    <div id="productsGrid" class="products-grid">
      <!-- JS will render product cards here -->
    </div>
  </section>

  <!-- CART PANEL -->
  <aside id="cartPanel" class="cart-panel hidden" aria-hidden="true">
    <div class="cart-panel__header">
      <h3>Your Cart</h3>
      <button id="closeCart" class="close-btn">✕</button>
    </div>
    <div id="cartItems" class="cart-items">
      <!-- cart items -->
    </div>
    <div class="cart-panel__footer">
      <div class="cart-total">Total: ₹<span id="cartTotal">0.00</span></div>
      <button id="checkoutBtn" class="btn">Checkout</button>
      <button id="clearCartBtn" class="btn btn--ghost">Clear</button>
    </div>
  </aside>

  <!-- CONTACT -->
  <section id="contact" class="contact-section">
    <h2 style="text-align: center;">Contact</h2>
        <form id="contactForm" class="contact-form">
      <label>
        Name
        <input type="text" name="name" required />
      </label>
      <label>
        Email
        <input type="email" name="email" required />
      </label>
      <label>
        Message
        <textarea name="message" rows="5" required></textarea>
      </label>
      <div class="contact-actions">
        <button type="submit" class="btn">Send Message</button>
        <button type="reset" class="btn btn--ghost">Reset</button>
      </div>
      <p id="contactMsg" class="contact-msg" aria-live="polite"></p>
    </form>
  </section>

  <footer class="footer">
    <p><span id="year"></span> IQRA — Handcrafted Bracelets</p>
  </footer>
</body>
</html>
this is html file

/* Reset + base */
* { box-sizing: border-box; margin: 0; padding: 0; }
:root{
  --bg:#f7f7fb; --card:#ffffff; --accent:#6b46c1; --muted:#6b7280; --shadow: 0 6px 18px rgba(12,12,20,0.06);
  --radius:12px;
  --maxw:1100px;
}
body{
  font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
  background:var(--bg);
  color:#111827;
  -webkit-font-smoothing:antialiased;
  -moz-osx-font-smoothing:grayscale;
  line-height:1.4;
  padding:20px;
  display:flex;
  flex-direction:column;
  align-items:center;
}

/* Container widths */
section { width:100%; max-width:var(--maxw); margin:28px auto; }

/* NAV */
.nav{
  width:100%; max-width:var(--maxw); display:flex; align-items:center; justify-content:space-between;
  gap:16px; margin-bottom:8px;
}
.logo{ font-weight:700; letter-spacing:0.4px; font-size:20px; color:var(--accent); }
.nav__links a{ margin:0 10px; text-decoration:none; color:var(--muted); font-weight:600; }
.nav__links a:hover{ color:#111827; }

/* Cart button */
.cart-btn{ background:#6b46c1; border:1px solid #eee; padding:8px 10px; border-radius:10px; cursor:pointer; box-shadow:var(--shadow); }
#cartCount{ background:var(--accent); color:#fff; padding:2px 6px; border-radius:999px; margin-left:8px; font-size:12px; }

/* HERO */
.hero{ display:flex; gap:24px; align-items:center; justify-content:space-between; background:linear-gradient(180deg,#fff,#fcfcff); padding:22px; border-radius:var(--radius); box-shadow:var(--shadow); }
.hero__content{ max-width:48%; }
.hero__content h1{ font-size:34px; margin-bottom:8px; color:#0f172a; }
.hero__content p{ color:var(--muted); margin-bottom:14px; }
.btn{ display:inline-block; background:var(--accent); color:#fff; padding:10px 16px; border-radius:10px; text-decoration:none; font-weight:600; border:none; cursor:pointer; }
.btn--ghost{ background:#fff; border:1px solid #e6e6f0; color:#111827; }
.hero__image img{ max-width:100%; border-radius:10px; }

/* PRODUCTS */
.products-section h2{ font-size:22px; margin-bottom:6px; }
.section-sub{ color:var(--muted); margin-bottom:14px; }
.products-grid{ display:grid; grid-template-columns:repeat(4,1fr); gap:16px; }
.product-card{ background:var(--card); border-radius:12px; padding:12px; box-shadow:var(--shadow); display:flex; flex-direction:column; }
.product-card img{ width:100%; height:220px; object-fit:cover; border-radius:8px; margin-bottom:10px; }
.product-title{ font-weight:600; margin-bottom:6px; }
.product-price{ color:var(--accent); font-weight:700; margin-bottom:8px; }
.card-actions{ margin-top:auto; display:flex; gap:8px; align-items:center; }

/* CART PANEL */
.cart-panel{ position:fixed; right:20px; top:80px; width:320px; background:var(--card); border-radius:12px; box-shadow:var(--shadow); padding:12px; z-index:1200; }
.hidden{ display:none; }
.cart-panel__header{ display:flex; justify-content:space-between; align-items:center; margin-bottom:8px; }
.close-btn{ background:transparent; border:none; font-size:18px; cursor:pointer; }
.cart-items{ max-height:340px; overflow:auto; margin-bottom:8px; }
.cart-item{ display:flex; gap:10px; align-items:center; padding:8px 4px; border-bottom:1px dashed #efefef; }
.cart-item img{ width:56px; height:56px; object-fit:cover; border-radius:8px; }
.cart-item .meta{ flex:1; }
.qty-controls{ display:flex; gap:6px; align-items:center; }

/* CONTACT */
.contact-section{ background:var(--card); padding:18px; border-radius:12px; box-shadow:var(--shadow); }
.contact-form label{ display:block; margin-bottom:10px; color:#111827; font-weight:600; }
.contact-form input, .contact-form textarea{ width:100%; padding:10px; margin-top:6px; border-radius:8px; border:1px solid #e6e6ef; background:#fff; }
.contact-actions{ margin-top:10px; display:flex; gap:10px; }
.contact-msg{ margin-top:10px; color:green; font-weight:600; }

/* FOOTER */
.footer{ width:100%; max-width:var(--maxw); text-align:center; color:var(--muted); margin-top:28px; }

/* Responsive */
@media (max-width: 980px){
  .hero{ flex-direction:column; text-align:center; }
  .hero__content{ max-width:100%; }
  .products-grid{ grid-template-columns:repeat(2,1fr); }
  .nav__links{ display:none; }
}
@media (max-width: 560px){
  .products-grid{ grid-template-columns:repeat(1,1fr); }
  .cart-panel{ width:92%; left:4%; right:4%; top:70px; }
}

this is css file

// ---- Data: 20 products ----
const products = [
  { id: 1, name: "Rose Quartz Bracelet", price: 499, img: "rose.jpg" },
  { id: 2, name: "Amethyst Bracelet", price: 599, img: "amethyst.jpg" },
  { id: 3, name: "Tiger Eye Bracelet", price: 549, img: "tiger.jpg" },
  { id: 4, name: "Lava Stone Bracelet", price: 499, img: "lava.jpg" },
  { id: 5, name: "Black Onyx Bracelet", price: 699, img: "onyx.jpg" },
  { id: 6, name: "Blue Agate Bracelet", price: 599, img: "agate.jpg" },
  { id: 7, name: "Green Aventurine", price: 499, img: "aventurine.jpg" },
  { id: 8, name: "Moonstone Bracelet", price: 799, img: "moon.jpg" },
  { id: 9, name: "Citrine Bracelet", price: 699, img: "citrine.jpg" },
  { id: 10, name: "Clear Quartz", price: 449, img: "clear.jpg" },
  { id: 11, name: "Carnelian Bracelet", price: 599, img: "carnelian.jpg" },
  { id: 12, name: "Howlite Bracelet", price: 499, img: "howlite.jpg" },
  { id: 13, name: "Lapis Lazuli", price: 799, img: "lapis.jpg" },
  { id: 14, name: "Rhodonite Bracelet", price: 699, img: "rhodonite.jpg" },
  { id: 15, name: "Malachite Bracelet", price: 899, img: "malachite.jpg" },
  { id: 16, name: "Hematite Bracelet", price: 499, img: "hematite.jpg" },
  { id: 17, name: "Jasper Bracelet", price: 599, img: "jasper.jpg" },
  { id: 18, name: "Smoky Quartz", price: 549, img: "smoky.jpg" },
  { id: 19, name: "Garnet Bracelet", price: 799, img: "garnet.jpg" },
  { id: 20, name: "Sodalite Bracelet", price: 499, img: "sodalite.jpg" },
];

// ---- Render Products ----
const productsGrid = document.getElementById("productsGrid");
const cartPanel = document.getElementById("cartPanel");
const cartBtn = document.getElementById("cartBtn");
const closeCart = document.getElementById("closeCart");
const cartItemsContainer = document.getElementById("cartItems");
const cartCount = document.getElementById("cartCount");
const cartTotal = document.getElementById("cartTotal");

let cart = [];

// Show products dynamically
function renderProducts() {
  productsGrid.innerHTML = products.map(p => `
    <div class="product-card">
      <img src="${p.img}" alt="${p.name}">
      <div class="product-title">${p.name}</div>
      <div class="product-price">₹${p.price}</div>
      <div class="card-actions">
        <button class="btn" onclick="addToCart(${p.id})">Add to Cart</button>
      </div>
    </div>
  `).join("");
}
renderProducts();

// ---- Cart Functions ----
function addToCart(id) {
  const product = products.find(p => p.id === id);
  const existing = cart.find(item => item.id === id);
  if (existing) {
    existing.qty++;
  } else {
    cart.push({ ...product, qty: 1 });
  }
  updateCart();
}

function removeFromCart(id) {
  cart = cart.filter(item => item.id !== id);
  updateCart();
}

function changeQty(id, delta) {
  const item = cart.find(i => i.id === id);
  if (!item) return;
  item.qty += delta;
  if (item.qty <= 0) removeFromCart(id);
  updateCart();
}

function updateCart() {
  cartItemsContainer.innerHTML = cart.map(item => `
    <div class="cart-item">
      <img src="${item.img}" alt="${item.name}">
      <div class="meta">
        <div>${item.name}</div>
        <div>₹${item.price}</div>
        <div class="qty-controls">
          <button onclick="changeQty(${item.id}, -1)">−</button>
          <span>${item.qty}</span>
          <button onclick="changeQty(${item.id}, 1)">+</button>
        </div>
      </div>
    </div>
  `).join("");

  const total = cart.reduce((sum, i) => sum + i.price * i.qty, 0);
  cartTotal.textContent = total.toFixed(2);
  cartCount.textContent = cart.length;
}

// ---- Cart open/close ----
cartBtn.addEventListener("click", () => {
  cartPanel.classList.toggle("hidden");
});
closeCart.addEventListener("click", () => {
  cartPanel.classList.add("hidden");
});

// ---- Clear Cart ----
document.getElementById("clearCartBtn").addEventListener("click", () => {
  cart = [];
  updateCart();
});

// ---- Checkout ----
document.getElementById("checkoutBtn").addEventListener("click", () => {
  if (cart.length === 0) {
    alert("Your cart is empty!");
    return;
  }
  alert("Thank you for your order!");
  cart = [];
  updateCart();
  cartPanel.classList.add("hidden");
});

// ---- Contact Form ----
const contactForm = document.getElementById("contactForm");
const contactMsg = document.getElementById("contactMsg");

contactForm.addEventListener("submit", e => {
  e.preventDefault();
  contactMsg.textContent = "Your message has been sent successfully!";
  contactForm.reset();
});

// ---- Footer Year ----
document.getElementById("year").textContent = new Date().getFullYear();


this is js file

you have to make backend process for step by step in tamil entha file ku ponum entha terminal ku ponom etha delete pannanum enga copy pannanumnu clear cut sollu
