package carashop.service;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.persistence.Query;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import carashop.dto.EnumStatus;
import carashop.dto.Jw27Constants;
import carashop.dto.SearchModel;
import carashop.model.Category;
import carashop.model.Product;
import carashop.model.ProductImage;

@Service
public class ProductService extends BaseService<Product> implements Jw27Constants {
	@Override
	public Class<Product> clazz() {
		return Product.class;
	}

	/**
	 * Hàm bổ trợ: Lấy toàn bộ ID của danh mục hiện tại và tất cả các danh mục con trực thuộc (đệ quy)
	 */
	private List<Integer> getAllCategoryIds(int categoryId) {
		List<Integer> ids = new ArrayList<>();
		try {
			Category category = entityManager.find(Category.class, categoryId);
			if (category != null) {
				collectCategoryIds(category, ids);
			}
		} catch (Exception e) {
			// Ghi log nếu cần thiết
		}
		// Đảm bảo luôn có ít nhất ID truyền vào để tránh lỗi cú pháp SQL IN () trống
		if (ids.isEmpty()) {
			ids.add(categoryId);
		}
		return ids;
	}

	private void collectCategoryIds(Category category, List<Integer> ids) {
		ids.add(category.getId());
		if (category.getChildCategories() != null) {
			for (Category child : category.getChildCategories()) {
				collectCategoryIds(child, ids);
			}
		}
	}

	public List<Product> findAllActive() {
		return super.executeNativeSql("SELECT * FROM tbl_product WHERE status = 'ACTIVE'");
	}
	
	// Lấy ra danh sách sản phẩm với danh mục tương ứng (bao gồm cả danh mục con)
	public List<Product> findAllProductByCategory(int categoryId, int productId) {
		List<Integer> categoryIds = getAllCategoryIds(categoryId);
		String idsStr = StringUtils.collectionToCommaDelimitedString(categoryIds);
		
		return super.executeNativeSql("SELECT * FROM tbl_product WHERE status = 'ACTIVE' AND id != " 
				+ productId + " AND category_id IN (" + idsStr + ")");
	}
	
	// Lấy ra danh sách sản phẩm với is_hot true
	public List<Product> findAllActiveAndIsHot() {
		return super.executeNativeSql("SELECT * FROM tbl_product WHERE status = 'ACTIVE' AND is_hot = 1");
	}
	
	// Lấy ra danh sách 8 sản phẩm mới nhất
	public List<Product> findTop8ProductNew() {
	    return super.executeNativeSql("SELECT * FROM tbl_product WHERE status = 'ACTIVE' ORDER BY create_date DESC LIMIT 8");
	}

	// Phương thức kiểm tra (1) file có được upload hay không?
	public boolean isUploadFile(MultipartFile file) {
		if (file == null || file.getOriginalFilename().isEmpty()) {
			return false; // Không upload
		}
		return true; // Có upload
	}

	// Phương thức kiểm tra (2) danh sách file có upload file nào không?
	public boolean isUploadFiles(MultipartFile[] file) {
		if (file == null || file.length == 0) {
			return false; // Không upload file
		}
		return true; // Có upload ít nhất 1 file
	}

