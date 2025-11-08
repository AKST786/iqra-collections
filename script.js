// ---- Data: 20 products ----
const products = [
  { id: 1, name: "Heart Bracelet", price: 150, img: "a.jpg" },
  { id: 2, name: "Butterfly Bracelet", price: 160, img: "b.jpg" },
  { id: 3, name: "Single Rose Bogie ", price: 99, img: "bo.jpg" },
  { id: 4, name: "Panda Bracelet", price: 180, img: "c.jpg" },
  { id: 5, name: "Fower Bracelet", price: 70, img: "d.jpg" },
  { id: 6, name: "White Heart Bracelet", price: 70, img: "e.jpg" },
  { id: 7, name: "Kindejoy mini Bogie", price: 99, img: "ui.jpg" },
  { id: 8, name: "Black Heart Bracelet", price: 280, img: "f.jpg" },
  { id: 9, name: "Pink Group Bracelet", price: 60, img: "gg.jpg" },
  { id: 10, name: "Trio Bracelet", price: 140, img: "gr.jpg" },
  { id: 11, name: "flower Bracelet", price: 60, img: "h.jpg" },
  { id: 12, name: "Watch Bracelet", price: 160, img: "i.jpg" },
  { id: 13, name: "Quran Keychain", price: 50, img: "k.jpg" },
  { id: 14, name: "Mini Projector Camera Keychain", price: 120, img: "l.jpg" },
  { id: 15, name: "pink mini Bogie", price: 99, img: "mo.jpg" },
  { id: 16, name: "Kitkat mini Bogie", price: 149, img: "n.jpg" },
  { id: 17, name: "labbubu Keychain", price: 80, img: "no.jpg" },
  { id: 18, name: "Chocolate mini Bogie", price: 199, img: "o.jpg" },
  { id: 19, name: "Dairymilk Gift", price: 199, img: "lo.jpg" },
  { id: 20, name: "Set Stone Bracelet", price: 150, img: "eee.jpg" },
  { id: 21, name: "Bangles", price: 150, img: "ban150.jpg" },
  { id: 22, name: "Black&White Bogie", price: 199, img: "bl199.jpg" },
  { id: 23, name: "Blue Bogie", price: 149, img: "bog149.jpg" },
  { id: 24, name: "Lava Stone Bracelet", price: 60, img: "but60.jpg" },
  { id: 25, name: "Black Onyx Bracelet", price: 160, img: "butter40.jpg" },
  { id: 26, name: "Mini Projector Camera Keychain", price: 120, img: "cam120.jpg" },
  { id: 27, name: "couple Bracelet", price: 80, img: "coupl80.jpg" },
  { id: 28, name: "choco Bogie", price: 149, img: "choco149.jpg" },
  { id: 29, name: "Teddy mini Bogie", price: 149, img: "dol149.jpg" },
  { id: 30, name: "simple Bogie", price: 99, img: "hole99.jpg" },
  { id: 31, name: "Rose Quartz Bracelet", price: 150, img: "a.jpg" },
  { id: 32, name: "Purple Bracelet", price: 50, img: "pur50.jpg" },
  { id: 33, name: "Tiger Eye Bracelet", price: 80, img: "u80.jpg" },
  { id: 34, name: "Lava Stone Bracelet", price: 300, img: "whit300.jpg" },
  { id: 35, name: "Labbubu", price: 330, img: "330.jpg" },
   { id: 36, name: "Pink Bracelet", price: 50, img: "pink60.jpg" },
  { id: 37, name: "Blue Heart bracelet", price: 60, img: "blue60.jpg" },
   { id: 38, name: "Tom&Jerry bracelet", price: 140, img: "tom140.jpg" }, 
   { id: 39, name: "Star bracelet", price: 100, img: "star100.jpg" }, { id: 20, name: "Set Stone Bracelet", price: 150, img: "eee.jpg" },
  { id: 40, name: "Butterfly Bracelet", price: 50, img: "but50.jpg" },
  { id: 41, name: "Pinky Bracelet", price: 160, img: "pink160.jpg" },
  { id: 42, name: "Blue Panda Bracelet", price: 70, img: "bp70.jpg" },
  { id: 43, name: "Silver Butterfly bracelet", price: 60, img: "but60.jpg" },
 
   { id: 44, name: "White Bracelet", price: 60, img: "pai60.jpg" },
   { id: 44, name: "Kitkat Bracelet", price: 149, img: "kit149.jpg" },
   { id: 44, name: "Teddy Bogie", price: 149, img: "teddy149.jpg" }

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



// ---- Product Zoom ----
const zoomModal = document.getElementById("zoomModal");
const zoomImg = document.getElementById("zoomImg");
const zoomName = document.getElementById("zoomName");
const zoomPrice = document.getElementById("zoomPrice");
const closeZoom = document.getElementById("closeZoom");

productsGrid.addEventListener("click", (e) => {
  const card = e.target.closest(".product-card");
  if (!card) return;

  const img = card.querySelector("img").src;
  const name = card.querySelector(".product-title").textContent;
  const price = card.querySelector(".product-price").textContent;

  zoomImg.src = img;
  zoomName.textContent = name;
  zoomPrice.textContent = price;
  zoomModal.classList.remove("hidden");
});

// close zoom
closeZoom.addEventListener("click", () => {
  zoomModal.classList.add("hidden");
});

// click outside to close
zoomModal.addEventListener("click", (e) => {
  if (e.target === zoomModal) {
    zoomModal.classList.add("hidden");
  }
});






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
