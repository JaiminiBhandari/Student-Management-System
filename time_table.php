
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
                <h1 class="breadcumb-title">Time Table</h1>
                <ul class="breadcumb-menu">
                    <li><a href="index.php">Home</a></li>
                    <li>Time Table</li>
                </ul>
            </div>
        </div>
    </div>
<br>
<select onChange="go1(this.value)" class="w-auto">

    

<?php   



$sql="SELECT * FROM `period`";
$run=mysqli_query($con,$sql);


while ($row1=mysqli_fetch_assoc($run)) {
    // code...

    echo '

                                    <option value="admin/'.$row1['img'].'">'.$row1['department'].' '.$row1['sem'].' :> '.$row1['date'].'</option>
                                    ';
                                }
                                ?>
</select>

    <script type="text/javascript">
        
        function go1(val){

window.location.href='time_table.php?img='+val;
          // alert(val);
        }
    </script>



<?php if (!$_GET['img']=='') {
 $sr= $_GET['img']; }else { 
  $sr= 'admin/media/time_table/time tb.avif'; 
} ?>

<img src="<?php echo($sr); ?>" style="margin: 30px;width: 96%;height: 90vh;">

     <?php 

include("code/footer.php");
 ?>