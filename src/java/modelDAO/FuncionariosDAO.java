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
import model.Funcionarios;

public class FuncionariosDAO {

    //Métodos
    public boolean cadastrar(Funcionarios p_func) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            if (conexao == null) {
                System.out.println("Erro - Conexão com o banco de dados não estabelecida.");
                return false;
            }

            String sql = """
                         INSERT INTO funcionario (nome, email, telefone, data_nascimento, cpf, data_cadastro, status, cidade, estado, salario, cargo)
                         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                         """;
            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, p_func.getNome());
            pstm.setString(2, p_func.getEmail());
            pstm.setString(3, p_func.getTelefone());
            if (p_func.getDataNascimento() != null) {
                pstm.setDate(4, Date.valueOf(p_func.getDataNascimento()));
            } else {
                pstm.setNull(4, Types.DATE);
            }
            pstm.setString(5, p_func.getCpf());
            if (p_func.getDataCadastro() != null) {
                pstm.setTimestamp(6, Timestamp.valueOf(p_func.getDataCadastro().atStartOfDay()));
            } else {
                pstm.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            }
            pstm.setString(7, p_func.getStatus());
            pstm.setString(8, p_func.getCidade());
            pstm.setString(9, p_func.getEstado());
            pstm.setFloat(10, p_func.getSalario());
            pstm.setString(11, p_func.getCargo());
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