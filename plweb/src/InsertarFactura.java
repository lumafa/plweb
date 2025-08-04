package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class InsertarFactura {

    public static void main(String[] args) { // Corregido: String args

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

            String query = "SELECT Id_Factura, Id_Pedido, Fecha_Factura, Total, Estado FROM Factura";

            rs = stmt.executeQuery(query);
            System.out.println("Mostrando resultados de la tabla Factura:");
            System.out.println("------------------------------------------");

            while (rs.next()) {
                int idFactura = rs.getInt("Id_Factura");
                int idPedido = rs.getInt("Id_Pedido");
                String fechaFactura = rs.getTimestamp("Fecha_Factura").toString();
                double total = rs.getDouble("Total");
                String estado = rs.getString("Estado");

                System.out.println("ID Factura: " + idFactura + ", ID Pedido: " + idPedido +
                                   ", Fecha: " + fechaFactura + ", Total: " + total +
                                   ", Estado: " + estado);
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
                if (rs!= null) rs.close();
                if (stmt!= null) stmt.close();
                if (con!= null) con.close();
                System.out.println("\nRecursos de la base de datos cerrados correctamente.");
            } catch (SQLException e) {
                System.err.println("Error al cerrar los recursos de la base de datos.");
                e.printStackTrace();
            }
        }
    }
}
