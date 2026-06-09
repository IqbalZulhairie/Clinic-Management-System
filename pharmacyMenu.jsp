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
    <h1>PHARMACY MENU</h1>
</main>
<!-- Contenedor -->
<ul id="accordion" class="accordion">
    <li>
        <div class="link"><i class="fa-solid fa-id-card"></i>Profile Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="pharmacyProfileUpdateForm.jsp">Update Profile</a></li>
            <li><a href="pharmacyPasswordUpdate.jsp">Change Password</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-capsules"></i>Medicine Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="pharmacyMedicineAdd.jsp">Add Medicine</a></li>
            <li><a href="pharmacyMedicineUpdate.jsp">Update Medicine</a></li>
            <li><a href="pharmacyMedicineDelete.jsp">Delete Medicine</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-credit-card"></i>Payment Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="pharmacyTreatmentReportbyDate.jsp">List of Treatments</a></li>
            <li><a href="pharmacyTreatmentPayment.jsp">Display Detail Treatment and Payment</a></li>
        </ul>
    </li>
    <li>
        <div class="link"><i class="fa-solid fa-chart-bar"></i>Report Menu<i class="fa fa-chevron-down"></i></div>
        <ul class="submenu">
            <li><a href="pharmacyMedicineReport.jsp">All Medicine Report</a></li>
            <li><a href="pharmacyMedicineReportbyCategory.jsp">Medicine Report by Medicine Category</a></li>
            <li><a href="pharmacyStockMedicineReport.jsp">Medicine Stock Report</a></li>
            <li><a href="pharmacyPaymentReportbyDate.jsp">Payment Report by Date</a></li>
        </ul>
    </li>
</ul>