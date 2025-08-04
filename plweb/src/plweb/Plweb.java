package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.SQLException; // Se importa la clase de excepciones SQL

public class Plweb {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/explica_plweb"; 
        String user = "root";       
        String password = "lumar2025"; 
        
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver de MySQL cargado exitosamente.");
           
            con = DriverManager.getConnection(url, user, password);
            System.out.println("Conexión exitosa a la base de datos: " + url + "\n");
    
            stmt = con.createStatement();

            String query = "SELECT Id_usuario, Nombre_cliente, Contacto, Correo, Telefono FROM Clientes";

            rs = stmt.executeQuery(query);
            System.out.println("Mostrando resultados de la tabla Clientes:");
            System.out.println("------------------------------------------");

            while (rs.next()) {
                int id = rs.getInt("Id_usuario");
                String nombre = rs.getString("Nombre_cliente");
                String contacto = rs.getString("Contacto");
                String correo = rs.getString("Correo");
                String telefono = rs.getString("Telefono");

                System.out.println("ID: " + id + ", Nombre: " + nombre + ", Contacto: " + contacto +
                                   ", Correo: " + correo + ", Teléfono: " + telefono);
            }
            System.out.println("------------------------------------------");

        } catch (ClassNotFoundException e) {
            // Maneja el error si no se encuentra el driver JDBC
            System.err.println("Error: No se encontró el driver JDBC de MySQL.");
            e.printStackTrace();
        } catch (SQLException e) {
            // Maneja errores relacionados con la base de datos (conexión, consulta, etc.)
            System.err.println("Error de SQL al intentar conectar o consultar la base de datos.");
            System.err.println("Código de error: " + e.getErrorCode());
            System.err.println("Mensaje: " + e.getMessage());
            e.printStackTrace();
        } finally {

            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (con != null) con.close();
                System.out.println("\nRecursos de la base de datos cerrados correctamente.");
            } catch (SQLException e) {
                System.err.println("Error al cerrar los recursos de la base de datos.");
                e.printStackTrace();
            }
        }
    }
}
