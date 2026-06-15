package com.poly.utils;

import com.poly.entity.Report;
import com.poly.utils.JpaUtils;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Calendar;
import java.util.List;

@WebServlet("/report")
public class ReportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String yearParam = req.getParameter("year");
        int year = Calendar.getInstance().get(Calendar.YEAR);
        
        if (yearParam != null && !yearParam.trim().isEmpty()) {
            year = Integer.parseInt(yearParam);
        }

        EntityManager em = JpaUtils.getEntityManager();
        String jpql = "SELECT new com.poly.entity.Report(f.video.title, COUNT(f), MAX(f.likeDate), MIN(f.likeDate)) "
                    + "FROM Favorite f WHERE YEAR(f.likeDate) = :year GROUP BY f.video.title";
        
        TypedQuery<Report> query = em.createQuery(jpql, Report.class);
        query.setParameter("year", year);
        List<Report> list = query.getResultList();
        em.close();

        req.setAttribute("reports", list);
        req.setAttribute("selectedYear", year);
        req.getRequestDispatcher("/views/user-favorite.jsp").forward(req, resp);
    }
}