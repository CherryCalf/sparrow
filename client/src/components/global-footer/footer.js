// client/src/components/global-footer/footer.js
import './footer.css';
import rawHtml from './footer.html?raw';

export const renderGlobalFooter = (containerId) => {
    const container = document.getElementById(containerId);
    if (!container) return console.error(`Footer container "${containerId}" not found!`);
    container.innerHTML = rawHtml;
    console.log("Global footer rendered.");
};