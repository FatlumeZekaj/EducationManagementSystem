<?php
// Pre-load data used in multiple sections
$courses         = $this->user_model->get_courses();
$status_courses  = $this->user_model->get_status_wise_courses();
$total_courses   = $status_courses['active']->num_rows();
$total_students  = $this->db->where('role_id', 2)->count_all_results('users');
$total_lessons   = $this->db->count_all('lesson');
$categories      = $this->db->where('parent', 0)->get('category')->result_array();
$cart_items      = $this->session->userdata('cart_items') ?: [];
?>

<!-- ============================================================
     HERO BANNER
     ============================================================ -->
<section class="home-banner-area">
    <div class="container-lg">
        <div class="row">
            <div class="col-lg-7">
                <div class="home-banner-wrap">
                    <h2><?php echo get_frontend_settings('banner_title'); ?></h2>
                    <p><?php echo get_frontend_settings('banner_sub_title'); ?></p>

                    <form action="<?php echo site_url('home/search'); ?>" method="get">
                        <div class="input-group">
                            <input type="text" class="form-control" name="query"
                                   placeholder="<?php echo get_phrase('what_do_you_want_to_learn'); ?>...">
                            <div class="input-group-append">
                                <button class="btn" type="submit"><i class="fas fa-search"></i></button>
                            </div>
                        </div>
                    </form>

                    <div class="banner-stats-row">
                        <div class="banner-stat">
                            <div class="num"><?php echo $total_courses; ?>+</div>
                            <div class="lbl"><?php echo get_phrase('online_courses'); ?></div>
                        </div>
                        <div class="banner-stat">
                            <div class="num"><?php echo $total_students; ?>+</div>
                            <div class="lbl">Studentë Aktiv</div>
                        </div>
                        <div class="banner-stat">
                            <div class="num"><?php echo $total_lessons; ?>+</div>
                            <div class="lbl">Mësime Video</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================================
     STATS BAR
     ============================================================ -->
<section class="home-fact-area">
    <div class="container-lg">
        <div class="row">
            <div class="col-md-4 d-flex">
                <div class="home-fact-box mr-md-auto ml-auto mr-auto">
                    <i class="fas fa-graduation-cap float-left"></i>
                    <div class="text-box">
                        <h4><?php echo $total_courses; ?> <?php echo get_phrase('online_courses'); ?></h4>
                        <p><?php echo get_phrase('explore_a_variety_of_fresh_topics'); ?></p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 d-flex">
                <div class="home-fact-box mr-md-auto ml-auto mr-auto">
                    <i class="fas fa-chalkboard-teacher float-left"></i>
                    <div class="text-box">
                        <h4><?php echo get_phrase('expert_instruction'); ?></h4>
                        <p><?php echo get_phrase('find_the_right_course_for_you'); ?></p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 d-flex">
                <div class="home-fact-box mr-md-auto ml-auto mr-auto">
                    <i class="fas fa-infinity float-left"></i>
                    <div class="text-box">
                        <h4><?php echo get_phrase('lifetime_access'); ?></h4>
                        <p><?php echo get_phrase('learn_on_your_schedule'); ?></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================================
     FEATURED CATEGORIES
     ============================================================ -->
<?php if (!empty($categories)): ?>
<section class="home-categories-area">
    <div class="container-lg">
        <div class="lms-section-header">
            <h2>Shfleto sipas Kategorisë</h2>
            <p>Gjej kursin e duhur nga gjashtë fushat tona kryesore akademike.</p>
            <div class="accent-bar"></div>
        </div>

        <div class="category-grid">
            <?php
            $cat_colors = ['cat-c1','cat-c2','cat-c3','cat-c4','cat-c5','cat-c6'];
            $ci = 0;
            foreach ($categories as $cat):
                $course_count = $this->db->where('category_id', $cat['id'])
                                         ->where('status','active')
                                         ->count_all_results('course');
                $color = $cat_colors[$ci % 6];
                $ci++;
            ?>
            <a href="<?php echo site_url('home/category/'.($cat['slug'] ?: $cat['id'])); ?>"
               class="category-card <?php echo $color; ?>">
                <div class="cat-icon">
                    <i class="<?php echo $cat['font_awesome_class'] ?: 'fas fa-book'; ?>"></i>
                </div>
                <div class="cat-name"><?php echo html_escape($cat['name']); ?></div>
                <div class="cat-count"><?php echo $course_count; ?> kurse</div>
            </a>
            <?php endforeach; ?>
        </div>
    </div>