	// --------------------------Save add new product to database--------------------------------
	@Transactional
	public Product saveAddProduct(Product product, MultipartFile avatarFile, MultipartFile[] imageFiles)
			throws IOException {
		
		// SỬA LỖI TRANSIENT CHO THÊM MỚI: Lấy Category thực tế trong DB gán lại cho Product
		if (product.getCategory() != null && product.getCategory().getId() != null) {
			Category managedCategory = entityManager.find(Category.class, product.getCategory().getId());
			product.setCategory(managedCategory);
		} else {
			product.setCategory(null);
		}

		// Lưu avatar vào file
		if (isUploadFile(avatarFile)) {
			String path = FOLDER_UPLOAD + "Product/Avatar/" + avatarFile.getOriginalFilename();
			File file = new File(path);
			// Tạo thư mục cha nếu chưa tồn tại
			if (!file.getParentFile().exists()) {
				file.getParentFile().mkdirs();
			}
			avatarFile.transferTo(file);
			product.setAvatar("Product/Avatar/" + avatarFile.getOriginalFilename());
		}

		// Lưu images vào file
		if (isUploadFiles(imageFiles)) { 
			for (MultipartFile imageFile : imageFiles) {
				if (isUploadFile(imageFile)) { 
					String path = FOLDER_UPLOAD + "Product/Image/" + imageFile.getOriginalFilename();
					File file = new File(path);
					if (!file.getParentFile().exists()) {
						file.getParentFile().mkdirs();
					}
					imageFile.transferTo(file);

					ProductImage product_image = new ProductImage();
					product_image.setTitle(imageFile.getOriginalFilename());
					product_image.setPath("Product/Image/" + imageFile.getOriginalFilename());
					product_image.setStatus(EnumStatus.ACTIVE);
					product_image.setCreateDate(new Date());

					product.addRelationalProductImage(product_image);
				}
			}
		}

		return super.saveOrUpdate(product);
	}

	// --------------------------Save edit product--------------------------------
	@Transactional
	public Product saveEditProduct(Product product, MultipartFile avatarFile, MultipartFile[] imageFiles)
			throws IOException {
		// 1. Lấy thực thể đang được quản lý (managed) trong database
		Product dbProduct = super.getById(product.getId());
		
		// 2. Cập nhật các thông tin cơ bản từ form vào thực thể dbProduct
		dbProduct.setName(product.getName());
		dbProduct.setPrice(product.getPrice());
		dbProduct.setSalePrice(product.getSalePrice());
		dbProduct.setProductQuantity(product.getProductQuantity());
		dbProduct.setSize(product.getSize());
		dbProduct.setShortDescription(product.getShortDescription());
		dbProduct.setDetailDescription(product.getDetailDescription());
		dbProduct.setIsHot(product.getIsHot());
		dbProduct.setStatus(product.getStatus());
		dbProduct.setUpdateDate(new Date()); // Gán ngày cập nhật tự động

		// 3. Xử lý cập nhật danh mục Category một cách an toàn
		if (product.getCategory() != null && product.getCategory().getId() != null) {
			Category managedCategory = entityManager.find(Category.class, product.getCategory().getId());
			dbProduct.setCategory(managedCategory);
		} else {
			dbProduct.setCategory(null);
		}

		// 4. Cập nhật thông tin người dùng chỉnh sửa
		if (product.getUserUpdateProduct() != null && product.getUserUpdateProduct().getId() != null) {
			dbProduct.setUserUpdateProduct(product.getUserUpdateProduct());
		}

		// 5. Xử lý tải lên file Avatar mới
		if (isUploadFile(avatarFile)) { 
			// Xóa avatar cũ vật lý trên ổ cứng
			if (dbProduct.getAvatar() != null) {
				String path = FOLDER_UPLOAD + dbProduct.getAvatar();
				File file = new File(path);
				if (file.exists() && file.isFile()) {
					file.delete();
				}
			}

			// Lưu file avatar mới
			String path = FOLDER_UPLOAD + "Product/Avatar/" + avatarFile.getOriginalFilename();
			File file = new File(path);
			if (!file.getParentFile().exists()) {
				file.getParentFile().mkdirs();
			}
			avatarFile.transferTo(file);
			dbProduct.setAvatar("Product/Avatar/" + avatarFile.getOriginalFilename());
		}

		// 6. Xử lý tải lên album hình ảnh chi tiết mới
		if (isUploadFiles(imageFiles)) { 
			for (MultipartFile imageFile : imageFiles) {
				if (isUploadFile(imageFile)) { 
					String path = FOLDER_UPLOAD + "Product/Image/" + imageFile.getOriginalFilename();
					File file = new File(path);
					if (!file.getParentFile().exists()) {
						file.getParentFile().mkdirs();
					}
					imageFile.transferTo(file);

					ProductImage product_image = new ProductImage();
					product_image.setTitle(imageFile.getOriginalFilename());
					product_image.setPath("Product/Image/" + imageFile.getOriginalFilename());
					product_image.setStatus(EnumStatus.ACTIVE);
					product_image.setCreateDate(new Date());

					dbProduct.addRelationalProductImage(product_image);
				}
			}
		}

		// 7. Lưu chính đối tượng dbProduct đã được đồng bộ để tránh lỗi Transient
		return super.saveOrUpdate(dbProduct);
	}

