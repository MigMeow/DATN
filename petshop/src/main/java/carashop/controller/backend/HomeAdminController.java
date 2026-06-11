package carashop.controller.backend;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Calendar;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import carashop.controller.BaseController;
import carashop.dto.EnumStatus;
import carashop.model.Product;
import carashop.model.SaleOrder;
import carashop.model.SaleOrderProduct;
import carashop.model.User;
import carashop.service.SaleOrderProductService;
import carashop.service.SaleOrderService;
import carashop.service.UserService;

@Controller
@RequestMapping("/admin/")
public class HomeAdminController extends BaseController {

	@Autowired
	private UserService userService;

	@Autowired
	private SaleOrderService saleOrderService;

	@Autowired
	private SaleOrderProductService saleOrderProductService;

	@RequestMapping(value = "home", method = RequestMethod.GET)
	public String home(final Model model, final HttpServletRequest request) {

		// Thống kê sản phẩm đã bán theo số lượng
		List<SaleOrderProduct> saleOrderProducts = saleOrderProductService.findAllActive();
		int totalProducts = 0;
		for (SaleOrderProduct saleOrderProduct : saleOrderProducts) {
			if (saleOrderProduct.getSaleOrder().getStatus() == EnumStatus.DELIVERED) {
				totalProducts += saleOrderProduct.getQuantity();
			}
		}
		model.addAttribute("totalProducts", totalProducts);

		// Thống kê đơn hàng
		List<SaleOrder> saleOrders = saleOrderService.findAll();
		int orders = saleOrders.size();
		model.addAttribute("orders", orders);

		// Tính tổng doanh số bán hàng
		BigDecimal totalSales = BigDecimal.ZERO;
		for (SaleOrder saleOrder : saleOrders) {
			if (saleOrder.getStatus() == EnumStatus.DELIVERED) {
				BigDecimal orderTotal;
				if (saleOrder.getTotal() == null) {
					orderTotal = BigDecimal.ZERO;
				} else {
					orderTotal = saleOrder.getTotal();
				}
				totalSales = totalSales.add(orderTotal);
			}
		}
		model.addAttribute("totalSales", totalSales);

		// Thống kê khách hàng
		List<User> users = userService.findAllGuestUsers();
		int visitors = users.size();
		model.addAttribute("visitors", visitors);

		// Thống kê doanh thu theo tháng từ cơ sở dữ liệu
		String year = request.getParameter("year");
		if (!StringUtils.isEmpty(year)) {
			List<BigDecimal> dashboardRevenue = saleOrderService.getMoneyByMonths(Integer.parseInt(year));
			model.addAttribute("dashboardRevenue", dashboardRevenue);

			List<BigInteger> dashboardOrder = saleOrderService.getOrderByMonths(Integer.parseInt(year));
			model.addAttribute("dashboardOrder", dashboardOrder);

			List<BigDecimal> dashboardProduct = saleOrderService.getProductByMonths(Integer.parseInt(year));
			model.addAttribute("dashboardProduct", dashboardProduct);
		}

		// lấy ra danh sách sản phẩm bán chạy nhất
		List<Product> topSellingProducts = saleOrderProductService.findTopSellingProducts();
		model.addAttribute("topSellingProducts", topSellingProducts);

		return "backend/home";
	}

	// Xử lý yêu cầu xuất file Excel báo cáo doanh thu theo năm
	@RequestMapping(value = "export-revenue-excel", method = RequestMethod.GET)
	public void exportToExcel(final HttpServletRequest request, HttpServletResponse response) throws IOException {
		String yearParam = request.getParameter("year");

		// Nếu không chọn năm, hệ thống tự lấy năm hiện tại
		if (StringUtils.isEmpty(yearParam)) {
			yearParam = String.valueOf(Calendar.getInstance().get(Calendar.YEAR));
		}

		final String targetYear = yearParam;

		response.setContentType("application/octet-stream");
		String headerKey = "Content-Disposition";
		String headerValue = "attachment; filename=bao_cao_doanh_thu_" + targetYear + ".xlsx";
		response.setHeader(headerKey, headerValue);

		// Lấy danh sách tất cả các đơn hàng thành công
		List<SaleOrder> allOrders = saleOrderService.findAll();

		// Lọc ra các đơn hàng ở trạng thái DELIVERED và thuộc năm được chọn
		List<SaleOrder> filteredOrders = allOrders.stream().filter(order -> order.getStatus() == EnumStatus.DELIVERED)
				.filter(order -> {
					if (order.getCreateDate() == null)
						return false;

					Calendar cal = Calendar.getInstance();
					cal.setTime(order.getCreateDate()); // Sử dụng getCreateDate() chuẩn của bạn
					return cal.get(Calendar.YEAR) == Integer.parseInt(targetYear);
				}).collect(Collectors.toList());

		// Thực hiện xuất file ra client
		RevenueExcelExporter excelExporter = new RevenueExcelExporter(filteredOrders, targetYear);
		excelExporter.export(response);
	}
}