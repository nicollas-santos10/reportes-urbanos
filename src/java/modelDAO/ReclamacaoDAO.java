/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

package modelDAO;

// @author Juan Fernando, Murilo Victorino e Nicollas Santos

import config.ConectaBanco;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.sql.Types;
import model.Reclamacao;

public class ReclamacaoDAO {
    
    //Métodos
    public boolean cadastrar(Reclamacao p_reclamacao) throws ClassNotFoundException {

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return false;
            }

            String sql = "INSERT INTO reclamacao (protocolo, categoria, descricao, local, bairro, data, prioridade, status, usuario_cpf) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, p_reclamacao.getProtocolo());
            pstm.setString(2, p_reclamacao.getCategoria());
            pstm.setString(3, p_reclamacao.getDescricao());
            pstm.setString(4, p_reclamacao.getLocal());
            pstm.setString(5, p_reclamacao.getBairro());

            if (p_reclamacao.getData() != null) {
                pstm.setTimestamp(6, Timestamp.valueOf(p_reclamacao.getData()));
            } else {
                pstm.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            }

            pstm.setString(7, p_reclamacao.getPrioridade());
            pstm.setString(8, p_reclamacao.getStatus());
            pstm.setString(9, p_reclamacao.getUsuario_cpf());

            pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            conexao.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
    
       public boolean excluir( int r_id) throws ClassNotFoundException{        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();// abrir a conexão
            String sql = "DELETE from reclamacao WHERE id = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, r_id);
            int resp = pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            if (resp == 1){           
                return true;
            }else{
                return false;                               
            }           
            
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return false;
        }        
    }
       
}