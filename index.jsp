<html>
    <head>
        <title>
            Password Generator App
        </title>
        <style>
            *{
                font-size:40px;
                text-align: center;

            }
            body{
                background-color: azure;
            }
            .fc{
                border: solid;
                padding: 2%;
                width: 70%;
                margin: auto;
                border-radius:30px;
            }
            input[type = checkbox]
            {
                height: 30px;
                width: 3%;
            }
        </style>
    </head>
    <body>
        <h1>Password Generator App</h1>
        <div class = "fc">
            <form>
                <label>Select Password Length</label>
                <select name = "pwl">
                    <option name = "6">6</option>
                    <option name = "7">7</option>
                    <option name = "8">8</option>
                    <option name = "9">9</option>
                    <option name = "10">10</option>
                    <option name = "11">11</option>
                    <option name = "12">12</option>
                </select>
                <br/><br/>

                <input type = "checkbox"
                    name = "uc"
                />UpperCase
                <input type = "checkbox"
                    name = "di"
                />Digit
                <input type = "checkbox"
                    name = "sp"
                />Special Characters
                <br/>
                <br/>
                <input type = "submit"
                    value="Generator Password"
                    name = "btn"
                />
            </form>
        </div>
        <br/>
            <%
                if(request.getParameter("btn")!=null)
                {
                    int pwl = Integer.parseInt(request.getParameter("pwl"));
                    String text = "abcdefghijklmnopqrstuvwxyz";

                        if(request.getParameter("uc")!= null)
                            text = text + text.toUpperCase();
                        if(request.getParameter("di")!= null)
                            text = text + "0123456789";
                        if(request.getParameter("sp")!= null)
                            text = text + "!@#$%^&*(){}:<>";
                        
                        String pw = "";
                        for(int i = 1;i <= pwl ; i++)
                        {
                            int r =(int)(Math.random()*text.length());
                            pw = pw + text.charAt(r);
                        }
                        out.println(pw);                       
                }
            %>
    </body>
</html>