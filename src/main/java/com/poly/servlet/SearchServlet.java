package com.poly.servlet;

import com.poly.entity.Video;
import com.poly.utils.JpaUtils;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        EntityManager em = JpaUtils.getEntityManager();
        List<Video> list;

        if (keyword != null && !keyword.trim().isEmpty()) {
            TypedQuery<Video> query = em.createQuery("SELECT v FROM Video v WHERE v.title LIKE :keyword", Video.class);
            query.setParameter("keyword", "%" + keyword + "%");
            list = query.getResultList();
        } else {
            list = em.createQuery("SELECT v FROM Video v", Video.class).getResultList();
        }
        
        em.close();
        req.setAttribute("videos", list);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/views/video-search.jsp").forward(req, resp);
    }
}