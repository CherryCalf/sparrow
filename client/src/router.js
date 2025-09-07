// client/src/router.js

import { html as homeHtml, init as initHome } from './pages/home-page/home.js';
import { html as doctorsHtml, init as initDoctors } from './pages/doctor-list-page/doctor-list.js';
import { html as loginHtml, init as initLogin } from './pages/login/login.js';

const routes = {
    '/': { html: homeHtml, init: initHome },
    '/doctors': { html: doctorsHtml, init: initDoctors },
    '/login': { html: loginHtml, init: initLogin },
};

const base = '/sparrow/';

const getCurrentPath = () => {
    const fullPath = window.location.pathname;
    let relativePath = fullPath;
    if (relativePath.startsWith(base)) {
        relativePath = relativePath.substring(base.length - 1);
    }
    if (relativePath === '' || relativePath === '/index.html') {
        relativePath = '/';
    }
    return relativePath;
};

const loadPageComponent = (htmlContent, initFunction) => {
    const appContainer = document.getElementById('app-container');
    if (!appContainer) return console.error("App container not found!");

    appContainer.innerHTML = htmlContent;

    if (initFunction) {
        initFunction(appContainer);
    }
    console.log("Page rendered and its JS initialized.");
};

export const handleLocation = () => {
    const path = getCurrentPath();
    console.log("Handling location:", path);

    const routeConfig = routes[path];
    if (routeConfig) {
        loadPageComponent(routeConfig.html, routeConfig.init);
    } else {
        console.warn(`Route not found for path: ${path}. Redirecting to /`);
        navigate('/');
    }
};

window.addEventListener('popstate', handleLocation);

document.addEventListener('click', e => {
    const target = e.target.closest('a');
    if (target && target.matches('a') && !target.hasAttribute('target') && !target.hasAttribute('download')) {
        const href = target.getAttribute('href');
        if (href && href.startsWith('/') && routes[href]) {
            e.preventDefault();
            history.pushState(null, '', base + href.substring(1));
            handleLocation();
        }
    }
});

export const navigate = (path) => {
    if (routes[path]) {
        history.pushState(null, '', base + path.substring(1));
        handleLocation();
    } else {
        console.warn(`Route not found for path: ${path}`);
    }
};