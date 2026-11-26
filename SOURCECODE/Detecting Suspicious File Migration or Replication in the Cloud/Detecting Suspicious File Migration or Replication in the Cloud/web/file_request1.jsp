<%@page import="javax.swing.JDialog"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.io.*"%>
<%@ page import="java.util.*"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<title>Threshold Cryptography Based Data Security in Cloud Computing</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<script type="text/javascript">

</script>
</head>

<body>

<%
java.util.Date now = new java.util.Date();
	 String DATE_FORMAT1 = "dd/MM/yyyy";
	 SimpleDateFormat sdf1 = new SimpleDateFormat(DATE_FORMAT1);
     String strDateNew1 = sdf1.format(now);
String u3=(String)session.getAttribute("u3");
Connection con=null;
String name=(String)session.getAttribute("sname");
String f_fid=request.getQueryString();
String arights=request.getParameter("arw");
String afid=request.getParameter("fid");
String auid=request.getParameter("uid");



String userid=(String)session.getAttribute("u");
PreparedStatement psmt1=null;
System.out.println(arights);
FileInputStream fis;

try{
    
   Class.forName("com.mysql.jdbc.Driver");
	Connection cona = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	Statement staa = cona.createStatement();	
	String cspprivatekey=null;
         String qrya="select * from userrequests where fid='"+afid+"' and uid='"+auid+"'";
		ResultSet rsa =staa.executeQuery(qrya);
	if(rsa.next())
	{ 
                    
                 //JOptionPane.showMessageDialog(null, "Request is Alerady Done");
                       response.sendRedirect("file_request.jsp?mes=success");            
                  
                }else{
    
    
    
    
    
    
    
con=databasecon.getconnection();


psmt1=con.prepareStatement("insert into userrequests(fid,uid,ar,datee,status) values(?,?,?,?,'no')");
psmt1.setString(1,afid);
psmt1.setString(2,auid);
psmt1.setString(3,arights);
psmt1.setString(4,strDateNew1);

psmt1.executeUpdate();
response.sendRedirect("file_request.jsp?message=success");

}}
catch(Exception ex)
{

out.println("Error in connection : "+ex);

}

%>

</body>
</html>