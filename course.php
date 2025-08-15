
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
                <h1 class="breadcumb-title">Courses</h1>
                <ul class="breadcumb-menu">
                    <li><a href="index.php">Home</a></li>
                    <li>Courses</li>
                </ul>
            </div>
        </div>
    </div>
    <section class="space-top space-extra-bottom">
        <div class="container">
            <div class="th-sort-bar">
                <div class="row justify-content-between align-items-center">
                   
                   
                </div>
            </div>
            <div class="tab-content" id="nav-tabContent">
                <div class="tab-pane fade active show" id="tab-grid" role="tabpanel" aria-labelledby="tab-course-grid">
                    <div class="row gy-4 mb-30">
                        




<?php   



$sql="select * from `department`;";
$run=mysqli_query($con,$sql);


while ($row=mysqli_fetch_assoc($run)) {
    // code...

    echo '







                <div class="col-md-6 col-lg-4">
                    <div class="course-box">
                        <div class="course-img"><img src="admin/'.$row['img'].'" alt="img" style="height:250px;width:500px;"> <span
                                class="tag"><i class="fas fa-clock"></i> '.$row['year'].' years</span></div>
                        <div class="course-content">
                            <div class="course-rating">
                                <div class="star-rating" role="img" aria-label="Rated 4.00 out of 5"><span
                                        style="width:79%">Rated <strong class="rating">4.00</strong> out of 5</span>
                                </div>(4.7)
                            </div>
                            <h3 class="course-title"><a href="course-details.html">'.$row['dept_name'].'</a></h3>
                            <div class="course-meta"><span><span>
                            <i   class="fal fa-user"></i>'.$row['no_of_students'].'</span> <span>
                                        </span></div>
                            <div class="course-author">
                                <div class="author-info"> <a
                                        href="course.html" class="author-name"> </a></div>
                                
                            </div>
                        </div>
                    </div>
                </div>


                           



';
}
?>

























                    </div>
                </div>
            </div>

        </div>
    </section>

     <?php 

include("code/footer.php");
 ?>