</section>
<?php endif; ?>

<!-- ============================================================
     TOP COURSES CAROUSEL
     ============================================================ -->
<?php $top_courses = $this->user_model->get_top_courses()->result_array(); ?>
<?php if (!empty($top_courses)): ?>
<section class="course-carousel-area">
    <div class="container-lg">
        <div class="row">
            <div class="col">
                <h2 class="course-carousel-title"><?php echo get_phrase('top_courses'); ?></h2>
                <p class="course-carousel-subtitle">Kurset me vlerësimet më të larta nga studentët tanë.</p>
                <div class="course-carousel">
                    <?php foreach ($top_courses as $course): ?>
                    <?php echo render_course_card($course, $cart_items, $this); ?>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>
    </div>
</section>
<?php endif; ?>

<!-- ============================================================
     LATEST COURSES CAROUSEL
     ============================================================ -->
<?php $latest_courses = $this->user_model->get_latest_10_course(); ?>
<?php if (!empty($latest_courses)): ?>
<section class="course-carousel-area">
    <div class="container-lg">
        <div class="row">
            <div class="col">
                <h2 class="course-carousel-title"><?php echo get_phrase('top').' 10 '.get_phrase('latest_courses'); ?></h2>
                <p class="course-carousel-subtitle">Kurset më të reja të shtuara në platformë.</p>
                <div class="course-carousel">
                    <?php foreach ($latest_courses as $course): ?>
                    <div class="course-box-wrap">
                        <a href="<?php echo site_url('home/course/'.slugify($course['title']).'/'.$course['id']); ?>">
                            <div class="course-box">
                                <div class="course-image">
                                    <img src="<?php echo $this->crud_model->get_course_thumbnail_url($course['id']); ?>"
                                         alt="<?php echo html_escape($course['title']); ?>" class="img-fluid">
                                </div>
                                <div class="course-details">
                                    <h5 class="title"><?php echo html_escape($course['title']); ?></h5>
                                    <p class="instructors">
                                        <?php
                                        $instr = $this->user_model->get_all_user($course['user_id'])->row_array();
                                        echo html_escape($instr['first_name'].' '.$instr['last_name']);
                                        ?>
                                    </p>
                                    <?php echo render_star_rating($course['id'], $this); ?>
                                    <?php echo render_price($course); ?>
                                </div>
                            </div>
                        </a>
                    </div>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>
    </div>
</section>
<?php endif; ?>

<!-- ============================================================
     WHY CHOOSE US
     ============================================================ -->
