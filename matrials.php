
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
                <h1 class="breadcumb-title">Our Material</h1>
                <ul class="breadcumb-menu">
                    <li><a href="index.php">Home</a></li>
                    <li>Material</li>
                </ul>
            </div>
        </div>
        </div>
    </div>
<br>
<div class="col-lg-12 col-md- col-sm-12">                         
                                  <select class="form-control"  onChange="go1(this.value)">
                                    <option value="">-- Department --</option>


<?php   




$sql="SELECT * FROM `department`";
$run=mysqli_query($con,$sql);


while ($row1=mysqli_fetch_assoc($run)) {
    // code...

    echo '

                                    <option >'.$row1['dept_name'].'</option>
                                    ';
                                }
                                ?>


                                </select>
 <script type="text/javascript">
        
        function go1(val){

window.location.href='matrials.php?cource='+val;
          // alert(val);
        }
    </script>
                            </div>
                            <br><br>


<?php   




if (!$_GET['cource']=="") {
    # code...




    $dp=$_GET['cource'];
$sql = "SELECT * FROM `matrials` where department='$dp';";

}else{

$sql = "SELECT * FROM `matrials`;";

}


$run = mysqli_query($con, $sql);

$count = 0; // Initialize a counter variable

while ($row = mysqli_fetch_assoc($run)) {
    // Increment the counter
    $count++;

    // Start a new row if the count is divisible by 3
    if ($count % 3 == 1) {
        echo '<div class="row">';
    }
    
    // Output the content for each item
    echo '


    <div class="col-md-4">
        <a href="admin/'.$row['assignment'].'" download>
        <div class="th-blog blog-single style2">
            <div class="blog-img" ><img src="assets/img/blog/pdf.png" alt="Blog Image" style="height:400px;"></div>
            <div class="blog-content">
                <div class="blog-meta">
                    <a class="author"><i class="fa-light fa-user"></i>'.$row['teacher'].'</a>
                     <a href=""><i class="fa-light fa-clock"></i>'.$row['date'].'</a></div>
                <h4 class="box-title">'.$row['title'].'</h4>
                <h3 class="box-title">SUBJECT: '.$row['subject'].'</h3>
                <h3 class="box-title">SEM: '.$row['sem'].'</h3>
            </div>
        </div>

        </a>
    </div>';

    // End the row if the count is divisible by 3 or if it's the last iteration
    if ($count % 3 == 0 || $count == mysqli_num_rows($run)) {
        echo '</div>'; // Close the row
    }
}
?>


<center>

<h3>No more Data Available</h3>

</center>
     <?php 

include("code/footer.php");
 ?>