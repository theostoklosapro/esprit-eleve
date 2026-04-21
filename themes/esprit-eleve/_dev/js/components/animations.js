import $ from 'jquery';

export function fadeIn() {
    if ($('.fade-in').length) {
        const animatedItems = document.querySelectorAll('.fade-in');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    // Une fois l'élément affiché, on n'a plus besoin de l'observer
                    /* eslint-disable */
                    observer.unobserve(entry.target);
                    /* eslint-enable */
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function fadeInFromBottom() {
    if ($('.fade-in-from-bottom').length) {
        const animatedItems = document.querySelectorAll('.fade-in-from-bottom');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    // Une fois l'élément affiché, on n'a plus besoin de l'observer
                    /* eslint-disable */
                    observer.unobserve(entry.target);
                    /* eslint-enable */
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function fadeInFromLeft() {
    if ($('.fade-in-from-left').length) {
        const animatedItems = document.querySelectorAll('.fade-in-from-left');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    // Une fois l'élément affiché, on n'a plus besoin de l'observer
                    /* eslint-disable */
                    observer.unobserve(entry.target);
                    /* eslint-enable */
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function fadeInFromRight() {
    if ($('.fade-in-from-right').length) {
        const animatedItems = document.querySelectorAll('.fade-in-from-right');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    /* eslint-disable */
                    observer.unobserve(entry.target);
                    /* eslint-enable */
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function fadeInOutFromLeft() {
    if ($('.fade-in-out-from-left').length) {
        const animatedItems = document.querySelectorAll('.fade-in-out-from-left');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                } else {
                    entry.target.classList.remove('visible');
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function fadeInOutFromRight() {
    if ($('.fade-in-out-from-right').length) {
        const animatedItems = document.querySelectorAll('.fade-in-out-from-right');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                } else {
                    entry.target.classList.remove('visible');
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}

export function animImage() {
    if ($('.anim-image-slide').length) {
        const animatedItems = document.querySelectorAll('.anim-image-slide');
        // Animation quand l'élément atteint 15% du viewport
        const option = { rootMargin: '-15% 0% -15% 0%', threshold: 0 };
        const startAnimation = (entries, o) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                } else {
                    entry.target.classList.remove('visible');
                }
            });
        };
        const observer = new IntersectionObserver(startAnimation, option);
        animatedItems.forEach((el) => {
            observer.observe(el);
        });
    }
}
