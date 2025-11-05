<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Comunidad - Nebula</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/styles.css">
    </head>
    <body class="page-registration-community">
        
        <%@ include file="/WEB-INF/fragments/navbar.jspf" %>
        
        <header>
            <h1>Una comunidad que crece dia con dia</h1>
        </header>
        <main>
            <div class="table-container">
                <h3>Bienvenidos los nuevos usuarios</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Nombre</th>
                            <th>Nickname</th>
                            <th>Fecha de registro</th>
                            <th>Tipo de cuenta</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>
                                <div class="user-info">
                                    <img src="https://tse2.mm.bing.net/th/id/OIP.X3ZRhRjtYssh6WIcslFEIQHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" alt="Avatar de Victoria">
                                    <div>
                                        <strong>Victoria Valenzuela</strong>
                                        <span class="user-email">victoria.valenzuela241556@potros.itson.edu.mx</span>
                                    </div>
                                </div>
                            </td>
                            <td>Vic</td>
                            <td>22 de septiembre de 2025</td>
                            <td>
                                <span class="status">Premium</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </main>
        <%@ include file="/WEB-INF/fragments/footer.jspf" %>
    </body>
</html>