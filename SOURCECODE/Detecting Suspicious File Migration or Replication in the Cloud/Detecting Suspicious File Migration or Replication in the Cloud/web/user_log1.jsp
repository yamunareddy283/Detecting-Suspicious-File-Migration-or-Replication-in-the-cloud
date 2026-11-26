<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String pass=null,uid=null;
try
{
String a = request.getParameter("uid");
String b= request.getParameter("pass");
String dtype = request.getParameter("utype");
String name=null,u=null;


			Class.forName("com.mysql.jdbc.Driver");	
	Connection	 con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
Statement st = con.createStatement();

String sss = "select * from user where userid='"+a+"' && pass='"+b+"' and utype='"+dtype+"'";

ResultSet rs=st.executeQuery(sss);
if(rs.next())
{
        try
	{
	
			Class.forName("com.mysql.jdbc.Driver");	
		Connection	con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
Statement st1 = con1.createStatement();

String sss1 = "select * from user where userid='"+a+"' && pass='"+b+"' and utype='"+dtype+"'";

ResultSet rs1=st1.executeQuery(sss1);
while(rs1.next())
{
u=rs1.getString("uid");
name=rs1.getString("name");

//pass=rs1.getString("password");
//uid=rs1.getString("uid");
}
session.setAttribute("name",name);
session.setAttribute("u",u);
//session.setAttribute("pass",pass);
//session.setAttribute("uid",uid);
}
catch(Exception e2)
{
out.println(e2.getMessage());
}
        if(dtype.equals("Owner"))
        {
           
response.sendRedirect("user_home.jsp");
        }else
        {
            response.sendRedirect("user1_home.jsp");
        }
}
else
{
response.sendRedirect("user_log.jsp?message=fail");
}
}
catch(Exception e1)
{
out.println(e1.getMessage());
}

%>