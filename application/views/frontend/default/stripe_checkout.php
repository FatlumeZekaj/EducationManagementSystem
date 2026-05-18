<!DOCTYPE html>
<html lang="en">
<head>
    <title>Secure Checkout | <?php echo get_settings('system_name'); ?></title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="<?php echo base_url('assets/payment/css/stripe.css'); ?>" rel="stylesheet">
    <link rel="shortcut icon" type="image/x-icon" href="<?php echo base_url(); ?>uploads/system/favicon.png">
</head>
<body>

<?php
    $stripe_keys = get_settings('stripe_keys');
    $values      = json_decode($stripe_keys);
    $public_key  = ($values[0]->testmode == 'on') ? $values[0]->public_key : $values[0]->public_live_key;
    $currency    = strtoupper(get_settings('stripe_currency'));
    $cart_items  = $this->session->userdata('cart_items');
    $CI          =& get_instance();
?>

<script>var stripe_key = '<?php echo $public_key; ?>';</script>

<div class="checkout-container">

    <!-- ── Order Summary ── -->
    <div class="order-panel">
        <div class="brand-logo">
            <?php
                $logo_svg = base_url() . 'uploads/system/logo-light.svg';
                $logo_png = base_url() . 'uploads/system/logo-light.png';
            ?>
            <img src="<?php echo $logo_svg; ?>"
                 onerror="this.src='<?php echo $logo_png; ?>'"
                 alt="<?php echo get_settings('system_name'); ?>">
        </div>

        <div class="order-label">Order Summary</div>
        <div class="order-amount"><?php echo number_format($amount_to_pay, 2); ?></div>
        <div class="order-currency-tag"><?php echo $currency; ?></div>

        <div class="order-items">
            <?php if (!empty($cart_items)):
                foreach ($cart_items as $course_id):
                    $course = $CI->db->get_where('courses', ['id' => $course_id])->row_array();
                    if (!$course) continue;
            ?>
            <div class="order-item">
                <span class="order-item-name"><?php echo htmlspecialchars($course['title']); ?></span>
                <span class="order-item-price">
                    <?php echo number_format($course['price'], 2); ?> <?php echo $currency; ?>
                </span>
            </div>
            <?php endforeach; endif; ?>
        </div>

        <div class="order-total">
            <span>Total</span>
            <span><?php echo number_format($amount_to_pay, 2); ?> <?php echo $currency; ?></span>
        </div>

        <div class="secure-badge">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
            </svg>
            <span>Secured by 256-bit SSL encryption</span>
        </div>
    </div>

    <!-- ── Payment Form ── -->
    <div class="payment-panel">
        <div class="payment-title">Payment Details</div>
        <div class="payment-subtitle">Complete your purchase securely with Stripe</div>

        <form id="payment-form" method="post"
              action="<?php echo site_url('home/payment_success/stripe/' . $user_details['id'] . '/' . $amount_to_pay); ?>">

            <div class="form-group">
                <label for="cardholder-name">Cardholder Name</label>
                <input type="text" id="cardholder-name" class="text-input"
                       placeholder="Full name on card"
                       value="<?php echo htmlspecialchars($user_details['first_name'] . ' ' . $user_details['last_name']); ?>"
                       autocomplete="cc-name" required>
            </div>

            <div class="form-group">
                <label for="cardholder-email">Email Receipt</label>
                <input type="email" id="cardholder-email" class="text-input"
                       value="<?php echo htmlspecialchars($user_details['email']); ?>"
                       autocomplete="email" readonly>
            </div>

            <div class="form-group">
                <label>Card Information</label>
                <div class="stripe-element-wrapper" id="card-wrapper">
                    <div id="card-element"></div>
                </div>
                <div id="card-errors" role="alert"></div>
            </div>

            <input type="hidden" name="stripeToken" value="">

            <button type="submit" class="pay-button" id="submit-btn">
                <svg class="pay-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <rect x="1" y="4" width="22" height="16" rx="2" ry="2"/>
                    <line x1="1" y1="10" x2="23" y2="10"/>
                </svg>
                <span id="btn-text">
                    Pay <?php echo number_format($amount_to_pay, 2); ?> <?php echo $currency; ?>
                </span>
                <svg class="spinner" id="btn-spinner" style="display:none" viewBox="0 0 50 50">
                    <circle cx="25" cy="25" r="20" stroke-width="5"></circle>
                </svg>
            </button>

            <div class="powered-by">
                <svg viewBox="0 0 468 222.5" xmlns="http://www.w3.org/2000/svg">
                    <path fill="#635bff" d="M414,113.4c0-25.6-12.4-45.8-36.1-45.8c-23.8,0-38.2,20.2-38.2,45.6c0,30.1,17,45.3,41.4,45.3 c11.9,0,20.9-2.7,27.7-6.5v-20c-6.8,3.4-14.6,5.5-24.5,5.5c-9.7,0-18.3-3.4-19.4-15.2h48.9C413.8,121,414,115.8,414,113.4z M364.6,103.2c0-11.3,6.9-16,13.2-16c6.1,0,12.6,4.7,12.6,16H364.6z"/>
                    <path fill="#635bff" d="M301.1,67.6c-9.8,0-16.1,4.6-19.6,7.8l-1.3-6.2h-22v116.6l25-5.3l0.1-28.3c3.6,2.6,8.9,6.3,17.7,6.3 c17.9,0,34.2-14.4,34.2-46.1C335.1,83.4,318.6,67.6,301.1,67.6z M295.1,136.5c-5.9,0-9.4-2.1-11.8-4.7l-0.1-37.1 c2.6-2.9,6.2-4.9,11.9-4.9c9.1,0,15.4,10.2,15.4,23.3C310.5,126.5,304.3,136.5,295.1,136.5z"/>
                    <polygon fill="#635bff" points="223.8,61.7 248.9,56.3 248.9,36 223.8,41.3"/>
                    <rect fill="#635bff" x="223.8" y="69.3" width="25.1" height="88.5"/>
                    <path fill="#635bff" d="M196.9,76.7l-1.6-7.4h-21.6v88.5h25V97.5c5.9-7.7,15.9-6.3,19-5.2v-23C214.5,68.1,202.8,65.9,196.9,76.7z"/>
                    <path fill="#635bff" d="M146.9,47.6l-24.4,5.2l-0.1,80.1c0,14.8,11.1,25.7,25.9,25.7c8.2,0,14.2-1.5,17.5-3.3V135 c-3.2,1.3-19,5.9-19-8.9V90.6h19V69.3h-19L146.9,47.6z"/>
                    <path fill="#635bff" d="M79.3,94.7c0-3.9,3.2-5.4,8.5-5.4c7.6,0,17.2,2.3,24.8,6.4V72.2c-8.3-3.3-16.5-4.6-24.8-4.6 C67.5,67.6,54,78.2,54,95.9c0,27.6,38,23.2,38,35.1c0,4.6-4,6.1-9.6,6.1c-8.3,0-18.9-3.4-27.3-8v23.8 c9.3,4,18.7,5.7,27.3,5.7c20.8,0,35.1-10.3,35.1-28.2C117.4,101.8,79.3,107.1,79.3,94.7z"/>
                </svg>
                <span>Powered by Stripe</span>
            </div>

        </form>
    </div>

</div>

<script src="https://js.stripe.com/v3/"></script>
<script src="<?php echo base_url('assets/payment/js/stripe.js'); ?>"></script>
<script>
    get_stripe_currency('<?php echo strtolower(get_settings('stripe_currency')); ?>');
</script>

</body>
</html>
