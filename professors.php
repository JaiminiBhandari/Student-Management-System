<?php 

include("code/top.php");
 ?>
    <div class="breadcumb-wrapper" data-bg-src="assets/img/bg/breadcumb-bg.jpg" data-overlay="title" data-opacity="8">
        <div class="breadcumb-shape" data-bg-src="assets/img/bg/breadcumb_shape_1_1.png"></div>
        <div class="shape-mockup breadcumb-shape2 jump d-lg-block d-none" data-right="30px" data-bottom="30px"><img
                src="assets/img/bg/breadcumb_shape_1_2.png" alt="shape"></div>
        <div class="shape-mockup breadcumb-shape3 jump-reverse d-lg-block d-none" data-left="50px" data-bottom="80px">
            <img src="assets/img/bg/breadcumb_shape_1_3.png" alt="shape"></div>
        
    </div>
    <div class="team-area overflow-hidden space">
        <div class="container">
            <div class="row align-items-center gy-4">
               

              
               
<?php   



$sql="select * from `teacher`;";
$run=mysqli_query($con,$sql);


while ($row=mysqli_fetch_assoc($run)) {
    // code...

    echo '
                                           <div class="col-sm-6 col-lg-4 col-xl-3">
                    <div class="team-card style3">
                        <div class="team-img-wrap">
                            <div class="team-img"><img src="admin/'.$row['photo'].'" alt="Team"></div>
                        </div>
                        <div class="team-hover-wrap">
                            <div class="team-social"></i></a>
                                <div class="th-social"><a target="_blank"
                                        </a></div>
                            </div>
                            <div class="team-content">
                                <h3 class="team-title"><a href="team-details.html">'.$row['first_name'].' '.$row['last_name'].'</a></h3><span
                                    class="team-desig">Professors</span>
                            </div>
                            <div class="team-info"><span><i class="fal fa-file-check"></i>'.$row['department'].'</span> <span>
                            <i class="fa-light fa-users"></i>Students 60+</span></div>
                        </div>
                    </div>
                </div>


';

}

?> 
               
               
                
            </div>
        </div>
    </div>
    
   <?php 

include("code/footer.php");
 ?>