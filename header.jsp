<link href="https://fonts.googleapis.com/css2?family=Fira+Sans:ital,wght@1,400&display=swap" rel="stylesheet">
<link
    rel="stylesheet"
    href="https://site-assets.fontawesome.com/releases/v6.5.2/css/all.css"
    >
<header>
    <nav>
        <div class="header-content">
            <div class="logo">
                <img src="pic/header.png" alt="#" height="60px;">
            </div>
            <div class="user-info">
                <%
                    //display session
                    String Name = (String) session.getAttribute("Name");
                    String Type = (String) session.getAttribute("Type");
                    if(Name != null && Type != null){
                        if(Type.equals("C"))
                        out.println("Clerk Name : "+ Name);
                        if(Type.equals("D"))
                        out.println("Doctor Name : "+ Name);
                        if(Type.equals("P"))
                        out.println("Pharmacy Name : "+ Name);
                    }
                %>
            </div>
            <div class="logout">
                <button class="log" name="submit" type="button" onclick="window.location.href = 'logout.jsp'">
                    <i class="fa-solid fa-right-from-bracket"></i>Logout 
                </button>
            </div>
        </div>


    </nav>
</header>
<style>
    * {
        box-sizing: border-box;
    }
    .header-content {
        display: grid;
        grid-template-columns: auto auto auto;
        align-items: center;
    }
    .logo {
        justify-self: start;
    }

    .user-info {
        justify-self: center;
        padding-right: 30px;
    }

    .logout {
        justify-self: end;
        padding-right: 20px;
    }
    .log {
        display: inline-block;
        padding: 7px 20px;
        font-size: 16px;
        letter-spacing: 1px;
        text-decoration: none;
        border-radius: 5px;
        color: #4CAF50;
        outline: none;
        border: 1px solid #ffffff;
        transition: .3s;
        -webkit-transition: .3s;
        cursor: pointer;
    }

    .log:hover {
        color: #ffffff;
        background: #4CAF50;
    }
    /* Header style */
    header {
        display: grid;
        align-items: center;
        padding: 1rem;
        /* Background color and text color */
        background-color: white; /*  background */
        vertical-align: middle;
        color: #4CAF50;
        font-family: Arial, Helvetica, sans-serif;
        font-weight: 900;
        font-size: 16px;
        text-transform: uppercase;

        /* Padding and margin */
        padding: 5px;
        /*padding-top: 5px;
        
        /* Box shadow */
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); /* Add a subtle box shadow to the header */
    }


</style>