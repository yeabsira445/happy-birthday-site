 // Reasons database
 const reasons = [
    { 
        text: "አንቺ ጠንካራዋ እና ጀግናዋ ሴት ነሽ 💖", 
        emoji: "🌟",
        gif: "gif1.gif"
    },
    { 
        text: "ቀንሽ በፍቅር፣ በሳቅ እና በማያልቅ ደስታ የተሞላ ይሁን. 🌸 ", 
        emoji: "💗",
        gif: "gif2.gif"
    },
    { 
        text: "ስኬትን, ደስታን እና ልብሽ የሚፈልገውን ሁሉ እመኛለሁ.. ✨ ", 
        emoji: "💕",
        gif: "gif1.gif"
    },
    { 
        text: "ሁሌም ቢሆን ጌታን የምትፈሪ፣ ሰው አክባሪ፣ ቆንጆ፣ ብልህ፣ ርህሩህ እንድትሆኚ እመኛለሁ 🥳 ", 
        emoji: "🌟",
        gif: "gif2.gif"
    },
    { 
        text: "በዚህ አመት ወደ ስኬትሽ በሚወስደው መንገድ ላይ ጌታ አብሮሽ ይጓዝ 🥳 ", 
        emoji: "🌟",
        gif: "gif2.gif"
    },
];

// State management
let currentReasonIndex = 0;
const reasonsContainer = document.getElementById('reasons-container');
const shuffleButton = document.querySelector('.shuffle-button');
const reasonCounter = document.querySelector('.reason-counter');
let isTransitioning = false;

// Create reason card with gif
function createReasonCard(reason) {
    const card = document.createElement('div');
    card.className = 'reason-card';
    
    const text = document.createElement('div');
    text.className = 'reason-text';
    text.innerHTML = `${reason.emoji} ${reason.text}`;
    
    const gifOverlay = document.createElement('div');
    gifOverlay.className = 'gif-overlay';
    gifOverlay.innerHTML = `<img src="${reason.gif}" alt="Friendship Memory">`;
    
    card.appendChild(text);
    card.appendChild(gifOverlay);
    
    gsap.from(card, {
        opacity: 0,
        y: 50,
        duration: 0.5,
        ease: "back.out"
    });

    return card;
}

// Display new reason
function displayNewReason() {
    if (isTransitioning) return;
    isTransitioning = true;

    if (currentReasonIndex < reasons.length) {
        const card = createReasonCard(reasons[currentReasonIndex]);
        reasonsContainer.appendChild(card);
        
        // Update counter
        reasonCounter.textContent = `Reason ${currentReasonIndex + 1} of ${reasons.length}`;
        
        currentReasonIndex++;

        // Check if we should transform the button
        if (currentReasonIndex === reasons.length) {
            // Show the teddy hug ending section natively
            gsap.to('.teddy-hug', {
                scale: 1,
                duration: 1,
                ease: 'elastic.out'
            });
            gsap.to('.ending-text', {
                opacity: 1,
                y: 0,
                duration: 1,
                delay: 0.3
            });

            gsap.to(shuffleButton, {
                scale: 1.1,
                duration: 0.5,
                ease: "elastic.out",
                onComplete: () => {
                    shuffleButton.textContent = "Enter Our Storylane 💫";
                    shuffleButton.classList.add('story-mode');
                }
            });
        }

        // Create floating elements
        createFloatingElement();
        
        setTimeout(() => {
            isTransitioning = false;
        }, 500);
    }
}

// Initialize button click
shuffleButton.addEventListener('click', () => {
    if (currentReasonIndex >= reasons.length) {
        // Navigate to last.html when in story mode
        gsap.to('body', {
            opacity: 0,
            duration: 1,
            onComplete: () => {
                window.location.href = 'last.html';
            }
        });
        return;
    }

    gsap.to(shuffleButton, {
        scale: 0.9,
        duration: 0.1,
        yoyo: true,
        repeat: 1
    });
    displayNewReason();
});

// Floating elements function (same as before)
function createFloatingElement() {
    const elements = ['🌸', '✨', '💖', '🦋', '⭐'];
    const element = document.createElement('div');
    element.className = 'floating';
    element.textContent = elements[Math.floor(Math.random() * elements.length)];
    element.style.left = Math.random() * window.innerWidth + 'px';
    element.style.top = Math.random() * window.innerHeight + 'px';
    element.style.fontSize = (Math.random() * 20 + 10) + 'px';
    document.body.appendChild(element);

    gsap.to(element, {
        y: -500,
        duration: Math.random() * 10 + 10,
        opacity: 0,
        onComplete: () => element.remove()
    });
}

// Custom cursor (same as before)
const cursor = document.querySelector('.custom-cursor');
document.addEventListener('mousemove', (e) => {
    gsap.to(cursor, {
        x: e.clientX - 15,
        y: e.clientY - 15,
        duration: 0.2
    });
});

// Create initial floating elements
setInterval(createFloatingElement, 2000);