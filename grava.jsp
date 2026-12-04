<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*" %>

<%

    //Criar as variaveis e armazenar as informações digitadas pelo usuário
    String vnome      = request.getParameter("txtnome") ;
    String vtelefone  = request.getParameter("txttelefone") ;
    String vcategoria = request.getParameter("txtcategoria") ;
    String vmensagem  = request.getParameter("txtmensagem") ;

    String database = "el_embalagens" ;
    String endereco = "jdbc:mysql://localhost:3306/" + database
                    + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=UTF-8" ;
    String usuario  = "root" ;
    String senha    = "" ;

    String[] drivers = { "com.mysql.cj.jdbc.Driver", "com.mysql.jdbc.Driver" } ;
    Connection conexao = null ;
    String resultado = "" ;
    String detalhe = "" ;

    try {

        boolean achouDriver = false ;
        for ( String driver : drivers ) {
            try {
                Class.forName( driver ) ;
                achouDriver = true ;
                break ;
            } catch ( ClassNotFoundException e ) {
            }
        }
        if ( !achouDriver ) {
            throw new Exception( "Driver do MySQL nao encontrado. Coloque o mysql-connector .jar em WEB-INF/lib" ) ;
        }

        conexao = DriverManager.getConnection( endereco , usuario , senha ) ;

        String sql = "INSERT INTO contatos (nome , telefone , categoria , mensagem) VALUES (?,?,?,?)" ;

        PreparedStatement stm = conexao.prepareStatement(sql) ;
        stm.setString( 1 , vnome ) ;
        stm.setString( 2 , vtelefone ) ;
        stm.setString( 3 , vcategoria ) ;
        stm.setString( 4 , vmensagem ) ;

        stm.execute() ;
        stm.close() ;
        conexao.close() ;

        resultado = "Mensagem enviada com sucesso! Responderemos o quanto antes." ;

    } catch ( Exception erro ) {

        resultado = "Não foi possível enviar sua mensagem agora. Tente novamente em instantes." ;
        detalhe   = erro.toString() ;
        erro.printStackTrace() ;   //também aparece no console do Tomcat

    }
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>EL Embalagens</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <main class="conteudo">
    <h1><%= resultado %></h1>
    <a class="botao" href="index.html#contato">Voltar</a>
  </main>
</body>
</html>