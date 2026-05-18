<div class="notifications-box menu-icon-box">
    <div class="icon">
        <a href="<?php echo site_url('home/my_notifications'); ?>"><i class="far fa-bell"></i></a>
        <span class="number">4</span>
    </div>
    <div class="dropdown notifications-list-dropdown corner-triangle top-right">
        <div class="notifications-head">
            <?php echo get_phrase('notifications'); ?>
        </div>
        <div class="list-wrapper">
            <div class="notification-list">
                <ul>
                    <li>
                        <a href="<?php echo site_url('home/my_notifications'); ?>">
                            <div class="notification clearfix">
                                <div class="notification-image">
                                    <img src="<?php echo base_url().'assets/frontend/img/author.jpg';?>" alt="" class="img-fluid">
                                </div>
                                <div class="notification-details">
                                    <p class="notification-text">
                                        Daragh Walsh bëri një njoftim: <b>Kontrolloni lëndët që dëshironi të mësoni në formularin e mëposhtëm.</b>
                                    </p>
                                    <p class="notification-time">14 ditë më parë</p>
                                </div>
                                <div class="mark-as-read" data-toggle="tooltip" data-placement="bottom" title="Mark as Read"></div>
                            </div>
                        </a>
                    </li>

                    <li>
                        <a href="<?php echo site_url('home/my_notifications'); ?>">
                            <div class="notification clearfix">
                                <div class="notification-image">
                                    <img src="<?php echo base_url().'assets/frontend/img/author.jpg';?>" alt="" class="img-fluid">
                                </div>
                                <div class="notification-details">
                                    <p class="notification-text">
                                        Daragh Walsh bëri një njoftim: <b>Kontrolloni lëndët që dëshironi të mësoni në formularin e mëposhtëm.</b>
                                    </p>
                                    <p class="notification-time">14 ditë më parë</p>
                                </div>
                                <div class="mark-as-read marked"></div>
                            </div>
                        </a>
                    </li>

                    <li>
                        <a href="<?php echo site_url('home/my_notifications'); ?>">
                            <div class="notification clearfix">
                                <div class="notification-image">
                                    <img src="<?php echo base_url().'assets/frontend/img/author.jpg';?>" alt="" class="img-fluid">
                                </div>
                                <div class="notification-details">
                                    <p class="notification-text">
                                        Daragh Walsh bëri një njoftim: <b>Kontrolloni lëndët që dëshironi të mësoni në formularin e mëposhtëm.</b>
                                    </p>
                                    <p class="notification-time">14 ditë më parë</p>
                                </div>
                                <div class="mark-as-read" data-toggle="tooltip" data-placement="bottom" title="Mark as Read"></div>
                            </div>
                        </a>
                    </li>

                    <li>
                        <a href="<?php echo site_url('home/my_notifications'); ?>">
                            <div class="notification clearfix">
                                <div class="notification-image">
                                    <img src="<?php echo base_url().'assets/frontend/img/author.jpg';?>" alt="" class="img-fluid">
                                </div>
                                <div class="notification-details">
                                    <p class="notification-text">
                                        Daragh Walsh bëri një njoftim: <b>Kontrolloni lëndët që dëshironi të mësoni në formularin e mëposhtëm.</b>
                                    </p>
                                    <p class="notification-time">14 ditë më parë</p>
                                </div>
                                <div class="mark-as-read" data-toggle="tooltip" data-placement="bottom" title="Mark as Read"></div>
                            </div>
                        </a>
                    </li>

                </ul>
            </div>
            <div class="notifications-footer clearfix">
                <button type="button" class="mark-all-read"><?php echo get_phrase('mark_all_as_read'); ?></button>
                <a href="<?php echo site_url('home/my_notifications'); ?>" class="float-right"><?php echo get_phrase('see_all'); ?> <i class="fas fa-chevron-right"></i></a>
            </div>
        </div>
        <div class="empty-box text-center d-none">
            <p><?php echo get_phrase('no_notifications'); ?>.</p>
        </div>
    </div>
</div>
