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
                <h1 class="breadcumb-title">Contact Us</h1>
                <ul class="breadcumb-menu">
                    <li><a href="index.php">Home</a></li>
                    <li>Contact Us</li>
                </ul>
            </div>
        </div>
    </div>
    <div class="space" id="contact-sec">
        <div class="container">
            <div class="map">
                <div class="map"><iframe <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3705.610645168435!2d72.15056957527693!3d21.756615280081085!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x395f5a71debc932f%3A0x559b68ba35316a59!2sSsccs%20(Shree%20Swaminarayan%20College%20Of%20Computer%20Science%20)!5e0!3m2!1sen!2sin!4v1711599138148!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
        </iframe></div>
            </div>
            <div class="row">
                <div class="col-xl-5 mb-30 mb-xl-0">
                    <div class="me-xxl-5 mt-60">
                        <div class="title-area mb-25">
                            <h2 class="border-title h3">Have Any Questions?</h2>
                        </div>
                        <p class="mt-n2 mb-25">Have a inquiry or some feedback for us? Fill out the form<br>below to
                            contact our team.</p>
                        <div class="contact-feature">
                            <div class="contact-feature-icon"><i class="fal fa-location-dot"></i></div>
                            <div class="media-body">
                                <p class="contact-feature_label">Our Address</p><a
                                    href="../../../../external.html?link=https://www.google.com/maps"
                                    class="contact-feature_link">Q543+J7R, Sardar Nagar,<br> Bhavnagar, 
                                    Gujarat 364001</a>
                            </div>
                        </div>
                        <div class="contact-feature">
                            <div class="contact-feature-icon"><i class="fal fa-phone"></i></div>
                            <div class="media-body">
                                <p class="contact-feature_label">Phone Number</p><a href="tel:+011456586986"
                                    class="contact-feature_link">Mobile:<span>(+65) - 48596 - 5789</span></a> <a
                                    href="tel:+011456586986" class="contact-feature_link">Phone: <span>(+00) - 12543 -
                                        4165</span></a>
                            </div>
                        </div>
                        <div class="contact-feature">
                            <div class="contact-feature-icon"><i class="fal fa-clock"></i></div>
                            <div class="media-body">
                                <p class="contact-feature_label">Opning Hours</p><span
                                    class="contact-feature_link">Monday - Friday: 09:00 - 20:00</span> <span
                                    class="contact-feature_link">Sunday & Saturday: 10:30 - 22:00</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xl-7">
                    <div class="contact-form-wrap" data-bg-src="assets/img/bg/contact_bg_1.png"><span
                            class="sub-title">Contact With Us!</span>
                        <h2 class="border-title">Get in Touch</h2>
                        <p class="mt-n1 mb-30 sec-text">Lorem ipsum dolor sit amet adipiscing elit, sed do eiusmod
                            tempor eiusmod tempor incididunt ut labore et dolore magna aliqua.</p>



                        <form  enctype="multipart/form-data"
                            method="POST" >
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group"><input type="text" class="form-control style-white"
                                            name="name" id="name" placeholder="Your Name*" required> <i class="fal fa-user"></i>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group"><input type="email" class="form-control style-white"
                                            name="email" id="email" placeholder="Email Address*" required> <i
                                            class="fal fa-envelope"></i></div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group"><select name="subject" id="subject"
                                            class="single-select nice-select form-select style-white" required>
                                            <option value="" disabled="disabled" selected="selected" hidden>Select
                                                Subject*</option>
                                            <option value="Web Design">Web Design</option>
                                            <option value="Web Development">Web Development</option>
                                            <option value="Engine Diagnostics">Engine Diagnostics</option>
                                            <option value="Digital Marketing">Digital Marketing</option>
                                        </select></div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group"><input type="tel" class="form-control style-white"
                                            name="number" id="number" placeholder="Phone Number*" required> <i
                                            class="fal fa-phone"></i></div>
                                </div>

                                  <div class="col-md-12">
                                    <div class="form-group"><input type="file" class="form-control style-white"
                                            name="f_f"  > <i
                                            class="fal fa-image"></i></div>
                                </div>
                                <div class="col-12">
                                    <div class="form-group"><textarea required name="message" id="message" cols="30" rows="3"
                                            class="form-control style-white"
                                            placeholder="Write Your Message*"></textarea> <i class="fal fa-pen"></i>
                                    </div>
                                </div>
                                <div class="form-btn col-12 mt-10"><button class="th-btn" type="submit" name="submit">Send Message<i class="fas fa-long-arrow-right ms-2"></i></button></div>
                            </div>
                            <p class="form-messages mb-0 mt-3"></p>
                        </form>

                        <?php 


if (isset($_POST['ms'])) {
    # code...
    extract($_POST);


 $img=$_FILES['f_f']['tmp_name'];
   $path="admin/media/".$_FILES['f_f']['name'];
      $path1="media/".$_FILES['f_f']['name'];
    if(move_uploaded_file($img,$path)){
       
   }  else{

    $path1="media/user.png";
   }


$sql="INSERT INTO `feedback` (`id`, `name`, `message`, `gmail`, `mobile`, `subject`,`img`) VALUES (NULL, '$name', '$message', '$email', '$number', '$subject','$path1');";
  


$run=mysqli_query($con,$sql);


if ($run) {
    # code...

  echo "<script>alert('Thanks for successuly');
window.location.href='contact.php';

  </script>";


}
}

                         ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <?php 

include("code/footer.php");
 ?>