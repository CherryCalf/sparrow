// client/main.js

import './assets/css/main.css';

// 你需要将 axios.min.js 放到 client/src/lib/ 目录下
// 或者通过 npm install axios 来安装它
// import axios from './src/lib/axios.min.js';
// window.axios = axios;

import { handleLocation, navigate } from './router.js';

import { renderGlobalHeader } from './components/global-header/header.js';

import { renderGlobalFooter } from './components/global-footer/footer.js';

document.addEventListener('DOMContentLoaded', () => {
    console.log("Vite 主应用脚本已加载。");
    renderGlobalHeader('main-header');
    renderGlobalFooter('main-footer');
    handleLocation();
});

window.navigate = navigate;