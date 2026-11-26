<%@page import="Action.Shamir"%>
<%@page import="Action.SecretShare"%>
<%@page import="java.math.BigInteger"%>
<%@page import="java.security.SecureRandom"%>
<%@page import="Action.AES"%>
<%@ page import="java.sql.*,java.lang.*,databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*,java.text.SimpleDateFormat,java.util.*,java.io.*" %>

<%

String fid=(String)session.getAttribute("fid");

	Blob file1= null,file2=null,file3=null;
	String uid=null,uname=null,fs=null,fn=null,fid1=null,fkey=null;
	String data1=null,data2=null,data3=null,dat=null;
	
	PreparedStatement ps = null;
	ResultSet rs = null;
		

java.util.Date now = new java.util.Date();
	 String DATE_FORMAT1 = "dd/MM/yyyy";
	 SimpleDateFormat sdf1 = new SimpleDateFormat(DATE_FORMAT1);
     String strDateNew1 = sdf1.format(now);

FileInputStream fis=null;
	String all="allow";
	try
	{
	
                              final int CERTAINTY = 256;
        final SecureRandom random = new SecureRandom();

        final BigInteger secret = new BigInteger("123");

        // prime number must be longer then secret number
        final BigInteger prime = new BigInteger(secret.bitLength() + 1, CERTAINTY, random);

        // 2 - at least 2 secret parts are needed to view secret
        // 5 - there are 5 persons that get secret parts
        final SecretShare[] shares = Shamir.split(secret, 2, 3, prime, random);
       
                    
			Class.forName("com.mysql.jdbc.Driver");	
		Connection	con5= DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
		ps = con5.prepareStatement("select fileid,uid,name,fname,fsize,fkey,date from tpafile where fileid ='"+fid+"'");
		rs = ps.executeQuery();
		while(rs.next())
		{
		fid1=rs.getString(1);
		uid=rs.getString(2);
		uname=rs.getString(3);
		fn=rs.getString(4);
		fs=rs.getString(5);
		
		
		fkey=rs.getString(6);
		dat=rs.getString(7);
		}
		
	System.out.println("ssssss "+fkey);	
	
		
        data1 = new String(request.getParameter("b1"));
        
		
        data2 = new String(request.getParameter("b2"));
		
		
        data3 = new String(request.getParameter("b3"));
	
	
	BufferedWriter bout = new BufferedWriter(new FileWriter("C:\\Documents\\tpa_verify\\block1.txt"));
    bout.write(data1); 
	
	BufferedWriter bout1 = new BufferedWriter(new FileWriter("C:\\Documents\\tpa_verify\\block2.txt"));
    bout1.write(data2); 
	
	
	
	BufferedWriter bout2 = new BufferedWriter(new FileWriter("C:\\Documents\\tpa_verify\\block3.txt"));
    bout2.write(data3); 
	
	
	
	bout.close();
	bout1.close();
	bout2.close();

	
        String string="l m n";
        List<String> letters = Arrays.asList(string.split(" "));
  Collections.shuffle(letters);
  String shuffled = "";
  for (String letter : letters) {
    shuffled += letter;
  }
  System.out.println("hhhhhhh "+shuffled);
String l = "C:\\Documents\\tpa_verify\\block1.txt";
        String m = "C:\\Documents\\tpa_verify\\block2.txt";
        String n = "C:\\Documents\\tpa_verify\\block3.txt";		
  
  
  try{
 Class.forName("com.mysql.jdbc.Driver");	
	Connection		con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");

char ch=shuffled.charAt(0);
String fromChar = new String(new char[]{ch}); 
System.out.println("FROM FIRST "+fromChar);File image=null;
if(fromChar.equals("n"))
{
     image=new File(n);
}
else
{
    if(fromChar.equals("m"))
    {
       image=new File(m);
    }
    else
    {  image=new File(l);
    }
}
PreparedStatement psmt1=con.prepareStatement("insert into filestore(uid,name,fid,fname,fsize,b1,date,status,shamirshare1) values(?,?,?,?,?,?,?,?,'"+shares[0]+"')");
psmt1.setString(1,uid);
psmt1.setString(2,uname);
psmt1.setString(3,fid);
psmt1.setString(4,fn);
psmt1.setString(5,fs);
 String b1=AES.encrypt(request.getParameter("b1"), fkey);
          
psmt1.setString(6,b1);

psmt1.setString(7,strDateNew1);
psmt1.setString(8,all);
psmt1.executeUpdate();

}
catch(Exception ex)
{

out.println("Error in connection : "+ex);

}


try{

	Class.forName("com.mysql.jdbc.Driver");	
		Connection	con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");

char ch=shuffled.charAt(1);
String fromChar = new String(new char[]{ch}); 
System.out.println("FROM SECOND "+fromChar);
File image1=null;
if(fromChar.equals("n"))
{
     image1=new File(n);
}
else
{
    if(fromChar.equals("m"))
    {
       image1=new File(m);
    }
    else
    {  image1=new File(l);
    }
}

PreparedStatement psmt2=con1.prepareStatement("insert into filestore(uid,name,fid,fname,fsize,b2,date,status,shamirshare2) values(?,?,?,?,?,?,?,?,'"+shares[1]+"')");
psmt2.setString(1,uid);
psmt2.setString(2,uname);
psmt2.setString(3,fid);
psmt2.setString(4,fn);
psmt2.setString(5,fs);
  String b2=AES.encrypt(request.getParameter("b2"), fkey);
       
psmt2.setString(6,b2);
psmt2.setString(7,strDateNew1);
psmt2.setString(8,all);
psmt2.executeUpdate();

}
catch(Exception ey)
{

out.println("Error in connection : "+ey);

}




try{
Class.forName("com.mysql.jdbc.Driver");	
		Connection	con2= DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");

char ch=shuffled.charAt(2);
String fromChar = new String(new char[]{ch}); 
System.out.println("FROM THIRD "+fromChar);
File image2=null;
if(fromChar.equals("n"))
{
     image2=new File(n);
}
else
{
    if(fromChar.equals("m"))
    {
       image2=new File(m);
    }
    else
    {  image2=new File(l);
    }
}

PreparedStatement psmt3=con2.prepareStatement("insert into filestore(uid,name,fid,fname,fsize,b3,date,status,shamirshare3) values(?,?,?,?,?,?,?,?,'"+shares[2]+"')");
psmt3.setString(1,uid);
psmt3.setString(2,uname);
psmt3.setString(3,fid);
psmt3.setString(4,fn);
psmt3.setString(5,fs);
     String b3=AES.encrypt(request.getParameter("b3"), fkey);
psmt3.setString(6,b3);

psmt3.setString(7,strDateNew1);
psmt3.setString(8,all);
psmt3.executeUpdate();

}
catch(Exception ez)
{

out.println("Error in connection : "+ez);

}
	
		
		}
catch(Exception e1)
{
out.println(e1.getMessage());
}

String a="uploaded";
try
{
  Class.forName("com.mysql.jdbc.Driver");	
	Connection	con6=DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
PreparedStatement ps6=con6.prepareStatement("update tpafile set status='"+a+"' where fileid='"+fid+"'");
ps6.executeUpdate();
response.sendRedirect("tpa_home.jsp?messag=success");
}
catch(Exception ee)
{
out.println(ee.getMessage());
}

%>