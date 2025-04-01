document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".add-to-cart").forEach(button => {
      button.addEventListener("click", function () {
        const itemId = this.dataset.itemId;
        addToCart(itemId);
      });
    });
  
    document.querySelectorAll(".remove-from-cart").forEach(button => {
      button.addEventListener("click", function () {
        const itemId = this.dataset.itemId;
        removeFromCart(itemId);
      });
    });
  
    document.querySelectorAll(".update-cart").forEach(input => {
      input.addEventListener("change", function () {
        const itemId = this.dataset.itemId;
        const quantity = this.value;
        updateCart(itemId, quantity);
      });
    });
  });
  
  function addToCart(itemId) {
    fetch("/add_item_cart", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content
      },
      body: JSON.stringify({ item_id: itemId, quantity: 1 })
    })
    .then(response => response.json())
    .then(data => {
      alert(data.message);
      location.reload();
    })
    .catch(error => console.error("Error:", error));
  }
  
  function removeFromCart(itemId) {
    fetch("/remove_item_cart", {
      method: "DELETE",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content
      },
      body: JSON.stringify({ item_id: itemId })
    })
    .then(response => response.json())
    .then(data => {
      alert(data.message);
      location.reload();
    })
    .catch(error => console.error("Error:", error));
  }
  
  function updateCart(itemId, quantity) {
    fetch("/update_item_cart", {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content
      },
      body: JSON.stringify({ item_id: itemId, quantity: quantity })
    })
    .then(response => response.json())
    .then(data => {
      alert(data.message);
      location.reload();
    })
    .catch(error => console.error("Error:", error));
  }
  