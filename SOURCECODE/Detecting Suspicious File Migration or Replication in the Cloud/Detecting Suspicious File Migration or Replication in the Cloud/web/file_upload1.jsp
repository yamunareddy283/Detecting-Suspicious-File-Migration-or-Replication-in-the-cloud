<%@ page import="java.util.Date,java.util.*,java.text.ParseException.*"%>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>	 

<html>
<head>
<title>Untitled Document</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>

<body>
<%
String u=(String)session.getAttribute("u");
String name=(String)session.getAttribute("name");
String fn=request.getParameter("fn");
String f=request.getParameter("file");
session.setAttribute("f",fn);
//String a="";
String a="C:\\Documents\\";
//String a="D:\\Program Files\\Apache Software Foundation\\Tomcat 6.0\\webapps\\multicloud\\file";
String fname=a+f;
String fkey=request.getParameter("fkey");
session.setAttribute("fkey",fkey);

		  
		  FileInputStream fis=null;
		  FileOutputStream fout=null,fout1=null,fout2=null;
          File file = new File(fname);
		 
		 
		  double bytes=file.length();
		  double kb=bytes/1024;
		  String kbs=Double.toString(kb);
		  session.setAttribute("kbs",kbs);
		  
		  byte[] bFile = new byte[(int) file.length()];
 
            //convert file into array of bytes
	     fis = new FileInputStream(file);
		 fout = new FileOutputStream("C:\\Documents\\Fragments\\file1.txt");
		 fout1 = new FileOutputStream("C:\\Documents\\Fragments\\file2.txt");
		 fout2 = new FileOutputStream("C:\\Documents\\Fragments\\file3.txt");
		
		int z=fis.available();
		int z1=z/3;
		int z2=z1+z1;
		
	    fis.read(bFile);
	    fis.close();
     
	     for (int i = 0; i <z1; i++) 
	        {
				  fout.write(bFile[i]);
	        
			}
			
			for (int i = z1; i <z2; i++) 
	        {
	            fout1.write(bFile[i]);
	         
            }
		  			
	
      
			 for (int i = z2; i <z; i++) 
			{
	        fout2.write(bFile[i]);
            }

                         
 FileReader fr = new FileReader("C:\\Documents\\Fragments\\file1.txt");
			BufferedReader br = new BufferedReader(fr);

			String sCurrentLine;String block1=null;

			while ((sCurrentLine = br.readLine()) != null) {
				block1=sCurrentLine;
			}       
                        
                        
                        FileReader fr1 = new FileReader("C:\\Documents\\Fragments\\file2.txt");
			BufferedReader br1 = new BufferedReader(fr1);

			String sCurrentLine1;String block2=null;

			while ((sCurrentLine1 = br1.readLine()) != null) {
				block2=sCurrentLine1;
			}       
                         
                         FileReader fr11 = new FileReader("C:\\Documents\\Fragments\\file3.txt");
			BufferedReader br11 = new BufferedReader(fr11);

			String sCurrentLine11;String block3=null;

			while ((sCurrentLine11 = br11.readLine()) != null) {
				block3=sCurrentLine11;
			}   
              
          String tblocks=block1+""+block2+""+block3; String dblocks=null;
                        Class.forName("com.mysql.jdbc.Driver");	
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
 PreparedStatement ps=con.prepareStatement("select * from temp");
ResultSet rs=ps.executeQuery();
while(rs.next())
{
    dblocks=rs.getString("b1")+""+rs.getString("b2")+""+rs.getString("b3");
}

if(tblocks.contains(dblocks))
{response.sendRedirect("file_upload.jsp?msg=success");
}else{
	   response.sendRedirect("file_upload2.jsp");
        }

%>
</body>
</html>
