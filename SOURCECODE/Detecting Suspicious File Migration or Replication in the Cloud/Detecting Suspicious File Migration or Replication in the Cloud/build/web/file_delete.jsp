<%@page import="java.sql.*"%>
<%



Connection con = null;Connection con1 = null;Connection con2 = null;Connection con3 = null;
	PreparedStatement ps = null;
	
		String sql=null;String sql1=null;
	 sql = "delete from temp where fileid ='"+request.getQueryString()+"'";
         sql1 = "delete from filestore where fid ='"+request.getQueryString()+"'";

                   Class.forName("com.mysql.jdbc.Driver");	
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
		ps = con.prepareStatement(sql);
                int rs1 = ps.executeUpdate();
                con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
		ps = con1.prepareStatement(sql1);
		int rs = ps.executeUpdate();
                

con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");
		ps = con2.prepareStatement(sql1);
		int rs2 = ps.executeUpdate();
                
con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");
		ps = con3.prepareStatement(sql1);
		int rs3 = ps.executeUpdate();
      response.sendRedirect("user_home.jsp?message=success");


%>