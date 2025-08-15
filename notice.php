<?php 


include("code/top.php");

 ?>
<meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
<meta name="description" content="Responsive Bootstrap 4 and web Application ui kit.">

<title>:: Oreo University Admin ::</title>
<link rel="icon" href="favicon.ico" type="image/x-icon">
<!-- Favicon-->
<link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
<!-- Dropzone Css -->
<link href="assets/plugins/dropzone/dropzone.css" rel="stylesheet">
<!-- Bootstrap Material Datetime Picker Css -->
<link href="assets/plugins/bootstrap-material-datetimepicker/css/bootstrap-material-datetimepicker.css" rel="stylesheet" />
<!-- Bootstrap Select Css -->
<link href="assets/plugins/bootstrap-select/css/bootstrap-select.css" rel="stylesheet" />
<!-- Custom Css -->
<link rel="stylesheet" href="assets/css/main.css">
<link rel="stylesheet" href="assets/css/color_skins.css">
<!-- Main Content -->
<section class="content">
    <div class="block-header">
        <div class="row">
            <div class="col-lg-7 col-md-6 col-sm-12">
                <h2>Noticeboard
               
                </h2>
            </div>
            <div class="col-lg-5 col-md-6 col-sm-12">                
                
                <ul class="breadcrumb float-md-right">
                    <li class="breadcrumb-item"><a href="index.php"><i class="zmdi zmdi-home"></i> CampusFlow</a></li>  
                     <li class="breadcrumb-item"><a href="javascript:void(0);">Noticeborad</a></li>                  
                    <li class="breadcrumb-item active">Manage Noticeboard</li>

                </ul>                
            </div>
        </div>
    </div>
    <div class="container-fluid">
        <div class="row clearfix">
            
          
<?php   



$sql="SELECT * FROM `addnotice` ORDER by id DESC";
$run=mysqli_query($con,$sql);


while ($row=mysqli_fetch_assoc($run)) {
    // code...

    echo '



            <div class="col-lg-6 col-md-12">
                <div class="card">
                    <div class="header">
                        <h2><strong>Department:</strong> '.$row['department'].'</h2>
                        <small>Created by Admin at: '.$row['date'].'</small>


';


if ($_SESSION['role']=="admin") {
    


echo '
                        <ul class="header-dropdown">                            
                             <a href="code/delete.php?id='.$row['id'].'&tbl=addnotice&url=noticeboard.php" onclick="return confirm(`are you sure ?`);"><span class="badge badge-primary"><i class="zmdi zmdi-delete"></i>

                         </i></span></a>
                          <a href="edit-notice.php?id='.$row['id'].'" class="badge badge-primary">
                                        <i class="zmdi zmdi-edit"></i></a>
                        </ul>

                        ';
}





echo '

                    </div>


<center>
                    <img class="rounded avtar-small" src="'.$row['img'].'"  style="width:98%;height:300px;" alt=""></center>
                    <div class="body">
                        <h6>'.$row['title'].'</h6>
                        <p class="m-b-0">'.$row['description'].'
                        </p>
                    </div>
                </div>
            </div>

';

}
?>



        </div>
    </div>
</section>
<!-- Jquery Core Js --> 
<script src="assets/bundles/libscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 
<script src="assets/bundles/vendorscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 

<script src="assets/bundles/mainscripts.bundle.js"></script>
</body>

<!-- Mirrored from thememakker.com/templates/oreo/university/html/noticeboard.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Feb 2024 04:58:02 GMT -->
</html>