package dto;

import java.time.LocalDateTime;

public class MatriculaDTO {

    private int cod_matricula;
    private String situacao;
    private int ira;
    private LocalDateTime data_ingresso;
    private LocalDateTime data_conclusao;
    private String cpf_aluno;
    private int cod_curso;

    public int getCod_matricula() {
        return cod_matricula;
    }

    public void setCod_matricula(int cod_matricula) {
        this.cod_matricula = cod_matricula;
    }

    public String getSituacao() {
        return situacao;
    }

    public void setSituacao(String situacao) {
        this.situacao = situacao;
    }

    public int getIra() {
        return ira;
    }

    public void setIra(int ira) {
        this.ira = ira;
    }

    public LocalDateTime getData_ingresso() {
        return data_ingresso;
    }

    public void setData_ingresso(LocalDateTime data_ingresso) {
        this.data_ingresso = data_ingresso;
    }

    public LocalDateTime getData_conclusao() {
        return data_conclusao;
    }

    public void setData_conclusao(LocalDateTime data_conclusao) {
        this.data_conclusao = data_conclusao;
    }

    public String getCpf_aluno() {
        return cpf_aluno;
    }

    public void setCpf_aluno(String cpf_aluno) {
        this.cpf_aluno = cpf_aluno;
    }

    public int getCod_curso() {
        return cod_curso;
    }

    public void setCod_curso(int cod_curso) {
        this.cod_curso = cod_curso;
    }
}
