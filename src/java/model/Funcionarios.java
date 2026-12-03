/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Juan Fernando, Murilo Victorino e Nicollas Santos
 */
import java.time.LocalDate;
import java.time.LocalDateTime;

public class Funcionarios {

    private String nome;
    private String email;
    private String telefone;
    private LocalDate dataNascimento;
    private String cpf;
    private LocalDate dataCadastro;
    private String status;
    private String cidade;
    private String estado;
    private float salario;
    private String cargo;

    public Funcionarios() {
    }

    public Funcionarios(String nome, String email, String telefone, LocalDate dataNascimento, String cpf, LocalDate dataCadastro, String status, String cidade, String estado, float salario, String cargo) {
        this.nome = nome;
        this.email = email;
        this.telefone = telefone;
        this.dataNascimento = dataNascimento;
        this.cpf = cpf;
        this.dataCadastro = dataCadastro;
        this.status = status;
        this.cidade = cidade;
        this.estado = estado;
        this.salario = salario;
        this.cargo = cargo;
    }

    //Getters

    public String getNome() {
        return nome;
    }

    public String getEmail() {
        return email;
    }

    public String getTelefone() {
        return telefone;
    }

    public LocalDate getDataNascimento() {
        return dataNascimento;
    }

    public String getCpf() {
        return cpf;
    }

    public LocalDate getDataCadastro() {
        return dataCadastro;
    }

    public String getStatus() {
        return status;
    }

    public String getCidade() {
        return cidade;
    }

    public String getEstado() {
        return estado;
    }
    
    public float getSalario() {
        return salario;
    }
    public String getCargo() {
        return cargo;
    }

    //Setters

    public void setNome(String nome) {
        this.nome = nome;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setTelefone(String telefone) {
        this.telefone = telefone;
    }

    public void setDataNascimento(LocalDate dataNascimento) {
        this.dataNascimento = dataNascimento;
    }

    public void setCpf(String cpf) {
        this.cpf = cpf;
    }

    public void setDataCadastro(LocalDate dataCadastro) {
        this.dataCadastro = dataCadastro;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setCidade(String cidade) {
        this.cidade = cidade;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public void setSalario(float salario) {
        this.salario = salario;
    }

    public void setCargo(String cargo) {
        this.cargo = cargo;
    }

}