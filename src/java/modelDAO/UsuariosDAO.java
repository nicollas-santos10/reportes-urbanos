/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelDAO;

// @author Juan Fernando, Murilo Victorino e Nicollas Santos

import config.ConectaBanco;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.sql.Types;
import model.Usuarios;

public class UsuariosDAO {

    //Métodos
    public boolean cadastrar(Usuarios p_user) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return false;
            }

            String sql = """
                         INSERT INTO usuario (nome, email, telefone, data_nascimento, cpf, data_cadastro, status, cidade, estado, funcionario_id)
                         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                         """;
            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, p_user.getNome());
            pstm.setString(2, p_user.getEmail());
            pstm.setString(3, p_user.getTelefone());
            if (p_user.getDataNascimento() != null) {
                pstm.setDate(4, Date.valueOf(p_user.getDataNascimento()));
            } else {
                pstm.setNull(4, Types.DATE);
            }
            pstm.setString(5, p_user.getCpf());
            if (p_user.getDataCadastro() != null) {
                pstm.setTimestamp(6, Timestamp.valueOf(p_user.getDataCadastro().atStartOfDay()));
            } else {
                pstm.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            }
            pstm.setString(7, p_user.getStatus());
            pstm.setString(8, p_user.getCidade());
            pstm.setString(9, p_user.getEstado());
            pstm.setInt(10, p_user.getFuncionarioId());

            pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            conexao.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
}