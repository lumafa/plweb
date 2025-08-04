package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class InsertarEmpresa {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/explica_plweb";
        String user = "root";
        String password = "lumar2025";

        Connection con = null;
        PreparedStatement pstmt = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver de MySQL cargado exitosamente.");

            con = DriverManager.getConnection(url, user, password);
            System.out.println("Conexión exitosa a la base de datos: " + url + "\n");

            String sqlInsert = "INSERT INTO Empresa (Nombre_Empresa, Direccion_Empresa, Telefono, Correo, Nit) VALUES (?, ?, ?, ?, ?)";
            
            pstmt = con.prepareStatement(sqlInsert);
            
            pstmt.setString(1, "Nueva Empresa S.A.");
            pstmt.setString(2, "Calle 123 # 45-67, Ciudad");
            pstmt.setString(3, "3001112233");
            pstmt.setString(4, "contacto@nuevaempresa.com");
            pstmt.setString(5, "900987654-1");

            int rowsAffected = pstmt.executeUpdate();
            System.out.println("Se insertaron " + rowsAffected + " fila(s) en la tabla Empresa.");
            System.out.println("------------------------------------------");

            System.out.println("Verificando los datos en la tabla Empresa:");
            stmt = con.createStatement();
            String sqlSelect = "SELECT Id_Empresa, Nombre_Empresa, Correo, Telefono, Nit FROM Empresa";
            rs = stmt.executeQuery(sqlSelect);

            while (rs.next()) {
                int id = rs.getInt("Id_Empresa");
                String nombre = rs.getString("Nombre_Empresa");
                String correo = rs.getString("Correo");
                String telefono = rs.getString("Telefono");
                String nit = rs.getString("Nit");

                System.out.println("ID: " + id + ", Nombre: " + nombre + ", Correo: " + correo +
                                   ", Teléfono: " + telefono + ", Nit: " + nit);
            }
            System.out.println("------------------------------------------");


        } catch (ClassNotFoundException e) {
            System.err.println("Error: No se encontró el driver JDBC de MySQL.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Error de SQL al intentar insertar o leer datos.");
            System.err.println("Código de error: " + e.getErrorCode());
            System.err.println("Mensaje: " + e.getMessage());
            e.printStackTrace();
        } finally {

            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
                System.out.println("\nRecursos de la base de datos cerrados correctamente.");
            } catch (SQLException e) {
                System.err.println("Error al cerrar los recursos de la base de datos.");
                e.printStackTrace();
            }
        }
    }
}
