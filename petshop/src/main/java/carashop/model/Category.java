package carashop.model;

import java.util.Date;
import java.util.HashSet;
import java.util.Set;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import carashop.dto.EnumStatus;

@Entity
@Table(name = "tbl_category")
public class Category extends BaseModel {

	@Column(name = "name", length = 300, nullable = false)
	private String name;

	@Column(name = "description", length = 500, nullable = true)
	private String description;

	@Column(name = "seo", length = 1000, nullable = true)
	private String seo;

	// ================== CẤU TRÚC DANH MỤC CHA - CON (MỚI THÊM) ==================
	
	// Thiết lập mối quan hệ Many-to-One: Một danh mục con thuộc về 1 danh mục cha
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "parent_id")
	private Category parent;

	// Thiết lập mối quan hệ One-to-Many: Một danh mục cha chứa nhiều danh mục con
	@OneToMany(cascade = CascadeType.ALL, fetch = FetchType.LAZY, mappedBy = "parent")
	private Set<Category> childCategories = new HashSet<Category>();

	// Hàm tiện ích để thêm danh mục con một cách an toàn
	public void addChildCategory(Category child) {
		childCategories.add(child);
		child.setParent(this);
	}

	// Hàm tiện ích để xóa danh mục con một cách an toàn
	public void removeChildCategory(Category child) {
		childCategories.remove(child);
		child.setParent(null);
	}
	
	// ============================================================================

	// ----------Mapping one-to-many: tbl_category-to-tbl_product----------
	@OneToMany(cascade = CascadeType.ALL, fetch = FetchType.LAZY, mappedBy = "category")
	private Set<Product> products = new HashSet<Product>();

	// Methods add and remove elements in relational product list
	public void addRelationalProduct(Product product) {
		products.add(product);
		product.setCategory(this);
	}

	public void removeRelationalProduct(Product product) {
		products.remove(product);
		product.setCategory(null);
	}
	// --------------------------------------------------------------------------

	// Mapping many-to-one: tbl_category-to-tbl_user (for create category)
	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "create_by")
	private User userCreateCategory;

	// Mapping many-to-one: tbl_category-to-tbl_user (for update category)
	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "update_by")
	private User userUpdateCategory;

	// Constructor mặc định (Không đổi)
	public Category() {
		super();
	}

	// Constructor đầy đủ cũ (Giữ nguyên để tránh lỗi biên dịch ở các file khác)
	public Category(Integer id, Date createDate, Date updateDate, EnumStatus status, String name, String description,
			String seo, Set<Product> products, User userCreateCategory, User userUpdateCategory) {
		super(id, createDate, updateDate, status);
		this.name = name;
		this.description = description;
		this.seo = seo;
		this.products = products;
		this.userCreateCategory = userCreateCategory;
		this.userUpdateCategory = userUpdateCategory;
	}

	// Getter và Setter cho phần Danh mục cha - con (Mới thêm)
	public Category getParent() {
		return parent;
	}

	public void setParent(Category parent) {
		this.parent = parent;
	}

	public Set<Category> getChildCategories() {
		return childCategories;
	}

	public void setChildCategories(Set<Category> childCategories) {
		this.childCategories = childCategories;
	}

	// Các Getter và Setter cũ (Giữ nguyên)
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getSeo() {
		return seo;
	}

	public void setSeo(String seo) {
		this.seo = seo;
	}

	public Set<Product> getProducts() {
		return products;
	}

	public void setProducts(Set<Product> products) {
		this.products = products;
	}

	public User getUserCreateCategory() {
		return userCreateCategory;
	}

	public void setUserCreateCategory(User userCreateCategory) {
		this.userCreateCategory = userCreateCategory;
	}

	public User getUserUpdateCategory() {
		return userUpdateCategory;
	}

	public void setUserUpdateCategory(User userUpdateCategory) {
		this.userUpdateCategory = userUpdateCategory;
	}

}