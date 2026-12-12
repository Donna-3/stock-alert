const storeSelect = document.getElementById('store');
const results = document.getElementById('results');

// Picks the row colour class from the days left.
function getRiskClass(days) {
  if (days <= 1) {
    return 'urgent';
  }
  if (days <= 2) {
    return 'low';
  }
  return '';
}

// Fill the dropdown with all stores.
async function loadStores() {
  const response = await fetch('/stores');
  const stores = await response.json();

  storeSelect.innerHTML = stores
    .map(store => `<option value="${store.store_id}">${store.name} (${store.city})</option>`)
    .join('');

  loadAtRisk();
}

// Show the at-risk products for the selected store.
async function loadAtRisk() {
  const response = await fetch(`/stores/${storeSelect.value}/at-risk`);
  const items = await response.json();

  results.innerHTML = items
    .map(item => `<tr class="${getRiskClass(item.days_until_empty)}">
      <td>${item.product}</td>
      <td>${item.category}</td>
      <td>${item.quantity_in_store}</td>
      <td>${item.days_until_empty}</td>
    </tr>`)
    .join('');
}

storeSelect.addEventListener('change', loadAtRisk);
loadStores();