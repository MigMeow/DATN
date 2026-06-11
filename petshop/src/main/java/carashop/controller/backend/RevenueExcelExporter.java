package carashop.controller.backend;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFFont;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import carashop.model.SaleOrder;

public class RevenueExcelExporter {
    private XSSFWorkbook workbook;
    private XSSFSheet sheet;
    private List<SaleOrder> listOrders;
    private String year;

    // Hàm khởi tạo nhận vào danh sách đơn hàng và năm cần xuất báo cáo
    public RevenueExcelExporter(List<SaleOrder> listOrders, String year) {
        this.listOrders = listOrders;
        this.year = year;
        workbook = new XSSFWorkbook();
    }

    // Thiết lập tiêu đề báo cáo và các tiêu đề cột
    private void writeHeaderLine() {
        sheet = workbook.createSheet("Doanh Thu");
        
        // Dòng 0: Tiêu đề lớn của báo cáo
        Row titleRow = sheet.createRow(0);
        CellStyle titleStyle = workbook.createCellStyle();
        XSSFFont titleFont = workbook.createFont();
        titleFont.setBold(true);
        titleFont.setFontHeight(16);
        titleStyle.setFont(titleFont);
        titleStyle.setAlignment(HorizontalAlignment.CENTER);
        
        createCell(titleRow, 0, "BÁO CÁO DOANH THU NĂM " + year, titleStyle);
        sheet.addMergedRegion(new org.apache.poi.ss.util.CellRangeAddress(0, 0, 0, 5));
        
        // Dòng 2: Tiêu đề của từng cột dữ liệu
        Row headerRow = sheet.createRow(2);
        CellStyle headerStyle = workbook.createCellStyle();
        XSSFFont font = workbook.createFont();
        font.setBold(true);
        font.setFontHeight(12);
        headerStyle.setFont(font);
        headerStyle.setBorderBottom(BorderStyle.MEDIUM);
        headerStyle.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        headerStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);

        createCell(headerRow, 0, "STT", headerStyle);
        createCell(headerRow, 1, "Mã Đơn Hàng", headerStyle);
        createCell(headerRow, 2, "Khách Hàng", headerStyle);
        createCell(headerRow, 3, "Ngày Đặt", headerStyle);
        createCell(headerRow, 4, "Số Điện Thoại", headerStyle);
        createCell(headerRow, 5, "Tổng Tiền (VNĐ)", headerStyle);
    }

    // Hàm bổ trợ để tạo một ô (Cell) và định dạng dữ liệu trong ô đó
    private void createCell(Row row, int columnCount, Object value, CellStyle style) {
        sheet.autoSizeColumn(columnCount);
        Cell cell = row.createCell(columnCount);
        if (value instanceof Integer) {
            cell.setCellValue((Integer) value);
        } else if (value instanceof BigDecimal) {
            cell.setCellValue(((BigDecimal) value).doubleValue());
        } else {
            cell.setCellValue((String) value);
        }
        cell.setCellStyle(style);
    }

    // Ghi dữ liệu từ danh sách đơn hàng vào bảng
    private void writeDataLines() {
        int rowCount = 3; // Dữ liệu đơn hàng bắt đầu ghi từ dòng thứ 3 trở đi

        CellStyle style = workbook.createCellStyle();
        XSSFFont font = workbook.createFont();
        font.setFontHeight(11);
        style.setFont(font);

        // Định dạng số tiền (phân cách hàng nghìn) cho dễ đọc
        CellStyle currencyStyle = workbook.createCellStyle();
        currencyStyle.setFont(font);
        DataFormat format = workbook.createDataFormat();
        currencyStyle.setDataFormat(format.getFormat("#,##0"));

        BigDecimal totalRevenue = BigDecimal.ZERO;
        int index = 1;

        for (SaleOrder order : listOrders) {
            Row row = sheet.createRow(rowCount++);
            int columnCount = 0;

            createCell(row, columnCount++, index++, style);
            createCell(row, columnCount++, order.getCode() != null ? order.getCode() : "N/A", style);
            createCell(row, columnCount++, order.getCustomerName() != null ? order.getCustomerName() : "Khách vãng lai", style);
            createCell(row, columnCount++, order.getCreateDate() != null ? order.getCreateDate().toString() : "", style);
            createCell(row, columnCount++, order.getCustomerMobile() != null ? order.getCustomerMobile() : "", style);
            
            BigDecimal amount = order.getTotal() != null ? order.getTotal() : BigDecimal.ZERO;
            createCell(row, columnCount++, amount, currencyStyle);
            
            totalRevenue = totalRevenue.add(amount);
        }

        // Tạo dòng tính Tổng Doanh Thu ở dưới cùng
        Row totalRow = sheet.createRow(rowCount);
        CellStyle totalStyle = workbook.createCellStyle();
        XSSFFont totalFont = workbook.createFont();
        totalFont.setBold(true);
        totalFont.setFontHeight(12);
        totalStyle.setFont(totalFont);
        totalStyle.setBorderTop(BorderStyle.DOUBLE);

        createCell(totalRow, 0, "TỔNG DOANH THU", totalStyle);
        sheet.addMergedRegion(new org.apache.poi.ss.util.CellRangeAddress(rowCount, rowCount, 0, 4));
        
        CellStyle totalCurrencyStyle = workbook.createCellStyle();
        totalCurrencyStyle.setFont(totalFont);
        totalCurrencyStyle.setBorderTop(BorderStyle.DOUBLE);
        totalCurrencyStyle.setDataFormat(format.getFormat("#,##0"));
        
        createCell(totalRow, 5, totalRevenue, totalCurrencyStyle);
    }

    // Hàm xuất dữ liệu ra OutputStream của HttpServletResponse
    public void export(HttpServletResponse response) throws IOException {
        writeHeaderLine();
        writeDataLines();

        ServletOutputStream outputStream = response.getOutputStream();
        workbook.write(outputStream);
        workbook.close();
        outputStream.close();
    }
}