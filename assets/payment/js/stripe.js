var currency = "";

function get_stripe_currency(currencyCode) {
    currency = currencyCode;
}

var stripe   = Stripe(stripe_key);
var elements = stripe.elements();

var card = elements.create("card", {
    style: {
        base: {
            iconColor:      '#635bff',
            color:          '#1a1f36',
            fontWeight:     '400',
            fontFamily:     '-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif',
            fontSize:       '15px',
            fontSmoothing:  'antialiased',
            '::placeholder': { color: '#aab7c4' }
        },
        invalid: {
            iconColor: '#df1b41',
            color:     '#df1b41'
        }
    }
});

card.mount("#card-element");

var cardWrapper = document.getElementById('card-wrapper');

card.on('focus', function () {
    if (cardWrapper) cardWrapper.classList.add('is-focused');
});

card.on('blur', function () {
    if (cardWrapper) cardWrapper.classList.remove('is-focused');
});

card.on('change', function (event) {
    var errorEl = document.getElementById('card-errors');
    if (event.error) {
        if (errorEl) errorEl.textContent = event.error.message;
        if (cardWrapper) cardWrapper.classList.add('has-error');
    } else {
        if (errorEl) errorEl.textContent = '';
        if (cardWrapper) cardWrapper.classList.remove('has-error');
    }
});

var form      = document.getElementById('payment-form');
var submitBtn = document.getElementById('submit-btn');
var btnText   = document.getElementById('btn-text');
var btnSpinner = document.getElementById('btn-spinner');

function setLoading(isLoading) {
    if (!submitBtn) return;
    submitBtn.disabled = isLoading;
    if (btnText)    btnText.style.display    = isLoading ? 'none'         : 'inline-flex';
    if (btnSpinner) btnSpinner.style.display = isLoading ? 'inline-block' : 'none';
}

form.addEventListener('submit', function (e) {
    e.preventDefault();
    setLoading(true);

    var nameInput = document.getElementById('cardholder-name');
    var cardholderName = nameInput ? nameInput.value : '';

    stripe.createToken(card, { name: cardholderName }).then(function (result) {
        if (result.error) {
            var errorEl = document.getElementById('card-errors');
            if (errorEl)     errorEl.textContent = result.error.message;
            if (cardWrapper) cardWrapper.classList.add('has-error');
            setLoading(false);
        } else {
            form.querySelector("input[name=stripeToken]").value = result.token.id;
            form.submit();
        }
    });
});
