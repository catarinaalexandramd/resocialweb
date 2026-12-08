package dao;

import dto.AlunoDTO;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class AlunoDAO {

    Connection con;
    PreparedStatement pstm;
    ResultSet rs;
    ArrayList<AlunoDTO> lista = new ArrayList<>();

    public void CadastrarAluno(AlunoDTO objAlunoDTO) throws ClassNotFoundException, SQLException {

        String sql = "insert into aluno (cpf_aluno, nome, data_nascimento) values (?,?,?)";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objAlunoDTO.getCpf_aluno());
            pstm.setString(2, objAlunoDTO.getNome());
            pstm.setDate(3, objAlunoDTO.getData_nascimento() == null ? null : Date.valueOf(objAlunoDTO.getData_nascimento()));

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public ArrayList<AlunoDTO> PesquisarAluno() throws ClassNotFoundException, SQLException {

        String sql = "select * from aluno order by nome";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            rs = pstm.executeQuery();

            while (rs.next()) {
                AlunoDTO objDTO = new AlunoDTO();

                objDTO.setCpf_aluno(rs.getString("cpf_aluno"));
                objDTO.setNome(rs.getString("nome"));
                Date data_nascimento_sql = rs.getDate("data_nascimento");
                if (data_nascimento_sql != null) {
                    objDTO.setData_nascimento(data_nascimento_sql.toLocalDate());
                }

                lista.add(objDTO);
            }

        } finally {
            fechar();
        }

        return lista;
    }

    public void AtualizarAluno(AlunoDTO objAlunoDTO, String cpf_antigo) throws ClassNotFoundException, SQLException {

        String sql = "update aluno set cpf_aluno = ?, nome = ?, data_nascimento = ? where cpf_aluno = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objAlunoDTO.getCpf_aluno());
            pstm.setString(2, objAlunoDTO.getNome());
            pstm.setDate(3, objAlunoDTO.getData_nascimento() == null ? null : Date.valueOf(objAlunoDTO.getData_nascimento()));
            pstm.setString(4, cpf_antigo);

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public void DeletarAluno(AlunoDTO objAlunoDTO) throws ClassNotFoundException, SQLException {

        String sql = "delete from aluno where cpf_aluno = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objAlunoDTO.getCpf_aluno());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    // Fecha ResultSet, PreparedStatement e Connection (evita conexões abertas sobrando no MySQL)
    private void fechar() {
        try {
            if (rs != null) {
                rs.close();
            }
            if (pstm != null) {
                pstm.close();
            }
            if (con != null) {
                con.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
