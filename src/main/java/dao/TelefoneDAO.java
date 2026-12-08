package dao;

import dto.TelefoneDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class TelefoneDAO {

    Connection con;
    PreparedStatement pstm;
    ResultSet rs;
    ArrayList<TelefoneDTO> lista = new ArrayList<>();

    public void CadastrarTelefone(TelefoneDTO objTelefoneDTO) throws ClassNotFoundException, SQLException {

        String sql = "insert into telefone (num_telefone, cpf_aluno) values (?,?)";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objTelefoneDTO.getNum_telefone());
            pstm.setString(2, objTelefoneDTO.getCpf_aluno());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public ArrayList<TelefoneDTO> PesquisarTelefone() throws ClassNotFoundException, SQLException {

        String sql = "select * from telefone order by id_telefone";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            rs = pstm.executeQuery();

            while (rs.next()) {
                TelefoneDTO objDTO = new TelefoneDTO();

                objDTO.setId_telefone(rs.getInt("id_telefone"));
                objDTO.setNum_telefone(rs.getString("num_telefone"));
                objDTO.setCpf_aluno(rs.getString("cpf_aluno"));

                lista.add(objDTO);
            }

        } finally {
            fechar();
        }

        return lista;
    }

    public void AtualizarTelefone(TelefoneDTO objTelefoneDTO) throws ClassNotFoundException, SQLException {

        String sql = "update telefone set num_telefone = ?, cpf_aluno = ? where id_telefone = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objTelefoneDTO.getNum_telefone());
            pstm.setString(2, objTelefoneDTO.getCpf_aluno());
            pstm.setInt(3, objTelefoneDTO.getId_telefone());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public void DeletarTelefone(TelefoneDTO objTelefoneDTO) throws ClassNotFoundException, SQLException {

        String sql = "delete from telefone where id_telefone = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setInt(1, objTelefoneDTO.getId_telefone());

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