package com.normatravel.servlet;

import com.normatravel.dao.VehicleDAO;
import com.normatravel.model.Vehicle;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/")
public class VehicleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private VehicleDAO vehicleDAO;

    public void init() {
        vehicleDAO = new VehicleDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        try {
            switch (action) {
                case "/new":
                    showNewForm(request, response);
                    break;
                case "/insert":
                    insertVehicle(request, response);
                    break;
                case "/delete":
                    deleteVehicle(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateVehicle(request, response);
                    break;
                default:
                    listVehicles(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listVehicles(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Vehicle> listVehicle = vehicleDAO.getAllVehicles();
        request.setAttribute("listVehicle", listVehicle);
        RequestDispatcher dispatcher = request.getRequestDispatcher("vehicle-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("vehicle-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Vehicle existingVehicle = vehicleDAO.getVehicleById(id);
        request.setAttribute("vehicle", existingVehicle);
        RequestDispatcher dispatcher = request.getRequestDispatcher("vehicle-form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertVehicle(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String plateNumber = request.getParameter("plateNumber");
        String brandModel = request.getParameter("brandModel");
        String type = request.getParameter("type");
        int capacity = Integer.parseInt(request.getParameter("capacity"));
        double pricePerDay = Double.parseDouble(request.getParameter("pricePerDay"));
        String status = request.getParameter("status");

        Vehicle newVehicle = new Vehicle(plateNumber, brandModel, type, capacity, pricePerDay, status);
        vehicleDAO.insertVehicle(newVehicle);
        response.sendRedirect("list");
    }

    private void updateVehicle(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String plateNumber = request.getParameter("plateNumber");
        String brandModel = request.getParameter("brandModel");
        String type = request.getParameter("type");
        int capacity = Integer.parseInt(request.getParameter("capacity"));
        double pricePerDay = Double.parseDouble(request.getParameter("pricePerDay"));
        String status = request.getParameter("status");

        Vehicle v = new Vehicle(id, plateNumber, brandModel, type, capacity, pricePerDay, status);
        vehicleDAO.updateVehicle(v);
        response.sendRedirect("list");
    }

    private void deleteVehicle(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        vehicleDAO.deleteVehicle(id);
        response.sendRedirect("list");
    }
}