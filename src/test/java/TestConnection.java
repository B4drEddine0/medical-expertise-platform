import org.junit.jupiter.api.Test;
import java.sql.Connection;
import java.sql.DriverManager;

public class TestConnection {
    @Test
    public void testDBConnection() throws Exception {
        String url = "jdbc:mysql://localhost:3306/doctor_db";
        String user = "root";
        String password = "";
        Connection conn = DriverManager.getConnection(url, user, password);
        System.out.println("Connection successful: " + !conn.isClosed());
        conn.close();
    }}