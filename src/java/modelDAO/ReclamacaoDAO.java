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
import model.Reclamacao;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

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
       
    public Reclamacao consultarCpf(String cpf) throws ClassNotFoundException{
     
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM reclamacao WHERE usuario_cpf = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, cpf);            
            ResultSet rs = pstm.executeQuery();
            
            Reclamacao rec = new Reclamacao();
            if (rs.next()){
               rec.setId(rs.getInt("id"));
            rec.setProtocolo(rs.getString("protocolo"));
            rec.setCategoria(rs.getString("categoria"));
            rec.setDescricao(rs.getString("descricao"));
            rec.setLocal(rs.getString("local"));
            rec.setBairro(rs.getString("bairro"));

            Timestamp ts = rs.getTimestamp("data");
            if (ts != null) {
                rec.setData(ts.toLocalDateTime());
            }

            rec.setPrioridade(rs.getString("prioridade"));
            rec.setStatus(rs.getString("status"));
            rec.setUsuario_cpf(rs.getString("usuario_cpf"));
            }
            
            pstm.close();            
            return rec;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }
    public Reclamacao consultarProt(String protocolo) throws ClassNotFoundException{
     
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM reclamacao WHERE protocolo = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, protocolo);            
            ResultSet rs = pstm.executeQuery();
            
            Reclamacao rec = new Reclamacao();
            if (rs.next()){
               rec.setId(rs.getInt("id"));
            rec.setProtocolo(rs.getString("protocolo"));
            rec.setCategoria(rs.getString("categoria"));
            rec.setDescricao(rs.getString("descricao"));
            rec.setLocal(rs.getString("local"));
            rec.setBairro(rs.getString("bairro"));

            Timestamp ts = rs.getTimestamp("data");
            if (ts != null) {
                rec.setData(ts.toLocalDateTime());
            }

            rec.setPrioridade(rs.getString("prioridade"));
            rec.setStatus(rs.getString("status"));
            rec.setUsuario_cpf(rs.getString("usuario_cpf"));
            }
            
            pstm.close();            
            return rec;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }
    public Reclamacao consultarBairro(String bairro) throws ClassNotFoundException{
     
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM reclamacao WHERE bairro = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, bairro);            
            ResultSet rs = pstm.executeQuery();
            
            Reclamacao rec = new Reclamacao();
            if (rs.next()){
               rec.setId(rs.getInt("id"));
            rec.setProtocolo(rs.getString("protocolo"));
            rec.setCategoria(rs.getString("categoria"));
            rec.setDescricao(rs.getString("descricao"));
            rec.setLocal(rs.getString("local"));
            rec.setBairro(rs.getString("bairro"));

            Timestamp ts = rs.getTimestamp("data");
            if (ts != null) {
                rec.setData(ts.toLocalDateTime());
            }

            rec.setPrioridade(rs.getString("prioridade"));
            rec.setStatus(rs.getString("status"));
            rec.setUsuario_cpf(rs.getString("usuario_cpf"));
            }
            
            pstm.close();            
            return rec;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }
     public Reclamacao consultarCat(String categoria) throws ClassNotFoundException{
     
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM reclamacao WHERE categoria = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, categoria);            
            ResultSet rs = pstm.executeQuery();
            
            Reclamacao rec = new Reclamacao();
            if (rs.next()){
               rec.setId(rs.getInt("id"));
            rec.setProtocolo(rs.getString("protocolo"));
            rec.setCategoria(rs.getString("categoria"));
            rec.setDescricao(rs.getString("descricao"));
            rec.setLocal(rs.getString("local"));
            rec.setBairro(rs.getString("bairro"));

            Timestamp ts = rs.getTimestamp("data");
            if (ts != null) {
                rec.setData(ts.toLocalDateTime());
            }

            rec.setPrioridade(rs.getString("prioridade"));
            rec.setStatus(rs.getString("status"));
            rec.setUsuario_cpf(rs.getString("usuario_cpf"));
            }
            
            pstm.close();            
            return rec;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }
    public List<Reclamacao> consultarGeral() throws ClassNotFoundException {
    Connection conexao = null;
    List<Reclamacao> lista = new ArrayList<>(); //criação de uma lista para todas as reclamacoes

    try {
        conexao = ConectaBanco.conectar(); // abrir a conexão
        String sql = "SELECT * FROM reclamacao";

        PreparedStatement pstm = conexao.prepareStatement(sql);
        ResultSet rs = pstm.executeQuery();

        while (rs.next()) {
            Reclamacao rec = new Reclamacao();
            rec.setId(rs.getInt("id"));
            rec.setProtocolo(rs.getString("protocolo"));
            rec.setCategoria(rs.getString("categoria"));
            rec.setDescricao(rs.getString("descricao"));
            rec.setLocal(rs.getString("local"));
            rec.setBairro(rs.getString("bairro"));

            Timestamp ts = rs.getTimestamp("data");
            if (ts != null) {
                rec.setData(ts.toLocalDateTime());
            }

            rec.setPrioridade(rs.getString("prioridade"));
            rec.setStatus(rs.getString("status"));
            rec.setUsuario_cpf(rs.getString("usuario_cpf"));

            lista.add(rec); //parte responsavel por adicionar cada reclamação no loop while
        }

        pstm.close();
        return lista;
    } catch (SQLException ex) {
        System.out.println("Erro - SQL: " + ex);
        return null;
    }
}
}