// client/src/components/global-header/header.js
import './header.css';
import rawHtml from './header.html?raw';

export const renderGlobalHeader = (containerId) => {
    const container = document.getElementById(containerId);
    if (!container) return console.error(`Header container "${containerId}" not found!`);
    container.innerHTML = rawHtml;
    console.log("Global header rendered.");
};