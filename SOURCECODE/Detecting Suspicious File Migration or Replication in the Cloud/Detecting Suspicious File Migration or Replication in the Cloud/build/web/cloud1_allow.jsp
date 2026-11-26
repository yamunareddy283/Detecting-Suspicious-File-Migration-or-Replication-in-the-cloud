<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%
String fid=request.getQueryString();

try
{
	Class.forName("com.mysql.jdbc.Driver");	
		Connection	con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Statement st = con.createStatement();	
	String a="allowed";

    String qry="update filestore set status='"+a+"' where fid='"+fid+"'";
		st.executeUpdate(qry);
response.sendRedirect("cloud1_home.jsp");
}
catch(Exception e1)
{
out.println(e1.getMessage());
}


%>