	//-----------------------DELETE PRODUCT-----------------------
	@Autowired
	private ProductImageService product_imageService;

	@Transactional
	public void deleteProduct(Product product) {
		String sql = "select * from tbl_product_image where product_id = " + product.getId();
		List<ProductImage> product_images = product_imageService.executeNativeSql(sql);
		
		// Xóa ảnh phụ một cách an toàn
		for (ProductImage product_image : product_images) {
			if (product_image.getPath() != null) {
				String path = FOLDER_UPLOAD + product_image.getPath();
				File file = new File(path);
				if (file.exists() && file.isFile()) {
					file.delete();
				}
			}
		}

		// Xóa ảnh đại diện (avatar) một cách an toàn
		if (product.getAvatar() != null) {
			String path = FOLDER_UPLOAD + product.getAvatar();
			File file = new File(path);
			if (file.exists() && file.isFile()) {
				file.delete();
			}
		}

		super.delete(product);
	}

	@Transactional
	public void deleteProductById(int id) {
		super.deleteById(id);
	}

	@Transactional
	public void inactiveProduct(Product product) {
		super.saveOrUpdate(product);
	}

	// -----------------------------searchProduct (Admin)----------------------------
	public List<Product> searchProduct(SearchModel productSearch) {
		String sql = "SELECT * FROM tbl_product p WHERE 1=1";

		if (!"ALL".equals(productSearch.getStatus())) { 
			String status = productSearch.getStatus();
			sql += " AND p.status = '" + status + "'";
		}

		// Lọc theo cây danh mục Admin
		if (productSearch.getCategoryId() != 0) {
			List<Integer> categoryIds = getAllCategoryIds(productSearch.getCategoryId());
			String idsStr = StringUtils.collectionToCommaDelimitedString(categoryIds);
			sql += " AND p.category_id IN (" + idsStr + ")";
		}

		if (!StringUtils.isEmpty(productSearch.getKeyword())) {
			// Phòng chống lỗi SQL injection cơ bản bằng cách loại bỏ/thay thế ký tự '
			String keyword = productSearch.getKeyword().toLowerCase().replace("'", "''");

			sql += " AND (LOWER(p.name) like '%" + keyword + "%'" 
					+ " OR LOWER(p.short_description) like '%" + keyword + "%'" 
					+ " OR LOWER(p.seo) like '%" + keyword + "%')";
		}

		if (!StringUtils.isEmpty(productSearch.getBeginDate()) && !StringUtils.isEmpty(productSearch.getEndDate())) {
			String beginDate = productSearch.getBeginDate();
			String endDate = productSearch.getEndDate();

			sql += " AND p.create_date BETWEEN '" + beginDate + "' AND '" + endDate + "'";
		}
		
		sql += " ORDER BY p.create_date DESC";
		return super.executeNativeSql(sql);
	}

