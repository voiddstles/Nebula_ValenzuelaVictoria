<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Nosotros - Nebula</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/styles.css">
    </head>

    <body>
        
        <%@ include file="/WEB-INF/fragments/navbar.jspf" %>
        
        <h1>Acerca de nosotros</h1>
        <main>
            <section>
                <h2>Planes y precios</h2>
                <div>
                    <div>
                        <h3>Gratuita</h3>
                        <p>Obten lo mejor de la musica sin costo, gozando de unos cuantos anuncios</p>
                        <h4>Caracteristicas</h4>
                        <ul>
                            <li>Musica on demand 24/7</li>
                            <li>Arma hasta 30 playlists</li>
                            <li>Agrega a tus amigos y visualiza su actividad</li>
                        </ul>
                        <span>$0</span>
                    </div>
                    <div>
                        <h3>Basica</h3>
                        <p>Lo mejor de dos mundos a un costo muy bajo</p>
                        <h4>Caracteristicas</h4>
                        <ul>
                            <li>Reproduce tu musica sin anuncios</li>
                            <li>Crea playlists ilimitada</li>
                            <li>Conoce tus tendencias a lo largo del ano</li>
                        </ul>
                        <span>$75</span>
                    </div>
                    <div>
                        <h3>Premium</h3>
                        <p>Tu musica con todos los poderes</p>
                        <h4>Caracteristicas</h4>
                        <ul>
                            <li>Obten 10 tokens mensuales para descargar tu musica</li>
                            <li>El sonido de mayor calidad</li>
                            <li>Accede de manera anticipada a los lanzamientos de tus artistas favoritos</li>
                        </ul>
                        <span>$150</span><span>al mes</span>
                    </div>
                    <section>
                        <form action="newsletter"></form>
                        <label for="txt_email">Suscribete a nuestro newsletter</label>
                        <input type="txt_email" placeholder="tucorreo@dominio.com" type="email" required>
                        <button type="submit" name="btn_subscribe">Suscribir</button>
                    </section>
                    <section>
                        <iframe width="600px" height="500px" src="https://google.com/"></iframe>
                    </section>
                </div>
            </section>
        </main>
        <%@ include file="/WEB-INF/fragments/footer.jspf" %>
    </body>
</html>