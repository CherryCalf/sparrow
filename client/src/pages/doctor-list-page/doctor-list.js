// client/src/pages/doctor-list-page/doctor-list.js
import './doctor-list.css';
import rawHtml from './doctor-list.html?raw';

export const html = rawHtml;

// 模拟的医生数据
const mockDoctors = [
    { id: 1, name: "王医生", specialization: "牙齿修复", title: "主治医师", photo: "https://via.placeholder.com/150/3498db/ffffff?text=Dr.Wang" },
    { id: 2, name: "李医生", specialization: "口腔正畸", title: "正畸科主任", photo: "https://via.placeholder.com/150/2ecc71/ffffff?text=Dr.Li" },
    { id: 3, name: "张医生", specialization: "儿童齿科", title: "儿牙专家", photo: "https://via.placeholder.com/150/e74c3c/ffffff?text=Dr.Zhang" },
    { id: 4, name: "赵医生", specialization: "牙周病科", title: "副主任医师", photo: "https://via.placeholder.com/150/f39c12/ffffff?text=Dr.Zhao" }
];

export const init = (container) => {
    console.log("Doctor list page JS initialized.");

    const doctorsContainer = container.querySelector('#doctors-container');
    if (!doctorsContainer) {
        console.error("Doctors container not found in the current page's HTML!");
        return;
    }

    doctorsContainer.innerHTML = '<p>正在加载医生信息...</p>';

    try {
        const doctors = mockDoctors;

        if (doctors.length === 0) {
            doctorsContainer.innerHTML = '<p>暂无医生信息。</p>';
            return;
        }

        doctorsContainer.innerHTML = '';
        doctors.forEach(doctor => {
            const doctorCard = document.createElement('div');
            doctorCard.className = 'doctor-card';
            doctorCard.innerHTML = `
                <img src="${doctor.photo}" alt="${doctor.name}">
                <div class="doctor-info">
                    <h3>${doctor.name}</h3>
                    <span class="specialization">${doctor.specialization}</span>
                    <br>
                    <span>${doctor.title}</span>
                    <br>
                    <button class="book-doctor-btn" data-doctor-id="${doctor.id}">预约</button>
                </div>
            `;
            doctorsContainer.appendChild(doctorCard);
        });

        doctorsContainer.querySelectorAll('.book-doctor-btn').forEach(button => {
            button.addEventListener('click', (e) => {
                const doctorId = e.target.dataset.doctorId;
                alert(`您选择了预约医生 ID: ${doctorId}`);
            });
        });

    } catch (error) {
        console.error("加载医生信息失败:", error);
        doctorsContainer.innerHTML = '<p style="color: red;">加载医生信息出错，请稍后再试。</p>';
    }
};