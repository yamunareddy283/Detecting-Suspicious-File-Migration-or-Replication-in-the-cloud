<%@page import="CloudConnections.Cloudproxy3"%>
<%@page import="CloudConnections.Cloudproxy2"%>
<%@page import="CloudConnections.Cloudproxy1"%>
<%@page import="Action.AES"%>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<title>multi cloud</title>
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

String fkey=(String)session.getAttribute("fkey");

String a="C:\\Documents\\Fragments\\file1.txt";
String b="C:\\Documents\\Fragments\\file2.txt";
String c="C:\\Documents\\Fragments\\file3.txt";

FileInputStream fis=null;
       String b1=AES.encrypt(request.getParameter("b1"), fkey);
            String b2=AES.encrypt(request.getParameter("b2"), fkey);
            String b3=AES.encrypt(request.getParameter("b3"), fkey);
    
File image=new File(a);
File image1=new File(b);
File image2=new File(c);


//String m="on process";
String ser=(String)session.getAttribute("ser");


String u=(String)session.getAttribute("u");
String name=(String)session.getAttribute("name");
String f=(String)session.getAttribute("f");
String kbs=(String)session.getAttribute("kbs");

String tfid=(String)session.getAttribute("tfid");

String m="not_verified";

String x="s1";
String y="s2";
String z="s3";


Connection con=null,con1=null,con2=null;
PreparedStatement psmt1=null,psmt2=null,psmt3=null;
System.out.println("applied key is "+fkey);

try{

   
       
     
    
    
    
			Class.forName("com.mysql.jdbc.Driver");	
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
psmt1=con.prepareStatement("insert into tpafile(fileid,uid,name,fname,fsize,b1,b2,b3,fkey,date,status) values(?,?,?,?,?,?,?,?,?,?,?)");
psmt1.setString(1,tfid);
psmt1.setString(2,u);
psmt1.setString(3,name);
psmt1.setString(4,f);
psmt1.setString(5,kbs);
psmt1.setString(6,b1);
psmt1.setString(7,b2);
psmt1.setString(8,b3);
psmt1.setString(9,fkey);
psmt1.setString(10,strDateNew1);

psmt1.setString(11,m);



psmt1.executeUpdate();

 new Cloudproxy1().upload(image, "file1");
  new Cloudproxy2().upload(image1, "file2");
  new Cloudproxy3().upload(image2, "file3");

}
catch(Exception ex)
{

out.println("Error in connection : "+ex);
ex.printStackTrace();

}

	response.sendRedirect("file_upload.jsp?message=success");

	
%>

</body>
</html>