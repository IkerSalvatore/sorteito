package mx.edu.utez.suerte;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Random;

@WebServlet("/SorteoServlet")
public class SorteoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Random random = new Random();

        int numero = random.nextInt(12) + 1;

        if(numero == 7 || numero == 12){

            request.setAttribute("resultado", "GANASTE");
            request.setAttribute("numero", numero);

            request.getRequestDispatcher("resultado.jsp")
                    .forward(request,response);

        }else if(numero == 3 || numero == 10){

            request.setAttribute("resultado", "PERDISTE");
            request.setAttribute("numero", numero);

            request.getRequestDispatcher("resultado.jsp")
                    .forward(request,response);

        }else{

            request.setAttribute("mensaje","Sigue intentando");
            request.setAttribute("numero",numero);

            request.getRequestDispatcher("index.jsp")
                    .forward(request,response);

        }

    }
}