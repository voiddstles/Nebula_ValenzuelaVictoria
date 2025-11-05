<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registrate - Nebula</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/styles.css">
    </head>
    <body class="page-registration-community">
        
        <%@ include file="/WEB-INF/fragments/navbar.jspf" %>
        
        <header>
            <h1>Registro de Usuarios</h1>
        </header>
        <main>
            <div class="form-container">
                <form name="form_nuevo_usuario" method="GET" action="${pageContext.request.contextPath}/comunidad.jsp" enctype="application/x-www-form-urlencoded">
                    
                    <div class="form-header">
                        <h3>Nuevo usuario</h3>
                        <p>Completa la información y envía tus datos</p>
                    </div>

                    <div class="form-group">
                        <label for="txt_name">Nombre</label>
                        <input id="txt_name" name="txt_name" type="text" required>
                        <p class="help-text">Tu nombre completo</p>
                    </div>

                    <div class="form-group">
                        <label for="txt_mail">Correo</label>
                        <input id="txt_mail" name="txt_mail" type="email" required>
                        <p class="help-text">Tu correo para recibir notificaciones</p>
                    </div>

                    <div class="form-group">
                        <label for="txt_password">Contraseña</label>
                        <input id="txt_password" name="txt_password" type="password" required>
                        <p class="help-text">La contraseña para iniciar sesión</p>
                    </div>
                    
                    <div class="form-group">
                        <label for="txt_nickname">Pseudónimo</label>
                        <input id="txt_nickname" name="txt_nickname" type="text" required>
                        <p class="help-text">Tu pseudónimo para identificarte por otros usuarios</p>
                    </div>

                    <div class="form-group">
                        <label>Estado</label>
                        <div class="radio-group">
                            <input type="radio" value="activo" id="rad_active" name="rad_status">
                            <label for="rad_active">Activo</label>
                            
                            <input type="radio" value="inactivo" id="rad_inactive" name="rad_status">
                            <label for="rad_inactive">Inactivo</label>
                            
                            <input type="radio" value="pendiente" id="rad_pending" name="rad_status">
                            <label for="rad_pending">Pendiente</label>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="sel_account">Cuenta</label>
                        <select name="sel_account" id="sel_account">
                            <option value="">-Selecciona-</option>
                            <option value="gratis">Gratuita</option>
                            <option value="basica">Básica</option>
                            <option value="premium">Premium</option>
                        </select>
                        <p class="help-text">Tu tipo de cuenta para desbloquear características</p>
                    </div>

                    <div class="form-group">
                        <label for="txt_dob">Fecha de nacimiento</label>
                        <input id="txt_dob" type="date" name="txt_dob" required>
                        <p class="help-text">Tu fecha de nacimiento</p>
                    </div>
                    
                    <div class="checkbox-group form-group">
                        <input id="chk_tyc" type="checkbox" name="chk_tyc" value="aceptado" required>
                        <label for="chk_tyc">Aceptar términos y condiciones</label>
                        <p class="help-text">Debes aceptar antes de poder registrar tu cuenta</p>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">Registrar</button>
                        <button type="reset" class="btn btn-secondary">Cancelar</button>
                    </div>
                </form>
            </div>
        </main>
        
        <%@ include file="/WEB-INF/fragments/footer.jspf" %>    
        
    </body>
</html>