<section class="home-features-area">
    <div class="container-lg">
        <div class="row justify-content-center mb-5">
            <div class="col-lg-6 text-center">
                <div class="lms-section-header" style="text-align:center;">
                    <h2>Pse të zgjedhësh platformën tonë?</h2>
                    <p>Ndërtuar për të mësuar.</p>
                    <div class="accent-bar" style="margin: 12px auto 0;"></div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-3 col-sm-6">
                <div class="feature-item">
                    <div class="feature-icon-wrap feat-c1"><i class="fas fa-user-graduate"></i></div>
                    <h4>Profesorë Ekspertë</h4>
                    <p>Kurse të mësuara nga akademikë me gradë doktorate dhe eksperiencë ndërkombëtare.</p>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-item">
                    <div class="feature-icon-wrap feat-c2"><i class="fas fa-certificate"></i></div>
                    <h4>Certifikatë Akademike</h4>
                    <p>Merr certifikatën e përfundimit për çdo kurs dhe ndërtoje CV-në tënde profesionale.</p>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-item">
                    <div class="feature-icon-wrap feat-c3"><i class="fas fa-clock"></i></div>
                    <h4>Mëso Kur të Duash</h4>
                    <p>Akses 24/7 nga çdo pajisje. Mëso me ritmin tënd, kur dhe ku të jetë e përshtatshme.</p>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-item">
                    <div class="feature-icon-wrap feat-c4"><i class="fas fa-users"></i></div>
                    <h4>Komunitet Aktiv</h4>
                    <p>Bashkohuni me centena studentë, bëni pyetje dhe ndani njohuri me njëri-tjetrin.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================================
     INLINE HELPERS  (private to this view)
     ============================================================ -->
<?php
/**
 * Render a full course card with popover (Top Courses section)
 */
function render_course_card($course, $cart_items, $ci) {
    $thumbnail = $ci->crud_model->get_course_thumbnail_url($course['id']);
    $url       = site_url('home/course/'.slugify($course['title']).'/'.$course['id']);
    $lessons   = $ci->crud_model->get_lessons('course', $course['id'])->result_array();
    $n_lessons = count($lessons);

    $total_sec = 0;
    foreach ($lessons as $l) {
        if ($l['lesson_type'] !== 'other') {
            $p = explode(':', $l['duration']);
            $total_sec += $p[0]*3600 + $p[1]*60 + (int)$p[2];
        }
    }
    $duration = gmdate('H:i:s', $total_sec);

    $total_r  = $ci->user_model->get_ratings('course', $course['id'], true)->row()->rating;
    $n_r      = $ci->crud_model->get_ratings('course', $course['id'])->num_rows();
    $avg      = ($n_r > 0) ? ceil($total_r / $n_r) : 0;

    ob_start(); ?>
    <div class="course-box-wrap">
        <a href="<?php echo $url; ?>" class="has-popover">
            <div class="course-box">
                <div class="course-image">
                    <img src="<?php echo $thumbnail; ?>" alt="<?php echo html_escape($course['title']); ?>" class="img-fluid">
                </div>
                <div class="course-details">
                    <h5 class="title"><?php echo html_escape($course['title']); ?></h5>
                    <p class="instructors"><?php echo html_escape($course['short_description']); ?></p>
                    <?php echo render_star_rating($course['id'], $ci); ?>
                    <?php echo render_price($course); ?>
                </div>
            </div>
        </a>

        <div class="webui-popover-content">
            <div class="course-popover-content">
                <div class="last-updated">
                    <?php echo get_phrase('last_updater').' '.date('D, d-M-Y', $course['last_modified'] ?: $course['date_added']); ?>
                </div>
                <div class="course-title">
                    <a href="<?php echo $url; ?>"><?php echo html_escape($course['title']); ?></a>
                </div>
                <div class="course-meta">
                    <span><i class="fas fa-play-circle"></i> <?php echo $n_lessons.' '.get_phrase('lessons'); ?></span>
                    <span><i class="far fa-clock"></i> <?php echo $duration.' '.get_phrase('hours'); ?></span>
                    <span><i class="fas fa-closed-captioning"></i> <?php echo ucfirst($course['language']); ?></span>
                </div>
                <div class="course-subtitle"><?php echo html_escape($course['short_description']); ?></div>
                <div class="what-will-learn">
                    <ul>
                        <?php foreach (json_decode($course['outcomes'], true) ?: [] as $o): ?>
                        <li><?php echo html_escape($o); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
                <div class="popover-btns">
                    <?php if (is_purchased($course['id'])): ?>
                        <div class="purchased">
                            <a href="<?php echo site_url('home/my_courses'); ?>"><?php echo get_phrase('already_purchased'); ?></a>
                        </div>
                    <?php elseif ($course['is_free_course'] == 1): ?>
                        <?php $enrol_url = ($ci->session->userdata('user_login') == 1)
                            ? site_url('home/get_enrolled_to_free_course/'.$course['id']) : '#'; ?>
                        <a href="<?php echo $enrol_url; ?>" class="btn add-to-cart-btn big-cart-button"
                           onclick="handleEnrolledButton()"><?php echo get_phrase('get_enrolled'); ?></a>
                    <?php else: ?>
                        <button type="button"
                                class="btn add-to-cart-btn <?php if (in_array($course['id'], $cart_items)) echo 'addedToCart'; ?> big-cart-button-<?php echo $course['id']; ?>"
                                id="<?php echo $course['id']; ?>"
                                onclick="handleCartItems(this)">
                            <?php echo in_array($course['id'], $cart_items) ? get_phrase('added_to_cart') : get_phrase('add_to_cart'); ?>
                        </button>
                        <button type="button"
                                class="wishlist-btn <?php if ($ci->crud_model->is_added_to_wishlist($course['id'])) echo 'active'; ?>"
                                title="Add to wishlist" onclick="handleWishList(this)"
                                id="<?php echo $course['id']; ?>"><i class="fas fa-heart"></i></button>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
    <?php return ob_get_clean();
}

