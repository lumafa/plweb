package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class InsertarProducto {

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

            String query = "SELECT Id_producto, Nombre_Producto, Descripcion, Precio, Stock, Id_Categoria FROM Producto";

            rs = stmt.executeQuery(query);
            System.out.println("Mostrando resultados de la tabla Producto:");
            System.out.println("------------------------------------------");

            while (rs.next()) {
                int id = rs.getInt("Id_producto");
                String nombre = rs.getString("Nombre_Producto");
                String descripcion = rs.getString("Descripcion");
                double precio = rs.getDouble("Precio");
                int stock = rs.getInt("Stock");
                int idCategoria = rs.getInt("Id_Categoria");

                System.out.println("ID Producto: " + id + ", Nombre: " + nombre + ", Descripción: " + descripcion +
                                   ", Precio: " + precio + ", Stock: " + stock + ", ID Categoría: " + idCategoria);
            }
            System.out.println("------------------------------------------");

        } catch (ClassNotFoundException e) {
            // Manejar el error si el driver JDBC no se encuentra
            System.err.println("Error: No se encontró el driver JDBC de MySQL.");
            e.printStackTrace();
        } catch (SQLException e) {
            // Manejar errores relacionados con la base de datos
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
