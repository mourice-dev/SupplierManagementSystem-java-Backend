/** @format */

// Supplier Management System - App JS
document.addEventListener("DOMContentLoaded", function () {
  console.log("Supplier Management System loaded");
  initializeFilters();
  initializeGlobalSearch();
});

// Initialize global search in header
function initializeGlobalSearch() {
  const globalSearchInput = document.querySelector(".search-box input");
  if (!globalSearchInput) return;

  // Handle Enter key press
  globalSearchInput.addEventListener("keypress", function (e) {
    if (e.key === "Enter") {
      e.preventDefault();
      performGlobalSearch(this.value.trim());
    }
  });

  // Check if we came from a search and populate the results
  const urlParams = new URLSearchParams(window.location.search);
  const searchQuery = urlParams.get("search");
  if (searchQuery) {
    globalSearchInput.value = searchQuery;
    // If we have a page filter (searchInput), populate it with the search term
    const pageSearchInput = document.getElementById("searchInput");
    if (pageSearchInput) {
      pageSearchInput.value = searchQuery;
      // Trigger the filter after a short delay to ensure page is ready
      setTimeout(applyFilters, 100);
    }
  }
}

// Perform global search - navigate to appropriate page
function performGlobalSearch(query) {
  if (!query) return;

  const currentPath = window.location.pathname;
  const contextPath = getContextPath();

  // Determine which page to search based on query keywords or current page
  let targetPage = "suppliers"; // default

  const queryLower = query.toLowerCase();

  if (
    queryLower.includes("order") ||
    queryLower.includes("po-") ||
    queryLower.includes("purchase")
  ) {
    targetPage = "orders";
  } else if (
    queryLower.includes("payment") ||
    queryLower.includes("pay-") ||
    queryLower.includes("invoice")
  ) {
    targetPage = "payments";
  } else if (
    queryLower.includes("request") ||
    queryLower.includes("pr-") ||
    queryLower.includes("procurement")
  ) {
    targetPage = "requests";
  } else if (
    queryLower.includes("supplier") ||
    queryLower.includes("vendor") ||
    queryLower.includes("company")
  ) {
    targetPage = "suppliers";
  } else {
    // If no keyword match, stay on current list page or go to suppliers
    if (currentPath.includes("/orders")) {
      targetPage = "orders";
    } else if (currentPath.includes("/payments")) {
      targetPage = "payments";
    } else if (currentPath.includes("/requests")) {
      targetPage = "requests";
    } else if (currentPath.includes("/suppliers")) {
      targetPage = "suppliers";
    }
  }

  // Navigate to the target page with search query
  window.location.href = `${contextPath}/${targetPage}?search=${encodeURIComponent(query)}`;
}

// Get context path from current URL
function getContextPath() {
  const pathParts = window.location.pathname.split("/");
  // Assuming context path is the first segment after root
  if (pathParts.length > 1 && pathParts[1]) {
    return "/" + pathParts[1];
  }
  return "";
}

// Initialize all filter functionality
function initializeFilters() {
  const searchInput = document.getElementById("searchInput");
  const dateFrom = document.getElementById("dateFrom");
  const dateTo = document.getElementById("dateTo");
  const statusFilter = document.getElementById("statusFilter");
  const clearFiltersBtn = document.getElementById("clearFilters");
  const dataTable = document.querySelector(".data-table");

  if (!dataTable) return;

  // Search input handler
  if (searchInput) {
    searchInput.addEventListener("input", debounce(applyFilters, 300));
  }

  // Date filter handlers
  if (dateFrom) {
    dateFrom.addEventListener("change", applyFilters);
  }
  if (dateTo) {
    dateTo.addEventListener("change", applyFilters);
  }

  // Status filter handler
  if (statusFilter) {
    statusFilter.addEventListener("change", applyFilters);
  }

  // Clear filters handler
  if (clearFiltersBtn) {
    clearFiltersBtn.addEventListener("click", clearFilters);
  }

  // Initialize results count
  const rows = dataTable.querySelectorAll("tbody tr");
  updateResultsCount(rows.length, rows.length);
}

// Apply all active filters
function applyFilters() {
  const searchInput = document.getElementById("searchInput");
  const dateFrom = document.getElementById("dateFrom");
  const dateTo = document.getElementById("dateTo");
  const statusFilter = document.getElementById("statusFilter");
  const dataTable = document.querySelector(".data-table");

  if (!dataTable) return;

  const rows = dataTable.querySelectorAll("tbody tr");
  const searchTerm = searchInput ? searchInput.value.toLowerCase().trim() : "";
  const fromDate = dateFrom ? dateFrom.value : "";
  const toDate = dateTo ? dateTo.value : "";
  const statusValue = statusFilter ? statusFilter.value.toLowerCase() : "";

  let visibleCount = 0;

  rows.forEach((row) => {
    let showRow = true;

    // Text search filter - search all columns
    if (searchTerm) {
      const cells = row.querySelectorAll("td");
      const rowText = Array.from(cells)
        .map((cell) => cell.textContent.toLowerCase())
        .join(" ");
      if (!rowText.includes(searchTerm)) {
        showRow = false;
      }
    }

    // Date range filter
    if (showRow && (fromDate || toDate)) {
      const dateCell = row.querySelector("[data-date]");
      if (dateCell) {
        const cellDate = dateCell.getAttribute("data-date");
        if (fromDate && cellDate < fromDate) {
          showRow = false;
        }
        if (toDate && cellDate > toDate) {
          showRow = false;
        }
      }
    }

    // Status filter
    if (showRow && statusValue) {
      const statusCell = row.querySelector("[data-status]");
      if (statusCell) {
        const cellStatus = statusCell.getAttribute("data-status").toLowerCase();
        if (cellStatus !== statusValue) {
          showRow = false;
        }
      }
    }

    // Show/hide row
    row.style.display = showRow ? "" : "none";
    if (showRow) visibleCount++;
  });

  // Update results count
  updateResultsCount(visibleCount, rows.length);
}

// Clear all filters
function clearFilters() {
  const searchInput = document.getElementById("searchInput");
  const dateFrom = document.getElementById("dateFrom");
  const dateTo = document.getElementById("dateTo");
  const statusFilter = document.getElementById("statusFilter");

  if (searchInput) searchInput.value = "";
  if (dateFrom) dateFrom.value = "";
  if (dateTo) dateTo.value = "";
  if (statusFilter) statusFilter.value = "";

  applyFilters();
}

// Update results count display
function updateResultsCount(visible, total) {
  const resultsCount = document.getElementById("resultsCount");
  if (resultsCount) {
    if (visible === total) {
      resultsCount.textContent = `Showing all ${total} records`;
    } else {
      resultsCount.textContent = `Showing ${visible} of ${total} records`;
    }
  }
}

// Debounce function for search input
function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    const later = () => {
      clearTimeout(timeout);
      func(...args);
    };
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
  };
}
