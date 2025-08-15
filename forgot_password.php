<?php 
session_start();
include('code/connection.php');

 ?>

<!doctype html>
<html class="no-js " lang="en">

<!-- Mirrored from thememakker.com/templates/oreo/university/html/forgot-password.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Feb 2024 04:57:55 GMT -->
<head>
<meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <meta name="description" content="Responsive Bootstrap 4 and web Application ui kit.">

    <title>CampusFlow</title>
    <!-- Favicon-->
    <link rel="icon" href="favicon.ico" type="image/x-icon">
    <!-- Custom Css -->
    <link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/css/main.css">
    <link rel="stylesheet" href="assets/css/authentication.css">
    <link rel="stylesheet" href="assets/css/color_skins.css">
</head>

<body class="theme-blush authentication sidebar-collapse">
<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top navbar-transparent">
    <div class="container">        
        <div class="navbar-translate n_logo">
           
            <button class="navbar-toggler" type="button">
                <span class="navbar-toggler-bar bar1"></span>
                <span class="navbar-toggler-bar bar2"></span>
                <span class="navbar-toggler-bar bar3"></span>
            </button>
        </div>
               <div class="navbar-collapse">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a href="index.php"> <i class="zmdi zmdi-home" style="font-size:20px;">     Home</i></a>
                </li>
                
            </ul>
        </div>
    </div>
</nav>
<!-- End Navbar -->
<div class="page-header">
    <div class="page-header-image" style="background-image:url(assets/images/login.jpg)"></div>
    <div class="container">
        <div class="col-md-12 content-center">
            <div class="card-plain">
               









                <form class="form" method="post" action="#">
                    <div class="header">
                        <div class="logo-container">
                            <img src="assets/images/logo.svg" alt="">
                        </div>
                        <h5>Forgot Password?</h5>
                        <span>Enter your new password to reset your password.</span>
                    </div>
                    <div class="content">
                        <div class="input-group">
                            <input type="text" class="form-control" placeholder="Enter New Password" name="gm">
                            <span class="input-group-addon">
                               
                            </span>
                        </div>

                    </div>
                     <div class="content">
                        <div class="input-group">
                            <input type="text" class="form-control" placeholder="Confirem Password" name="mobi">
                            <span class="input-group-addon">
                                
                            </span>
                        </div>
                        
                    </div>
                    <div class="footer text-center">
                        <button href="index.html" class="btn btn-primary btn-round btn-lg btn-block waves-effect waves-light" type="submit" name="submit">SUBMIT</button>
                        
                    </div>
                </form>























                <?php if (isset($_POST['submit'])) {



                    # code...
                    extract($_POST);


$sql="SELECT * FROM `admin` WHERE mobile='$mobi' and gmail='$gm';";
$run=mysqli_query($con,$sql);

$total=mysqli_num_rows($run);





$row=mysqli_fetch_assoc($run);

if ($total>=1) {
    # code...

$_SESSION['id']=$row['id'];

$id=$row['user_id'];



// $sql="select * from  `teacher` where id=$id;";
// $run=mysqli_query($con,$sql);
// $row1=mysqli_fetch_assoc($run);

// $_SESSION['img']=$row1['photo'];


// $_SESSION['role']=$row['role'];

// $_SESSION['gmail']=$row['gmail'];
// $_SESSION['user_id']=$row['user_id'];


// if ($row['role']=="student") {
//     # code...
// echo "<script>

// window.location.href='index.php';
// </script>";
// }elseif ($row['role']=="staff") {
//     # code...
// echo "<script>

// window.location.href='index.php';
// </script>";
// }elseif ($row['role']=="admin") {
//     # code...
// echo "<script>

// window.location.href='index.php';
// </script>";

// }

// window.location.href='index.php';
// </script>";



echo "<script>

 window.location.href='app.php';
 </script>";


}else{

                    echo "<script>alert('Not metch user');</script>";

}



                } ?>





            </div>
        </div>
    </div>
   
</div>

<!-- Jquery Core Js -->
<script src="assets/bundles/libscripts.bundle.js"></script>
<script src="assets/bundles/vendorscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 
<script>
   $(".navbar-toggler").on('click',function() {
    $("html").toggleClass("nav-open");
});
</script>
</body>

<!-- Mirrored from thememakker.com/templates/oreo/university/html/forgot-password.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Feb 2024 04:57:55 GMT -->
</html>