	// -----------------------------searchListProduct (Client / Bộ lọc mới)----------------------------
	public List<Product> searchListProduct(SearchModel productSearch) {
		String sql = "SELECT * FROM tbl_product p WHERE 1=1 AND p.status = 'ACTIVE'";

		// Lọc theo Category ID (Bao gồm danh mục hiện tại và các danh mục con trực thuộc)
		if (productSearch.getCategoryId() != 0) {
			List<Integer> categoryIds = getAllCategoryIds(productSearch.getCategoryId());
			String idsStr = StringUtils.collectionToCommaDelimitedString(categoryIds);
			sql += " AND p.category_id IN (" + idsStr + ")";
		}

		// Tìm kiếm theo từ khóa keyword
		if (!StringUtils.isEmpty(productSearch.getKeyword())) {
			String keyword = productSearch.getKeyword().toLowerCase().replace("'", "''");
			sql += " AND (LOWER(p.name) like '%" + keyword + "%')";
		}

		// ĐỒNG BỘ: Bộ lọc dựa theo "Giá Bán Thực Tế" (Nếu có salePrice thì lấy salePrice, ngược lại lấy price gốc)
		if (productSearch.getPriceCheck() != 0) {
			String actualPriceExpr = "(CASE WHEN p.sale_price > 0 THEN p.sale_price ELSE p.price END)";
			switch (productSearch.getPriceCheck()) {
			case 1:
				sql += " AND " + actualPriceExpr + " < 100000"; // Dưới 100.000₫
				break;
			case 2:
				sql += " AND " + actualPriceExpr + " BETWEEN 100000 AND 300000"; // 100.000₫ - 300.000₫
				break;
			case 3:
				sql += " AND " + actualPriceExpr + " BETWEEN 300000 AND 500000"; // 300.000₫ - 500.000₫
				break;
			case 4:
				sql += " AND " + actualPriceExpr + " BETWEEN 500000 AND 1000000"; // 500.000₫ - 1.000.000₫
				break;
			case 5:
				sql += " AND " + actualPriceExpr + " > 1000000"; // Trên 1.000.000₫
				break;
			default:
				break;
			}
		}

		// ĐỒNG BỘ: Bộ lọc kích cỡ thú cưng (S, M, L) thay vì kích cỡ quần áo
		if (productSearch.getSizeCheck() != null && !StringUtils.isEmpty(productSearch.getSizeCheck())) {
			switch (productSearch.getSizeCheck()) {
			case "S":
				sql += " AND p.size LIKE '%S%'";
				break;
			case "M":
				sql += " AND p.size LIKE '%M%'";
				break;
			case "L":
				sql += " AND p.size LIKE '%L%'";
				break;
			default:
				break;
			}
		}

		// Sắp xếp sản phẩm theo tùy chọn dựa trên "Giá Bán Thực Tế"
		if (productSearch.getSortOption() != null && !productSearch.getSortOption().isEmpty()) {
			String actualPriceExpr = "(CASE WHEN p.sale_price > 0 THEN p.sale_price ELSE p.price END)";
		    switch (productSearch.getSortOption()) {
		        case "nameASC": 
		            sql += " ORDER BY LOWER(p.name) COLLATE utf8mb4_unicode_ci ASC";
		            break;
		        case "nameDESC": 
		            sql += " ORDER BY LOWER(p.name) COLLATE utf8mb4_unicode_ci DESC";
		            break;
		        case "priceASC": 
		            sql += " ORDER BY " + actualPriceExpr + " ASC";
		            break;
		        case "priceDESC": 
		            sql += " ORDER BY " + actualPriceExpr + " DESC";
		            break;
		        default:
		            sql += " ORDER BY p.create_date DESC"; 
		            break;
		    }
		} else {
		    sql += " ORDER BY p.create_date DESC";
		}
		return super.executeNativeSql(sql);
	}
	
	// Lấy ra danh sách kích cỡ từ product
	public List<String> getSizesForProduct(int productId) {
		String sql = "SELECT size FROM tbl_product WHERE id = :productId";
		Query query = entityManager.createNativeQuery(sql);
		query.setParameter("productId", productId);
		@SuppressWarnings("unchecked")
		List<String> sizes = query.getResultList();
		return sizes;
	}
}