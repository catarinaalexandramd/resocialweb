package dao;

import dto.MatriculaDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;

public class MatriculaDAO {

    Connection con;
    PreparedStatement pstm;
    ResultSet rs;
    ArrayList<MatriculaDTO> lista = new ArrayList<>();

    public void CadastrarMatricula(MatriculaDTO objMatriculaDTO) throws ClassNotFoundException, SQLException {

        String sql = "insert into matricula (cod_matricula, situacao, ira, data_ingresso, data_conclusao, cpf_aluno, cod_curso) values (?,?,?,?,?,?,?)";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setInt(1, objMatriculaDTO.getCod_matricula());
            pstm.setString(2, objMatriculaDTO.getSituacao());
            pstm.setInt(3, objMatriculaDTO.getIra());
            pstm.setTimestamp(4, objMatriculaDTO.getData_ingresso() == null ? null : Timestamp.valueOf(objMatriculaDTO.getData_ingresso()));
            pstm.setTimestamp(5, objMatriculaDTO.getData_conclusao() == null ? null : Timestamp.valueOf(objMatriculaDTO.getData_conclusao()));
            pstm.setString(6, objMatriculaDTO.getCpf_aluno());
            pstm.setInt(7, objMatriculaDTO.getCod_curso());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public ArrayList<MatriculaDTO> PesquisarMatricula() throws ClassNotFoundException, SQLException {

        String sql = "select * from matricula order by cod_matricula";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            rs = pstm.executeQuery();

            while (rs.next()) {
                MatriculaDTO objDTO = new MatriculaDTO();

                objDTO.setCod_matricula(rs.getInt("cod_matricula"));
                objDTO.setSituacao(rs.getString("situacao"));
                objDTO.setIra(rs.getInt("ira"));
                Timestamp data_ingresso_sql = rs.getTimestamp("data_ingresso");
                if (data_ingresso_sql != null) {
                    objDTO.setData_ingresso(data_ingresso_sql.toLocalDateTime());
                }
                Timestamp data_conclusao_sql = rs.getTimestamp("data_conclusao");
                if (data_conclusao_sql != null) {
                    objDTO.setData_conclusao(data_conclusao_sql.toLocalDateTime());
                }
                objDTO.setCpf_aluno(rs.getString("cpf_aluno"));
                objDTO.setCod_curso(rs.getInt("cod_curso"));

                lista.add(objDTO);
            }

        } finally {
            fechar();
        }

        return lista;
    }

    public void AtualizarMatricula(MatriculaDTO objMatriculaDTO) throws ClassNotFoundException, SQLException {

        String sql = "update matricula set situacao = ?, ira = ?, data_ingresso = ?, data_conclusao = ?, cpf_aluno = ?, cod_curso = ? where cod_matricula = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objMatriculaDTO.getSituacao());
            pstm.setInt(2, objMatriculaDTO.getIra());
            pstm.setTimestamp(3, objMatriculaDTO.getData_ingresso() == null ? null : Timestamp.valueOf(objMatriculaDTO.getData_ingresso()));
            pstm.setTimestamp(4, objMatriculaDTO.getData_conclusao() == null ? null : Timestamp.valueOf(objMatriculaDTO.getData_conclusao()));
            pstm.setString(5, objMatriculaDTO.getCpf_aluno());
            pstm.setInt(6, objMatriculaDTO.getCod_curso());
            pstm.setInt(7, objMatriculaDTO.getCod_matricula());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public void DeletarMatricula(MatriculaDTO objMatriculaDTO) throws ClassNotFoundException, SQLException {

        String sql = "delete from matricula where cod_matricula = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setInt(1, objMatriculaDTO.getCod_matricula());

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


