package com.normatravel.servlet;

import com.normatravel.dao.*;
import com.normatravel.model.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/portal")
public class PortalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private VehicleDAO vehicleDAO = new VehicleDAO();
    private TourPackageDAO tourDAO = new TourPackageDAO();
    private BookingDAO bookingDAO = new BookingDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doGet(req, res);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        String action = req.getParameter("action");
        if (action == null) action = "catalog";

        try {
            switch (action) {
	            case "adminTours":
	                if (!"admin".equals(currentUser.getRole())) {
	                    res.sendRedirect("portal?action=tours");
	                    return;
	                }
	                req.setAttribute("listTour", tourDAO.getAllTours());
	                req.getRequestDispatcher("admin-tours.jsp").forward(req, res);
	                break;
	            case "adminOverview":
	                res.sendRedirect("list"); // sementara untuk 30% prototype
	                break;
	            case "adminGps":
	                res.sendRedirect("list"); // fasa seterusnya (UI-18)
	                break;
	            case "adminReports":
	                res.sendRedirect("list"); // fasa seterusnya (UI-19)
	                break; 
                case "tours":
                    req.setAttribute("listTour", tourDAO.getAllTours());
                    req.getRequestDispatcher("tour-catalog.jsp").forward(req, res);
                    break;
                case "bookings":
                    req.setAttribute("listBooking", bookingDAO.getAllBookings());
                    req.getRequestDispatcher("my-bookings.jsp").forward(req, res);
                    break;
                case "agreement":
                    // Buka skrin UI-07 Booking & Agreement
                    req.setAttribute("bookingType", req.getParameter("bookingType"));
                    req.setAttribute("itemID", req.getParameter("itemID"));
                    req.setAttribute("itemName", req.getParameter("itemName"));
                    req.setAttribute("plateOrDest", req.getParameter("plateOrDest"));
                    req.setAttribute("price", req.getParameter("price"));
                    req.getRequestDispatcher("booking-agreement.jsp").forward(req, res);
                    break;
                case "createBooking":
                    // Simpan tempahan & terus bawa ke UI-08 FPX Payment
                    int newId = createBooking(req, currentUser);
                    res.sendRedirect("portal?action=payment&id=" + newId);
                    break;
                case "payment":
                    int payId = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("booking", bookingDAO.getBookingById(payId));
                    req.getRequestDispatcher("payment.jsp").forward(req, res);
                    break;
                case "processPayment":
                    int bId = Integer.parseInt(req.getParameter("bookingID"));
                    String outcome = req.getParameter("outcome"); // 'success' atau 'failed'
                    String fpxRef = "FPX-" + (int)(Math.random() * 9000 + 1000);
                    String status = "success".equals(outcome) ? "Confirmed" : "Pending";
                    bookingDAO.updatePayment(bId, status, fpxRef);
                    res.sendRedirect("portal?action=receipt&id=" + bId + "&outcome=" + outcome);
                    break;
                case "receipt":
                    int rId = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("booking", bookingDAO.getBookingById(rId));
                    req.setAttribute("outcome", req.getParameter("outcome"));
                    req.getRequestDispatcher("receipt.jsp").forward(req, res);
                    break;
                case "cancelBooking":
                    bookingDAO.updateStatus(Integer.parseInt(req.getParameter("id")), "Cancelled");
                    res.sendRedirect("portal?action=bookings");
                    break;
                case "deleteBooking":
                    bookingDAO.deleteBooking(Integer.parseInt(req.getParameter("id")));
                    res.sendRedirect("portal?action=bookings");
                    break;
                case "addTour":
                    if (!"admin".equals(currentUser.getRole())) {
                    	res.sendRedirect("portal?action=adminTours");
                        return;
                    }
                    TourPackage t = new TourPackage(
                        0, req.getParameter("title"), req.getParameter("destination"),
                        req.getParameter("duration"), Double.parseDouble(req.getParameter("pricePerPax")), "Available"
                    );
                    tourDAO.insertTour(t);
                    res.sendRedirect("portal?action=adminTours");
                    break;
                case "deleteTour":
                    if (!"admin".equals(currentUser.getRole())) {
                    	res.sendRedirect("portal?action=adminTours");
                        return;
                    }
                    tourDAO.deleteTour(Integer.parseInt(req.getParameter("id")));
                    res.sendRedirect("portal?action=adminTours");
                    break;
                default:
                    req.setAttribute("listVehicle", vehicleDAO.getAllVehicles());
                    req.getRequestDispatcher("vehicle-catalog.jsp").forward(req, res);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private int createBooking(HttpServletRequest req, User currentUser) throws SQLException {
        String ref = "NR-" + (int)(Math.random() * 9000 + 1000);
        String type = req.getParameter("bookingType");
        int itemID = Integer.parseInt(req.getParameter("itemID"));
        String itemName = req.getParameter("itemName");
        String plateOrDest = req.getParameter("plateOrDest");
        String pickupLoc = req.getParameter("pickupLocation");
        String pickupDate = req.getParameter("pickupDate");
        String returnLoc = req.getParameter("returnLocation");
        String returnDate = req.getParameter("returnDate");
        int pax = Integer.parseInt(req.getParameter("pax"));
        double price = Double.parseDouble(req.getParameter("price"));
        double total = price * pax;
        String licence = req.getParameter("drivingLicence");
        String sign = req.getParameter("signatureName");

        Booking b = new Booking(
            0, ref, type, itemID, itemName, plateOrDest,
            currentUser.getFullName(), pickupLoc, pickupDate, returnLoc, returnDate,
            pax, total, "Pending", licence, sign, null
        );
        return bookingDAO.insertBooking(b);
    }
}