/**
 * Render 5-star rating row
 */
function render_star_rating($course_id, $ci) {
    $total = $ci->user_model->get_ratings('course', $course_id, true)->row()->rating;
    $n     = $ci->crud_model->get_ratings('course', $course_id)->num_rows();
    $avg   = ($n > 0) ? ceil($total / $n) : 0;
    $html  = '<div class="rating">';
    for ($i = 1; $i <= 5; $i++) {
        $html .= '<i class="fas fa-star'.($i <= $avg ? ' filled' : '').'"></i>';
    }
    $html .= '<span class="d-inline-block average-rating">'.$avg.'</span></div>';
    return $html;
}

/**
 * Render price block
 */
function render_price($course) {
    if ($course['is_free_course'] == 1) {
        return '<p class="price text-right" style="color:#27ae60;">'.get_phrase('free').'</p>';
    }
    if ($course['discount_flag'] == 1) {
        return '<p class="price text-right"><small>'.currency($course['price']).'</small>'.currency($course['discounted_price']).'</p>';
    }
    return '<p class="price text-right">'.currency($course['price']).'</p>';
}
?>

<script>
function handleWishList(elem) {
    $.ajax({
        url: '<?php echo site_url('home/handleWishList'); ?>',
        type: 'POST',
        data: { course_id: elem.id },
        success: function(response) {
            if (!response) {
                window.location.replace('<?php echo site_url('home/login'); ?>');
            } else {
                $(elem).toggleClass('active');
                $('#wishlist_items').html(response);
            }
        }
    });
}

function handleCartItems(elem) {
    var url1 = '<?php echo site_url('home/handleCartItems'); ?>';
    var url2 = '<?php echo site_url('home/refreshWishList'); ?>';
    $.ajax({
        url: url1, type: 'POST', data: { course_id: elem.id },
        success: function(response) {
            $('#cart_items').html(response);
            if ($(elem).hasClass('addedToCart')) {
                $('.big-cart-button-'+elem.id).removeClass('addedToCart')
                    .text('<?php echo get_phrase('add_to_cart'); ?>');
            } else {
                $('.big-cart-button-'+elem.id).addClass('addedToCart')
                    .text('<?php echo get_phrase('added_to_cart'); ?>');
            }
            $.ajax({ url: url2, type: 'POST', success: function(r){ $('#wishlist_items').html(r); } });
        }
    });
}

function handleEnrolledButton() {
    $.ajax({
        url: '<?php echo site_url('home/isLoggedIn'); ?>',
        success: function(response) {
            if (!response) window.location.replace('<?php echo site_url('home/login'); ?>');
        }
    });
}
</script>
