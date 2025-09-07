import './message.css';
// globalMessage.js
export function showMessage(msg, type = 'info', duration = 2000) {
    let container = document.getElementById('global-message');
    if (!container) {
        container = document.createElement('div');
        container.id = 'global-message';
        document.body.appendChild(container);
    }
    container.textContent = msg;
    container.className = `global-message ${type}`;
    container.style.display = 'block';

    setTimeout(() => {
        container.style.display = 'none';
    }, duration);
}