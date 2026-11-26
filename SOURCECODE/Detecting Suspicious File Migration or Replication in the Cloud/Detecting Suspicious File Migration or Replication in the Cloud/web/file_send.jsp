<%@page import="Action.mail_Senddd"%>
<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<body>
<%
String name=(String)session.getAttribute("username");
String pass=(String)session.getAttribute("password");
%>


<br>
    <p>&nbsp;&nbsp; <strong><em><font color="#003333" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Data Owner Files</font></font></em></strong> <br/>
   
    </p>
 
        <form>
          
            
            
            
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <FONT face="Berlin Sans FB" size="+1" color="#ff0000"><strong>Update 
        Files List</strong></FONT> <br>
        <br>
        <form>
         
           <%
String uid=null,uname=null,date=null,fid=null,fname=null,fsize=null,sta=null,fnameuid=null,rights=null,fn_data=null;

try
{ String roleid=request.getQueryString();
	
  
  Class.forName("com.mysql.jdbc.Driver");
	Connection cona1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	Statement staa1 = cona1.createStatement();Statement staa2 = cona1.createStatement();	
	String cspprivatekey111=null;String csp_uid=null;String user_mail=null;String user_name=null;
    String qrya1="select * from userrequests where rid='"+roleid+"' and status='no'";
		ResultSet rsa1 =staa1.executeQuery(qrya1);
 if(rsa1.next())
	{         String qrya2="select * from user where uid='"+rsa1.getString("uid")+"'";
                                  ResultSet rsa2 =staa2.executeQuery(qrya2);
                                   if(rsa2.next())
	{  
                    
           new mail_Senddd().sendMail(rsa1.getString("fid"),roleid,rsa2.getString("email"));   
             
           Class.forName("com.mysql.jdbc.Driver");
	Connection cont = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	
        PreparedStatement psd=cont.prepareStatement("update userrequests set status='YES' where rid='"+roleid+"'");
        int suces=psd.executeUpdate(); 
        
         
        new mail_Senddd().sendMailTo(rsa1.getString("fid"),roleid,rsa2.getString("email"));   
        
        response.sendRedirect("file_request2.jsp?message=success");
         
            
        
         }   }
        
       }
	   catch(Exception e1)
	   {
	     out.println(e1.getMessage());
	   }
 %>
          </table>
        </form><br><br><br><br><br><br><br>
    