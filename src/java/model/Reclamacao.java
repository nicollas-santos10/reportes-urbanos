/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.time.LocalDateTime;

// @author Juan Fernando, Murilo Victorino e Nicollas Santos

public class Reclamacao {
    private int id;
    private String protocolo;
    private String categoria;
    private String descricao;
    private String local;
    private String bairro;
    private LocalDateTime data;
    private String prioridade;
    private String status;
    private String usuario_cpf;

    public Reclamacao() {
    }

    public Reclamacao(String protocolo, String categoria, String descricao, String local, String bairro, LocalDateTime data, String prioridade, String status, String usuario_cpf) {
        this.protocolo = protocolo;
        this.categoria = categoria;
        this.descricao = descricao;
        this.local = local;
        this.bairro = bairro;
        this.data = data;
        this.prioridade = prioridade;
        this.status = status;
        this.usuario_cpf = usuario_cpf;
    }

    public Reclamacao(int id, String protocolo, String categoria, String descricao, String local, String bairro, LocalDateTime data, String prioridade, String status, String usuario_cpf) {
        this.id = id;
        this.protocolo = protocolo;
        this.categoria = categoria;
        this.descricao = descricao;
        this.local = local;
        this.bairro = bairro;
        this.data = data;
        this.prioridade = prioridade;
        this.status = status;
        this.usuario_cpf = usuario_cpf;
    }

    /**
     * @return the id
     */
    public int getId() {
        return id;
    }

    /**
     * @param id the id to set
     */
    public void setId(int id) {
        this.id = id;
    }

    /**
     * @return the protocolo
     */
    public String getProtocolo() {
        return protocolo;
    }

    /**
     * @param protocolo the protocolo to set
     */
    public void setProtocolo(String protocolo) {
        this.protocolo = protocolo;
    }

    /**
     * @return the categoria
     */
    public String getCategoria() {
        return categoria;
    }

    /**
     * @param categoria the categoria to set
     */
    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    /**
     * @return the descricao
     */
    public String getDescricao() {
        return descricao;
    }

    /**
     * @param descricao the descricao to set
     */
    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    /**
     * @return the local
     */
    public String getLocal() {
        return local;
    }

    /**
     * @param local the local to set
     */
    public void setLocal(String local) {
        this.local = local;
    }

    /**
     * @return the bairro
     */
    public String getBairro() {
        return bairro;
    }

    /**
     * @param bairro the bairro to set
     */
    public void setBairro(String bairro) {
        this.bairro = bairro;
    }

    /**
     * @return the data
     */
    public LocalDateTime getData() {
        return data;
    }

    /**
     * @param data the data to set
     */
    public void setData(LocalDateTime data) {
        this.data = data;
    }

    /**
     * @return the prioridade
     */
    public String getPrioridade() {
        return prioridade;
    }

    /**
     * @param prioridade the prioridade to set
     */
    public void setPrioridade(String prioridade) {
        this.prioridade = prioridade;
    }

    /**
     * @return the status
     */
    public String getStatus() {
        return status;
    }

    /**
     * @param status the status to set
     */
    public void setStatus(String status) {
        this.status = status;
    }

    public String getUsuario_cpf() {
        return usuario_cpf;
    }

    public void setUsuario_cpf(String usuario_cpf) {
        this.usuario_cpf = usuario_cpf;
    }
    
    
}
