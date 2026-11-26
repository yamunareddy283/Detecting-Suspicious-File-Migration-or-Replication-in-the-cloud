<%@ page import="java.sql.*"%>
<%@ page import="java.io.*"%>
<%@ page import="java.util.*"%>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%

String u=(String)session.getAttribute("u");
File file = new File("C:\\Documents\\Fragments\\file1.txt");
 BufferedReader br = new BufferedReader(new FileReader(file));
 String fkey=(String)session.getAttribute("fkey");
  String s1;String sb1=null;
  while ((s1 = br.readLine()) != null)
  {
   
    sb1=s1;
  }
  System.out.println("BLOCK1 "+sb1);
  File filex = new File("C:\\Documents\\Fragments\\file2.txt");
 BufferedReader brx = new BufferedReader(new FileReader(filex));
 
  String s1x;String sb1x=null;
  while ((s1x = brx.readLine()) != null)
  {
   
    sb1x=s1x;
  }
 
 System.out.println("BLOCK2 "+sb1x);

  File filex1 = new File("C:\\Documents\\Fragments\\file3.txt");
 BufferedReader brx1 = new BufferedReader(new FileReader(filex1));
 
  String s1x1;String sb1x1=null;
  while ((s1x1 = brx1.readLine()) != null)
  {
   
    sb1x1=s1x1;
  }
 
 System.out.println("BLOCK3 "+sb1x1);


FileInputStream fis;

try{

			Class.forName("com.mysql.jdbc.Driver");	
		Connection	con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");

String l = "C:\\Documents\\Fragments\\file1.txt";
String sql=null;
File image=new File(l);

PreparedStatement psmt1=con.prepareStatement("insert into temp(uid,b1) values(?,?)");
psmt1.setString(1,u);

fis=new FileInputStream(image);
psmt1.setBinaryStream(2, (InputStream)fis, (int)(image.length()));
psmt1.executeUpdate();

}
catch(Exception ex)
{

out.println("Error in connection : "+ex);

}


try{
Connection con1=databasecon.getconnection();

String m = "C:\\Documents\\Fragments\\file2.txt";
String sql=null;
File image1=new File(m);

PreparedStatement psmt2=con1.prepareStatement("update temp set b2=? where uid='"+u+"'");

fis=new FileInputStream(image1);
psmt2.setBinaryStream(1, (InputStream)fis, (int)(image1.length()));
psmt2.executeUpdate();

}
catch(Exception ex)
{

out.println("Error in connection : "+ex);

}



try{
Connection con2=databasecon.getconnection();

String n = "C:\\Documents\\Fragments\\file3.txt";
String sql=null;
File image2=new File(n);

PreparedStatement psmt3=con2.prepareStatement("update temp set b3=? where uid='"+u+"'");

fis=new FileInputStream(image2);
psmt3.setBinaryStream(1, (InputStream)fis, (int)(image2.length()));
psmt3.executeUpdate();

}
catch(Exception ex)
{

out.println("Error in connection : "+ex);

}

String fid=null;
try{
Connection con4=databasecon.getconnection();

PreparedStatement ps=con4.prepareStatement("select * from temp where uid='"+u+"'");
ResultSet rs=ps.executeQuery();
while(rs.next())
{
fid=rs.getString("fileid");
}
session.setAttribute("tfid",fid);
response.sendRedirect("file_upload3.jsp");

}
catch(Exception e1)
{

out.println("Error in connection : "+e1);

}


%>

