<?php 

include("code/top.php");
 ?>
    <div class="breadcumb-wrapper" data-bg-src="assets/img/bg/breadcumb-bg.jpg" data-overlay="title" data-opacity="8">
        <div class="breadcumb-shape" data-bg-src="assets/img/bg/breadcumb_shape_1_1.png"></div>
        <div class="shape-mockup breadcumb-shape2 jump d-lg-block d-none" data-right="30px" data-bottom="30px"><img
                src="assets/img/bg/breadcumb_shape_1_2.png" alt="shape"></div>
        <div class="shape-mockup breadcumb-shape3 jump-reverse d-lg-block d-none" data-left="50px" data-bottom="80px">
            <img src="assets/img/bg/breadcumb_shape_1_3.png" alt="shape"></div>
        <div class="container">
            <div class="breadcumb-content text-center">
                <h1 class="breadcumb-title">Event Details</h1>
                <ul class="breadcumb-menu">
                    <li><a href="index.php">Home</a></li>
                    <li>Event Details</li>
                </ul>
            </div>
        </div>
    </div>
    <section class="space-top space-extra-bottom">
        <div class="container">
            <div class="row">
                <div class="col-xxl-12 col-lg-12">
                   













<?php   



$sql="select * from `event`;";
$run=mysqli_query($con,$sql);


while ($row=mysqli_fetch_assoc($run)) {
    // code...

    echo '


                    <div class="event-details-wrap">
                        <div class="event-img"><img src="admin/'.$row['img'].'" alt="Event Image" style="width:100%;height:550px;"></div>
                        <h3 class="h3 mt-n2">'.$row['title'].'</h3>
                        <p class="mb-30">'.$row['description'].'</p>

                    </div>

                    ';

                }
                ?>






















                </div>

            </div>
        </div>
    </section>
   <?php 

include("code/footer.php");
 ?>