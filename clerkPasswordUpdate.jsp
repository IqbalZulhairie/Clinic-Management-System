<link rel="stylesheet" type="text/css" href="style.css">
<link href="https://fonts.googleapis.com/css2?family=Fira+Sans:ital,wght@1,400&display=swap" rel="stylesheet">
<link
    rel="stylesheet"
    href="https://site-assets.fontawesome.com/releases/v6.5.2/css/all.css"
    >
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(function () {
        var Accordion = function (el, multiple) {
            this.el = el || {};
            this.multiple = multiple || false;

            // Variables privadas
            var links = this.el.find('.link');
            // Evento
            links.on('click', {el: this.el, multiple: this.multiple}, this.dropdown)
        }

        Accordion.prototype.dropdown = function (e) {
            var $el = e.data.el;
            $this = $(this),
                    $next = $this.next();

            $next.slideToggle();
            $this.parent().toggleClass('open');

            if (!e.data.multiple) {
                $el.find('.submenu').not($next).slideUp().parent().removeClass('open');
            }
            ;
        }

        var accordion = new Accordion($('#accordion'), false);
    });

</script>
<%@include file="header.jsp"%>
<main>
    <h1>CLERK MENU</h1>
</main>
<!-- Contenedor -->
<ul id="accordion" class="accordion">
    <li>
        <div class="link"><i class="fa-solid fa-id-card"></i>Profile Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="clerkProfileUpdateForm.jsp">Update Profile</a></li>
            <li><a href="clerkPasswordUpdate.jsp">Change Password</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-users"></i>Employee Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="clerkEmployeeRegister.jsp">Add Employee</a></li>
            <li><a href="clerkEmployeeDelete.jsp">Delete Employee</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-procedures"></i>Patient Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="clerkPatientRegister.jsp">Add New Patient</a></li>
            <li><a href="clerkPatientUpdate.jsp">Update Patient</a></li>
            <li><a href="clerkPatientDelete.jsp">Delete Patient</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-stethoscope"></i>Treatment Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="clerkTreatmentRegister.jsp">Register Patient Treatment</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-chart-bar"></i>Report Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="clerkPatientReport.jsp">Report of all Patients</a></li>
            <li><a href="clerkPatientReportbyDate.jsp">Report of Patient Registration by Date</a></li>
        </ul>
    </li>
</ul>