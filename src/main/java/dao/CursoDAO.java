package dao;

import dto.CursoDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class CursoDAO {

    Connection con;
    PreparedStatement pstm;
    ResultSet rs;
    ArrayList<CursoDTO> lista = new ArrayList<>();

    public void CadastrarCurso(CursoDTO objCursoDTO) throws ClassNotFoundException {

        String sql = "insert into Curso (nome_curso, carga_horaria) values (?,?)";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objCursoDTO.getNome_curso());
            pstm.setInt(2, objCursoDTO.getCarga_horaria());

            pstm.execute();
            pstm.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public ArrayList<CursoDTO> PesquisarCurso() throws ClassNotFoundException {

        String sql = "select * from Curso";
        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            rs = pstm.executeQuery();

            while (rs.next()) {
                CursoDTO objCursoDTO = new CursoDTO();

                objCursoDTO.setCod_curso(rs.getInt("cod_curso"));
                objCursoDTO.setNome_curso(rs.getString("nome_curso"));
                objCursoDTO.setCarga_horaria(rs.getInt("carga_horaria"));

                lista.add(objCursoDTO);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public void AtualizarCurso(CursoDTO objCursoDTO) throws ClassNotFoundException {

        String sql = "update Curso set nome_curso = ?, carga_horaria = ? where cod_curso = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objCursoDTO.getNome_curso());
            pstm.setInt(2, objCursoDTO.getCarga_horaria());
            pstm.setInt(3, objCursoDTO.getCod_curso());

            pstm.execute();
            pstm.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public void DeletarCurso(CursoDTO objCursoDTO) throws ClassNotFoundException {

        String sql = "delete from Curso where cod_curso = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setInt(1, objCursoDTO.getCod_curso());

            pstm.execute();

            pstm.close();

        } catch (SQLException e) {

        }
    }
}