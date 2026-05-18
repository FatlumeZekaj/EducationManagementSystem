<script src="<?php echo base_url().'assets/frontend/default/js/vendor/modernizr-3.5.0.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/vendor/jquery-3.2.1.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/popper.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/bootstrap.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/slick.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/select2.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/tinymce.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/multi-step-modal.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/jquery.webui-popover.min.js'; ?>"></script>
<script src="https://content.jwplatform.com/libraries/O7BMTay5.js"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/main.js'; ?>"></script>
<script src="<?php echo base_url().'assets/global/toastr/toastr.min.js'; ?>"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/nestable2/1.6.0/jquery.nestable.min.js" charset="utf-8"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.form/4.2.2/jquery.form.min.js" integrity="sha384-FzT3vTVGXqf7wRfy8k4BiyzvbNfeYjK+frTVqZeNDFl8woCbF0CYG6g2fMEFFo/i" crossorigin="anonymous"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/bootstrap-tagsinput.min.js'; ?>"></script>
<script src="<?php echo base_url().'assets/frontend/default/js/custom.js'; ?>"></script>


<script type="text/javascript">
/* ── Global cart & wishlist handlers ──
   Defined here so they work on every page.
   Page-specific scripts run BEFORE this file, so this acts as a safe fallback
   that is also the canonical implementation. */

var _lms_url_cart     = '<?php echo site_url("home/handleCartItems"); ?>';
var _lms_url_wishlist = '<?php echo site_url("home/handleWishList"); ?>';
var _lms_url_refresh_wishlist = '<?php echo site_url("home/refreshWishList"); ?>';
var _lms_url_refresh_cart     = '<?php echo site_url("home/refreshShoppingCart"); ?>';
var _lms_txt_add   = '<?php echo addslashes(get_phrase("add_to_cart")); ?>';
var _lms_txt_added = '<?php echo addslashes(get_phrase("added_to_cart")); ?>';

function handleCartItems(elem) {
    var course_id = elem.id;
    console.log('[Cart] handleCartItems called, course_id:', course_id, 'url:', _lms_url_cart);
    $.ajax({
        url  : _lms_url_cart,
        type : 'POST',
        data : {course_id : course_id},
        success: function(response) {
            console.log('[Cart] AJAX success, response length:', response.length);
            $('#cart_items').html(response);

            if ($(elem).hasClass('addedToCart')) {
                $(elem).removeClass('addedToCart').text(_lms_txt_add);
                toastr.info(_lms_txt_add);
            } else {
                $(elem).addClass('addedToCart').text(_lms_txt_added);
                toastr.success(_lms_txt_added);
            }

            $.ajax({
                url  : _lms_url_refresh_wishlist,
                type : 'POST',
                success: function(r) { $('#wishlist_items').html(r); }
            });

            if ($('#cart_items_details').length) {
                $.ajax({
                    url  : _lms_url_refresh_cart,
                    type : 'POST',
                    success: function(r) { $('#cart_items_details').html(r); }
                });
            }
        },
        error: function(xhr, status, error) {
            console.error('[Cart] AJAX error:', xhr.status, status, error);
            console.error('[Cart] Response:', xhr.responseText);
            toastr.error('Cart error (' + xhr.status + '): ' + error);
        }
    });
}

function handleBuyNow(elem) {
    var cartUrl = _lms_url_cart.replace('handleCartItems', 'handleCartItemForBuyNowButton');
    var shoppingCartUrl = '<?php echo site_url("home/shopping_cart"); ?>';
    var parts = elem.id.split('_');
    var course_id = parts[parts.length - 1];
    $.ajax({
        url  : cartUrl,
        type : 'POST',
        data : {course_id : course_id},
        success: function(response) {
            $('#cart_items').html(response);
            window.location.href = shoppingCartUrl;
        },
        error: function(xhr, status, error) {
            console.error('[BuyNow] AJAX error:', xhr.status, status, error);
        }
    });
}

$(document).on('click', '.btn-buy-now[data-course-id]', function(e) {
    e.preventDefault();
    var course_id = $(this).data('course-id');
    var cartUrl   = '<?php echo site_url("home/handleCartItemForBuyNowButton"); ?>';
    var goUrl     = '<?php echo site_url("home/shopping_cart"); ?>';
    $.ajax({
        url  : cartUrl,
        type : 'POST',
        data : {course_id : course_id},
        success: function(response) {
            $('#cart_items').html(response);
            window.location.href = goUrl;
        },
        error: function(xhr) {
            console.error('[BuyNow] AJAX error:', xhr.status, xhr.responseText);
        }
    });
});

$(document).on('click', '.btn-add-cart[data-course-id]', function() {
    var elem      = this;
    var course_id = $(this).data('course-id');
    $.ajax({
        url  : _lms_url_cart,
        type : 'POST',
        data : {course_id : course_id},
        success: function(response) {
            $('#cart_items').html(response);
            if ($(elem).hasClass('addedToCart')) {
                $(elem).removeClass('addedToCart').text(_lms_txt_add);
                toastr.info(_lms_txt_add);
            } else {
                $(elem).addClass('addedToCart').text(_lms_txt_added);
                toastr.success(_lms_txt_added);
            }
            $.ajax({ url: _lms_url_refresh_wishlist, type: 'POST', success: function(r){ $('#wishlist_items').html(r); }});
        },
        error: function(xhr) {
            console.error('[Cart] AJAX error:', xhr.status, xhr.responseText);
        }
    });
});

function handleWishList(elem) {
    <?php if ($this->session->userdata('user_login') != 1): ?>
        window.location.replace('<?php echo site_url("home/login"); ?>');
        return;
    <?php endif; ?>
    $.ajax({
        url  : _lms_url_wishlist,
        type : 'POST',
        data : {course_id : elem.id},
        success: function(response) {
            $(elem).toggleClass('active');
            $('#wishlist_items').html(response);
            if ($('#my_wishlists_area').length) {
                $.ajax({
                    url  : '<?php echo site_url("home/reload_my_wishlists"); ?>',
                    type : 'POST',
                    success: function(r) { $('#my_wishlists_area').html(r); }
                });
            }
        }
    });
}
</script>
