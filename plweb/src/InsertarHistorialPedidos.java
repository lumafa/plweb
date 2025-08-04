package plweb;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class InsertarHistorialPedidos {

    public static void main(String[] args) { // Corregido: String args

        // 1. Configuración de la conexión a la base de datos
        String url = "jdbc:mysql://localhost:3306/explica_plweb";
        String user = "root";
        String password = "lumar2025";

        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            // 2. Cargar el driver de MySQL (opcional en JDBC 4.0+)
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver de MySQL cargado exitosamente.");

            // 3. Establecer la conexión
            con = DriverManager.getConnection(url, user, password);
            System.out.println("Conexión exitosa a la base de datos: " + url + "\n");

            // 4. Crear una sentencia (Statement) para ejecutar consultas
            stmt = con.createStatement();

            // 5. Definir la consulta SQL para seleccionar el historial de pedidos
            String query = "SELECT Id_Historial, Id_Pedido, Estado, Fecha FROM Historial_Pedidos";

            // 6. Ejecutar la consulta y obtener el resultado (ResultSet)
            rs = stmt.executeQuery(query);
            System.out.println("Mostrando resultados de la tabla Historial_Pedidos:");
            System.out.println("------------------------------------------");

            // 7. Iterar sobre los resultados y mostrarlos en la consola
            while (rs.next()) {
                int idHistorial = rs.getInt("Id_Historial");
                int idPedido = rs.getInt("Id_Pedido");
                String estado = rs.getString("Estado");
                String fecha = rs.getTimestamp("Fecha").toString();

                System.out.println("ID Historial: " + idHistorial + ", ID Pedido: " + idPedido +
                                   ", Estado: " + estado + ", Fecha: " + fecha);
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
