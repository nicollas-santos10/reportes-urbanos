/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelDAO;

/**
 *
 * @author Edmundo
 */
import config.ConectaBanco;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.sql.Types;
import model.Usuarios;
// + cadastrar( Produtos ): boolean
public class UsuariosDAO {
    //Atributos
    
    //Métodos
    public boolean cadastrar( Usuarios p_user) throws ClassNotFoundException{
        // insert into produtos (nome, valor, qtd) values('Cabo de energia', 10.75, 5);
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();// abrir a conexão
            String sql = """ 
                         INSERT INTO usuarios (nome, idade, cpf, email, data_nascimento, numero_telefone, cidade, estado, status, data_cadastro
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """;
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            pstm.setString(1, p_user.getNome());
            pstm.setInt(2, p_user.getIdade());
            pstm.setString(3, p_user.getCpf());
            pstm.setString(4, p_user.getEmail());
            if (p_user.getDataNascimento() != null) {
                pstm.setDate(5, Date.valueOf(p_user.getDataNascimento()));
            } else {
                pstm.setNull(5, Types.DATE);
            }
            pstm.setString(6, p_user.getNumeroTelefone());
            pstm.setString(7, p_user.getCidade());
            pstm.setString(8, p_user.getEstado());
            pstm.setString(9, p_user.getStatus());
            if (p_user.getDataCadastro() != null) {
                pstm.setTimestamp(10, Timestamp.valueOf(p_user.getDataCadastro()));
            } else {
                pstm.setNull(10, Types.TIMESTAMP);
            }
            
            pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            return true;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return false;
        }        
    }
}