
package Action;

import com.sun.mail.smtp.SMTPTransport;
import java.util.Properties;
import javax.mail.Message;
import java.sql.*;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.URLName;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class mail_Senddd {

    public static boolean sendMail(String msg, String userid, String to) throws ClassNotFoundException, SQLException {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.socketFactory.port", "465");
        props.put("mail.smtp.socketFactory.class",
                "javax.net.ssl.SSLSocketFactory");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.port", "465");
        // Assuming you are sending email from localhost
        Session session = Session.getDefaultInstance(props,
                new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication("cspmanageralerts@gmail.com", "9666463655");
            }
        });

        System.out.println("Message   " + msg);
        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(userid));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(to));
            message.setSubject("File Encryption Key");
                     Class.forName("com.mysql.jdbc.Driver");
	Connection cona1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	Statement staa1 = cona1.createStatement();
                     String qrya1="select * from tpafile where fileid='"+msg+"'";
	ResultSet rsa1 =staa1.executeQuery(qrya1);
                     if(rsa1.next())
	{
                             message.setText("Download the File\n\n===========\n\nFile ID: "+msg+" \n\nEncryption Key:"+rsa1.getString("fkey"));
        }
            Transport.send(message);

            System.out.println("Done");
            return true;

        } catch (MessagingException e) {
            System.out.println(e);
            e.printStackTrace();
            return false;
            // throw new RuntimeException(e);
        }
    }
    public static boolean sendMailTo(String msg, String userid, String to) throws ClassNotFoundException, SQLException {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.socketFactory.port", "465");
        props.put("mail.smtp.socketFactory.class",
                "javax.net.ssl.SSLSocketFactory");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.port", "465");
        // Assuming you are sending email from localhost
        Session session = Session.getDefaultInstance(props,
                new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication("cspmanageralerts@gmail.com", "9666463655");
            }
        });

        System.out.println("Message   " + msg);
        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(userid));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(to));
            message.setSubject("Shamir Secret Sharing Keys");
                   Class.forName("com.mysql.jdbc.Driver");
	Connection con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");
	Connection con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");
                   PreparedStatement p1 = con1.prepareStatement("select * from filestore where fid='"+msg+"'  and status='allowed'");
	PreparedStatement p2 = con2.prepareStatement("select * from filestore where fid='"+msg+"'  and status='allowed'");
	PreparedStatement p3 = con3.prepareStatement("select * from filestore where fid='"+msg+"'  and status='allowed'");
	
	 ResultSet r1 = p1.executeQuery();
                    ResultSet r2 = p2.executeQuery();
                    ResultSet r3= p3.executeQuery();
                     if(r1.next() && r2.next() && r3.next() )
	{
                             message.setText("File Decryption\n\n===========\n\nFile ID: "+msg+" \n\nSharingKey1:"+r1.getString("shamirshare1")+"\n\nSharingKey2:"+r2.getString("shamirshare2")+"\n\nSharingKey3:"+r3.getString("shamirshare3"));
                    }
            Transport.send(message);

            System.out.println("Done");
            return true;

        } catch (MessagingException e) {
            System.out.println(e);
            e.printStackTrace();
            return false;
            // throw new RuntimeException(e);
        }
    }
    public static void main(String arg[]) {
        // sendMail("sssssssssss");
    }
}
