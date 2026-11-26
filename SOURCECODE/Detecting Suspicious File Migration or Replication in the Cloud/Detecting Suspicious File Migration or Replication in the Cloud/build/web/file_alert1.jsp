<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String aid=request.getQueryString();


String o="old";

try
{

			Class.forName("com.mysql.jdbc.Driver");	
		Connection	con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");

PreparedStatement ps=con.prepareStatement("update tpa_alert set status='"+o+"' where aid='"+aid+"'");
ps.executeUpdate();
response.sendRedirect("file_alert.jsp");

}
catch(Exception e1)
{
out.println(e1.getMessage());
}


%>