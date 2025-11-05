<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Nebula music</title>
        <meta charset="UTF-8">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/styles.css"/>
    </head>
    <body>
        
        <%@ include file="/WEB-INF/fragments/navbar.jspf" %>
        
        <header class="principal" >
            <img src="${pageContext.request.contextPath}/imgs/cover.jpg">
            <h1> Tu musica en la <span>nube</span> y en tu <span> espacio</span></h1>
        </header>

        <main>
            <section>
                <article>
                    <img src="https://allgo.org/wp-content/uploads/Cover_8.25Blog.png"
                         width="250px" height="250px"/>
                    <h3>Musica nueva</h3>
                    <p>La musica mas nueva que hay, <i>"Escuchalo ya"</i>
                    estara disponible proximamente.
                    </p>
                </article>
            </section>
            
            <section id="news">
                <article>
                    <img src="https://png.pngtree.com/png-clipart/20240806/original/pngtree-illustration-of-children-music-png-image_15718439.png"
                         width="250px" height="250px"/>
                    <div>
                        <h3>Muchas mas secciones</h3>
                        <p>Se convertira en tu musica <i>favorita</i>
                        y tu estacion de confianza.
                        </p>
                    </div>
                </article>
            </section>

            <section>
                <article>
                    <img src="https://img.freepik.com/vector-premium/musica-vibrante-dibujando-colorida-coleccion-instrumentos-musicales-notas_1300528-17923.jpg"
                         width="250px" height="250px"/>
                    <h3>Muchas mas opciones disponibles</h3>
                    <p>Escoge de todo lo que hay<i> Solo para ti</i>
                    Stay tuned!!!!!
                    </p>
                </article>
            </section>
        </main>

        <%@ include file="/WEB-INF/fragments/footer.jspf" %>
    </body>
</html>