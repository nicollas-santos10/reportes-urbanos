/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package config;
import java.sql.*;

/**
 *
 * @author Juan Fernando, Murilo Victorino e Nicollas Santos
 */
public class ConectaBanco {
    public static Connection conectar() throws ClassNotFoundException{
        Connection conn = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reporte","root","40028922");
        } catch (Exception ex) {
            System.out.println("Erro - SQL: " + ex);
        }        
        return conn;
    }
}
