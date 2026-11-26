// Admin Panel Helper Scripts (No Database - In-Memory & DOM Filter/Search)

function showAdminToast(msg, type) {
    let wrap = document.getElementById('adminToastWrap');
    if (!wrap) {
        wrap = document.createElement('div');
        wrap.id = 'adminToastWrap';
        document.body.appendChild(wrap);
    }
    const toast = document.createElement('div');
    toast.className = 'admin-toast ' + (type === 'err' ? 'err' : (type === 'ok' ? 'ok' : ''));
    toast.innerText = msg;
    wrap.appendChild(toast);
    setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transition = 'opacity 0.3s ease';
        setTimeout(() => toast.remove(), 300);
    }, 2800);
}

// Client-side table search filter
function filterTableRows(inputId, tableId) {
    const input = document.getElementById(inputId);
    const table = document.getElementById(tableId);
    if (!input || !table) return;
    const filter = input.value.toLowerCase();
    const rows = table.getElementsByTagName('tbody')[0].getElementsByTagName('tr');
    for (let i = 0; i < rows.length; i++) {
        const text = rows[i].textContent.toLowerCase();
        rows[i].style.display = text.includes(filter) ? '' : 'none';
    }
}

// Client-side dropdown column filter
function filterTableDropdown(selectId, tableId, colIndex) {
    const sel = document.getElementById(selectId);
    const table = document.getElementById(tableId);
    if (!sel || !table) return;
    const val = sel.value.toLowerCase();
    const rows = table.getElementsByTagName('tbody')[0].getElementsByTagName('tr');
    for (let i = 0; i < rows.length; i++) {
        const cell = rows[i].getElementsByTagName('td')[colIndex];
        if (cell) {
            const cellText = cell.textContent.trim().toLowerCase();
            rows[i].style.display = (val === 'all' || cellText === val || cellText.includes(val)) ? '' : 'none';
        }
    }
}

// Modal open/close helpers
function openAdminModal(id) {
    const m = document.getElementById(id);
    if (m) m.classList.add('show');
}

function closeAdminModal(id) {
    const m = document.getElementById(id);
    if (m) m.classList.remove('show');
}
