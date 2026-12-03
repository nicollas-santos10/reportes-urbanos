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
    
    public boolean excluir(String protocolo) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return false;
            }

            String sql = "DELETE FROM reclamacao WHERE protocolo = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, protocolo);
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            conexao.close();

            return resp > 0;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }

    public boolean alterar(Reclamacao p_reclamacao) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return false;
            }

            String sql = "UPDATE reclamacao SET categoria = ?, descricao = ?, local = ?, bairro = ?, data = ?, prioridade = ?, status = ?, usuario_cpf = ? WHERE id = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, p_reclamacao.getCategoria());
            pstm.setString(2, p_reclamacao.getDescricao());
            pstm.setString(3, p_reclamacao.getLocal());
            pstm.setString(4, p_reclamacao.getBairro());

            if (p_reclamacao.getData() != null) {
                pstm.setTimestamp(5, Timestamp.valueOf(p_reclamacao.getData()));
            } else {
                pstm.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
            }

            pstm.setString(6, p_reclamacao.getPrioridade());
            pstm.setString(7, p_reclamacao.getStatus());
            pstm.setString(8, p_reclamacao.getUsuario_cpf());
            pstm.setInt(9, p_reclamacao.getId());

            int resp = pstm.executeUpdate();
            pstm.close();
            conexao.close();

            return resp > 0;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
       
    private Reclamacao mapearReclamacao(ResultSet rs) throws SQLException {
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
        return rec;
    }

    private List<Reclamacao> consultarLista(String sql, String parametro) throws ClassNotFoundException {
        Connection conexao = null;
        List<Reclamacao> lista = new ArrayList<>();

        try {
            conexao = ConectaBanco.conectar();
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return lista;
            }

            PreparedStatement pstm = conexao.prepareStatement(sql);
            if (parametro != null) {
                pstm.setString(1, parametro);
            }

            ResultSet rs = pstm.executeQuery();
            while (rs.next()) {
                lista.add(mapearReclamacao(rs));
            }

            rs.close();
            pstm.close();
            conexao.close();
            return lista;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }

    public List<Reclamacao> consultarCpf(String cpf) throws ClassNotFoundException {
        return consultarLista("SELECT * FROM reclamacao WHERE usuario_cpf = ?", cpf);
    }

    public List<Reclamacao> consultarProt(String protocolo) throws ClassNotFoundException {
        return consultarLista("SELECT * FROM reclamacao WHERE protocolo = ?", protocolo);
    }

    public List<Reclamacao> consultarBairro(String bairro) throws ClassNotFoundException {
        return consultarLista("SELECT * FROM reclamacao WHERE bairro = ?", bairro);
    }

    public List<Reclamacao> consultarCat(String categoria) throws ClassNotFoundException {
        return consultarLista("SELECT * FROM reclamacao WHERE categoria = ?", categoria);
    }

    public List<Reclamacao> consultarGeral() throws ClassNotFoundException {
        return consultarLista("SELECT * FROM reclamacao", null);
    }
}