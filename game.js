// 게임 상태
const gameState = {
    cookies: 0,
    cookiesPerSecond: 0,
    clickPower: 1,
    upgrades: {
        cursor: { count: 0, basePrice: 15, priceMultiplier: 1.15, cps: 0, clickBonus: 1 },
        grandma: { count: 0, basePrice: 100, priceMultiplier: 1.15, cps: 1, clickBonus: 0 },
        farm: { count: 0, basePrice: 1100, priceMultiplier: 1.15, cps: 8, clickBonus: 0 },
        mine: { count: 0, basePrice: 12000, priceMultiplier: 1.15, cps: 47, clickBonus: 0 },
        factory: { count: 0, basePrice: 130000, priceMultiplier: 1.15, cps: 260, clickBonus: 0 },
        bank: { count: 0, basePrice: 1400000, priceMultiplier: 1.15, cps: 1400, clickBonus: 0 }
    }
};

// DOM 요소
const cookieButton = document.querySelector('.cookie-button');
const cookieCountDisplay = document.querySelector('.cookie-count');
const cpsDisplay = document.querySelector('.cookies-per-second');
const clickPowerDisplay = document.getElementById('click-power');
const shopItems = document.querySelectorAll('.shop-item');

// 쿠키 클릭 이벤트
cookieButton.addEventListener('click', (e) => {
    gameState.cookies += gameState.clickPower;
    updateDisplay();
    createFloatingNumber(e.clientX, e.clientY, `+${gameState.clickPower}`);

    // 버튼 애니메이션
    cookieButton.style.transform = 'scale(0.95)';
    setTimeout(() => {
        cookieButton.style.transform = 'scale(1)';
    }, 100);
});

// 상점 아이템 구매
shopItems.forEach(item => {
    const upgradeType = item.dataset.upgrade;
    const buyButton = item.querySelector('.buy-button');

    buyButton.addEventListener('click', () => {
        buyUpgrade(upgradeType);
    });
});

// 업그레이드 구매 함수
function buyUpgrade(type) {
    const upgrade = gameState.upgrades[type];
    const currentPrice = getCurrentPrice(type);

    if (gameState.cookies >= currentPrice) {
        gameState.cookies -= currentPrice;
        upgrade.count++;

        // CPS 및 클릭 파워 업데이트
        calculateCPS();
        calculateClickPower();

        updateDisplay();
        updateShopDisplay();
    }
}

// 현재 가격 계산
function getCurrentPrice(type) {
    const upgrade = gameState.upgrades[type];
    return Math.floor(upgrade.basePrice * Math.pow(upgrade.priceMultiplier, upgrade.count));
}

// CPS (초당 쿠키) 계산
function calculateCPS() {
    let totalCPS = 0;
    for (const type in gameState.upgrades) {
        const upgrade = gameState.upgrades[type];
        totalCPS += upgrade.cps * upgrade.count;
    }
    gameState.cookiesPerSecond = totalCPS;
}

// 클릭 파워 계산
function calculateClickPower() {
    let totalClickPower = 1;
    for (const type in gameState.upgrades) {
        const upgrade = gameState.upgrades[type];
        totalClickPower += upgrade.clickBonus * upgrade.count;
    }
    gameState.clickPower = totalClickPower;
}

// 디스플레이 업데이트
function updateDisplay() {
    cookieCountDisplay.textContent = formatNumber(Math.floor(gameState.cookies));
    cpsDisplay.textContent = `${formatNumber(gameState.cookiesPerSecond)} 쿠키/초`;
    clickPowerDisplay.textContent = gameState.clickPower;
}

// 상점 디스플레이 업데이트
function updateShopDisplay() {
    shopItems.forEach(item => {
        const upgradeType = item.dataset.upgrade;
        const upgrade = gameState.upgrades[upgradeType];
        const currentPrice = getCurrentPrice(upgradeType);

        const countDisplay = item.querySelector('.count');
        const priceDisplay = item.querySelector('.price');
        const buyButton = item.querySelector('.buy-button');

        countDisplay.textContent = upgrade.count;
        priceDisplay.textContent = formatNumber(currentPrice);

        // 구매 가능 여부에 따라 버튼 상태 변경
        if (gameState.cookies >= currentPrice) {
            buyButton.disabled = false;
            item.classList.remove('disabled');
        } else {
            buyButton.disabled = true;
            item.classList.add('disabled');
        }
    });
}

// 숫자 포맷팅 (1000 -> 1,000)
function formatNumber(num) {
    if (num >= 1000000000) {
        return (num / 1000000000).toFixed(2) + 'B';
    } else if (num >= 1000000) {
        return (num / 1000000).toFixed(2) + 'M';
    } else if (num >= 1000) {
        return (num / 1000).toFixed(1) + 'K';
    }
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
}

// 떠오르는 숫자 애니메이션
function createFloatingNumber(x, y, text) {
    const floatingNumber = document.createElement('div');
    floatingNumber.className = 'floating-number';
    floatingNumber.textContent = text;
    floatingNumber.style.left = x + 'px';
    floatingNumber.style.top = y + 'px';

    document.body.appendChild(floatingNumber);

    setTimeout(() => {
        floatingNumber.remove();
    }, 1000);
}

// 자동 쿠키 생성 (매초)
setInterval(() => {
    if (gameState.cookiesPerSecond > 0) {
        gameState.cookies += gameState.cookiesPerSecond;
        updateDisplay();
    }
}, 1000);

// 상점 디스플레이 업데이트 (0.1초마다)
setInterval(() => {
    updateShopDisplay();
}, 100);

// 게임 저장 (로컬 스토리지)
function saveGame() {
    localStorage.setItem('clickerGameSave', JSON.stringify(gameState));
}

// 게임 불러오기
function loadGame() {
    const savedGame = localStorage.getItem('clickerGameSave');
    if (savedGame) {
        const loadedState = JSON.parse(savedGame);
        Object.assign(gameState, loadedState);
        calculateCPS();
        calculateClickPower();
        updateDisplay();
        updateShopDisplay();
    }
}

// 자동 저장 (10초마다)
setInterval(saveGame, 10000);

// 페이지 종료 시 저장
window.addEventListener('beforeunload', saveGame);

// 게임 시작 시 불러오기
loadGame();
updateDisplay();
updateShopDisplay();
