document.addEventListener('DOMContentLoaded', function() {
    const slider = document.querySelector('.banner-slider');
    const wrapper = document.querySelector('.banner-wrapper');
    const items = document.querySelectorAll('.banner');
    const prevBtn = document.querySelector('.prev');
    const nextBtn = document.querySelector('.next');
    const dotsBox = document.querySelector('.slider-dots');

    let current = 0;
    const itemWidth = slider.offsetWidth;
    const len = items.length;

    // 生成指示器
    function createDots() {
        items.forEach((_, i) => {
            const span = document.createElement('span');
            if (i === 0) span.classList.add('active');
            span.addEventListener('click', () => {
                goTo(i);
            });
            dotsBox.appendChild(span);
        });
    }

    // 切换到指定索引
    function goTo(index) {
        if (index < 0) index = len - 1;
        if (index >= len) index = 0;
        current = index;
        wrapper.style.transform = `translateX(-${current * itemWidth}px)`;
        updateDots();
    }

    // 更新指示器状态
    function updateDots() {
        document.querySelectorAll('.slider-dots span').forEach((dot, i) => {
            dot.classList.toggle('active', i === current);
        });
    }

    // 下一张
    function next() {
        goTo(current + 1);
    }

    // 上一张
    function prev() {
        goTo(current - 1);
    }

    // 绑定事件
    prevBtn.addEventListener('click', prev);
    nextBtn.addEventListener('click', next);

    // 自动轮播
    let autoPlay = setInterval(next, 4000);

    // 鼠标悬停暂停
    slider.addEventListener('mouseenter', () => {
        clearInterval(autoPlay);
    });
    slider.addEventListener('mouseleave', () => {
        autoPlay = setInterval(next, 4000);
    });

    // 初始化
    createDots();
});
