package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class InsertarReportesVentas {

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

            // 5. Definir la consulta SQL para seleccionar todos los reportes de ventas
            String query = "SELECT Id_Reporte, Fecha_Reporte, Total_Ventas, Total_Pedidos, Total_Devoluciones, Comentarios FROM Reportes_Ventas";

            // 6. Ejecutar la consulta y obtener el resultado (ResultSet)
            rs = stmt.executeQuery(query);
            System.out.println("Mostrando resultados de la tabla Reportes_Ventas:");
            System.out.println("------------------------------------------");

            // 7. Iterar sobre los resultados y mostrarlos en la consola
            while (rs.next()) {
                int idReporte = rs.getInt("Id_Reporte");
                String fechaReporte = rs.getDate("Fecha_Reporte").toString();
                double totalVentas = rs.getDouble("Total_Ventas");
                int totalPedidos = rs.getInt("Total_Pedidos");
                int totalDevoluciones = rs.getInt("Total_Devoluciones");
                String comentarios = rs.getString("Comentarios"); // Puede ser null

                System.out.println("ID Reporte: " + idReporte + ", Fecha: " + fechaReporte +
                                   ", Total Ventas: " + totalVentas + ", Total Pedidos: " + totalPedidos +
                                   ", Total Devoluciones: " + totalDevoluciones + ", Comentarios: " + comentarios);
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
            // 8. Cerrar los recursos (ResultSet, Statement, Connection) en el bloque finally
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

