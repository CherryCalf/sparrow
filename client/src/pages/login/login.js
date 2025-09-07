import './login.css'
import rawHtml from './login.html?raw';
import {showMessage} from '../../components/global-message/message';
export const html = rawHtml;

export const init = (container) => {
    console.log("Login page JS initialized.");

    const loginForm = container.querySelector('#login-form');
    if (!loginForm) {
        console.error("Login form not found in the current page's HTML!");
        return;
    }
    const usernameError = container.querySelector('#username-error');
    const passwordError = container.querySelector('#password-error');

    loginForm.addEventListener('submit', (e) => {
        e.preventDefault();
        let valid = true;
        const username = loginForm.username.value.trim();
        const password = loginForm.password.value.trim();

        usernameError.textContent = '';
        passwordError.textContent = '';

        if (!username) {
            usernameError.textContent = '请输入用户名';
            valid = false;
        }
        if (!password) {
            passwordError.textContent = '请输入密码';
            valid = false;
        }
        if (!valid) return;

        setTimeout(() => {
            if (username === "user" && password === "password") {
                window.location.hash = '#home';
            } else {
                passwordError.textContent = '用户名或密码错误';
            }
        }, 500);
    });
};