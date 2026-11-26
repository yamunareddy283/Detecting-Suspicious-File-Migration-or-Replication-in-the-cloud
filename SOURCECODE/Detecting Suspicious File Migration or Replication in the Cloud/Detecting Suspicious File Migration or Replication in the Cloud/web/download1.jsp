<%@page import="java.io.OutputStream"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page import="javax.swing.JFrame"%>
<%@page import="sun.misc.BASE64Encoder"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.BufferedInputStream"%>
<%@page import="java.security.MessageDigest"%>
<%@page import="databaseconnection.databasecon"%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String cipher = null, gr = null, name = null,file_id=null,user_name=null;
    String getFile = request.getQueryString();
   
    String f_name=request.getParameter("f_name");
     String s_key=request.getParameter("s_key");
      String f_digest=request.getParameter("f_digest");
    String u_name=(String)session.getAttribute("sname");
String userid=(String)session.getAttribute("userid");
    
      Connection con=databasecon.getconnection();
    Statement st = con.createStatement();
    Statement st1 = con.createStatement();
    Statement st2 = con.createStatement();
    
    ResultSet rs = st.executeQuery("select * from tpafile where fname = '" + f_name + "' ");
    
   
    while (rs.next()) {
        ResultSet rs1 = st2.executeQuery("select * from temp where fileid = '" + rs.getString("fileid")+ "' ");

        
    
    while(rs1.next()){
         
        String plain=rs1.getString("b1")+""+rs1.getString("b2")+""+rs1.getString("b3");

        System.out.println("go>>>>>>>>>>");
byte[] data = plain.getBytes();
        response.setContentType("image/jpg");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + f_name + "\"");

        OutputStream os = response.getOutputStream();
        os.write(data);
        os.close();
       
     

    }
    response.sendRedirect("file_request.jsp");
    }

        

%>