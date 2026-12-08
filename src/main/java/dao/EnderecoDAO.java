package dao;

import dto.EnderecoDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class EnderecoDAO {

    Connection con;
    PreparedStatement pstm;
    ResultSet rs;
    ArrayList<EnderecoDTO> lista = new ArrayList<>();

    public void CadastrarEndereco(EnderecoDTO objEnderecoDTO) throws ClassNotFoundException, SQLException {

        String sql = "insert into endereco (logradouro, bairro, complemento, numero, cep, cidade, estado, cpf_aluno) values (?,?,?,?,?,?,?,?)";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objEnderecoDTO.getLogradouro());
            pstm.setString(2, objEnderecoDTO.getBairro());
            pstm.setString(3, objEnderecoDTO.getComplemento());
            pstm.setString(4, objEnderecoDTO.getNumero());
            pstm.setString(5, objEnderecoDTO.getCep());
            pstm.setString(6, objEnderecoDTO.getCidade());
            pstm.setString(7, objEnderecoDTO.getEstado());
            pstm.setString(8, objEnderecoDTO.getCpf_aluno());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public ArrayList<EnderecoDTO> PesquisarEndereco() throws ClassNotFoundException, SQLException {

        String sql = "select * from endereco order by id_endereco";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            rs = pstm.executeQuery();

            while (rs.next()) {
                EnderecoDTO objDTO = new EnderecoDTO();

                objDTO.setId_endereco(rs.getInt("id_endereco"));
                objDTO.setLogradouro(rs.getString("logradouro"));
                objDTO.setBairro(rs.getString("bairro"));
                objDTO.setComplemento(rs.getString("complemento"));
                objDTO.setNumero(rs.getString("numero"));
                objDTO.setCep(rs.getString("cep"));
                objDTO.setCidade(rs.getString("cidade"));
                objDTO.setEstado(rs.getString("estado"));
                objDTO.setCpf_aluno(rs.getString("cpf_aluno"));

                lista.add(objDTO);
            }

        } finally {
            fechar();
        }

        return lista;
    }

    public void AtualizarEndereco(EnderecoDTO objEnderecoDTO) throws ClassNotFoundException, SQLException {

        String sql = "update endereco set logradouro = ?, bairro = ?, complemento = ?, numero = ?, cep = ?, cidade = ?, estado = ?, cpf_aluno = ? where id_endereco = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setString(1, objEnderecoDTO.getLogradouro());
            pstm.setString(2, objEnderecoDTO.getBairro());
            pstm.setString(3, objEnderecoDTO.getComplemento());
            pstm.setString(4, objEnderecoDTO.getNumero());
            pstm.setString(5, objEnderecoDTO.getCep());
            pstm.setString(6, objEnderecoDTO.getCidade());
            pstm.setString(7, objEnderecoDTO.getEstado());
            pstm.setString(8, objEnderecoDTO.getCpf_aluno());
            pstm.setInt(9, objEnderecoDTO.getId_endereco());

            pstm.execute();

        } finally {
            fechar();
        }
    }

    public void DeletarEndereco(EnderecoDTO objEnderecoDTO) throws ClassNotFoundException, SQLException {

        String sql = "delete from endereco where id_endereco = ?";

        con = new ConexaoDAO().conexaoBD();

        try {
            pstm = con.prepareStatement(sql);

            pstm.setInt(1, objEnderecoDTO.getId_endereco());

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

