package carashop.controller.backend;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.transaction.Transactional; // Import thư viện quản lý Giao dịch (Transaction)

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import carashop.controller.BaseController;
import carashop.dto.EnumStatus;
import carashop.dto.Jw27Constants;
import carashop.dto.SearchModel;
import carashop.model.News;
import carashop.model.User;
import carashop.service.NewsService;
import carashop.service.UserService;

@Controller
@RequestMapping("/admin/news/")
public class NewsController extends BaseController implements Jw27Constants {

	@Autowired
	private NewsService newsService;

	@Autowired
	private UserService userService;

	// -------------------------LIST NEWS ------------------------------
	@RequestMapping(value = "list", method = RequestMethod.GET)
	public String list(final Model model, HttpServletRequest request) {
		SearchModel newsSearch = new SearchModel();
		
		newsSearch.setStatus("ALL"); 
		String status = request.getParameter("status"); 
		if (!StringUtils.isEmpty(status)) { 
			newsSearch.setStatus(status);
		}
		
		newsSearch.setKeyword(null);
		String keyword = request.getParameter("keyword");
		if (!StringUtils.isEmpty(keyword)) {
			newsSearch.setKeyword(keyword);
		}
		
		String beginDate = null;
		String endDate = null;
		if (!StringUtils.isEmpty(request.getParameter("beginDate"))
				&& !StringUtils.isEmpty(request.getParameter("endDate"))) {
			beginDate = request.getParameter("beginDate");
			endDate = request.getParameter("endDate");
		}
		newsSearch.setBeginDate(beginDate);
		newsSearch.setEndDate(endDate);
		
		if (!StringUtils.isEmpty(request.getParameter("currentPage"))) { 
			newsSearch.setCurrentPage(Integer.parseInt(request.getParameter("currentPage")));
		} else {
			newsSearch.setCurrentPage(1); 
		}
		
		List<News> allNews = newsService.searchNews(newsSearch);
		List<News> news = new ArrayList<News>(); 
		
		int totalPages = allNews.size() / SIZE_OF_PAGE;
		if (allNews.size() % SIZE_OF_PAGE > 0) {
			totalPages++;
		}
		
		if (totalPages < newsSearch.getCurrentPage()) {
			newsSearch.setCurrentPage(1);
		}
		
		int firstIndex = (newsSearch.getCurrentPage() - 1) * SIZE_OF_PAGE; 
		int index = firstIndex, count = 0;
		while (index < allNews.size() && count < SIZE_OF_PAGE) {
			news.add(allNews.get(index));
			index++;
			count++;
		}
		
		newsSearch.setSizeOfPage(SIZE_OF_PAGE); 
		newsSearch.setTotalItems(allNews.size()); 

		model.addAttribute("news", news);
		model.addAttribute("newsSearch", newsSearch);
		return "backend/news-list";
	}

	// ADD NEWS
	@RequestMapping(value = "add", method = RequestMethod.GET)
	public String add(final Model model) {
		List<User> users = userService.findAll();
		model.addAttribute("users", users);

		News news = new News();
		news.setCreateDate(new Date());

		model.addAttribute("news", news);
		return "backend/news-add";
	}

	// ADD-SAVE NEWS
	@RequestMapping(value = "add-save", method = RequestMethod.POST)
	public String newsAddSave(final Model model, @ModelAttribute("news") News news,
			@RequestParam("avatarFile") MultipartFile avatarFile,
			@RequestParam(value = "imageFiles", required = false) MultipartFile[] imageFiles) throws IOException {
		newsService.saveAddNews(news, avatarFile);
		return "redirect:/admin/news/add";
	}

	// DETAIL NEWS
	@RequestMapping(value = "detail/{newsId}", method = RequestMethod.GET)
	public String detail(final Model model, @PathVariable("newsId") int newsId) {
		List<User> users = userService.findAll();
		model.addAttribute("users", users);

		News news = newsService.getById(newsId);
		model.addAttribute("news", news);
		return "backend/news-detail";
	}

	// EDIT NEWS
	@RequestMapping(value = "edit/{newsId}", method = RequestMethod.GET)
	public String edit(final Model model, @PathVariable("newsId") int newsId) {
		List<User> users = userService.findAll();
		model.addAttribute("users", users);

		News news = newsService.getById(newsId);
		news.setUpdateDate(new Date());
		model.addAttribute("news", news);
		return "backend/news-edit";
	}

	// SAVE EDIT NEWS
	@RequestMapping(value = "edit-save", method = RequestMethod.POST)
	public String editSave(final Model model, @ModelAttribute("news") News news,
			@RequestParam("avatarFile") MultipartFile avatarFile) throws IOException {

		newsService.saveEditNews(news, avatarFile);
		return "redirect:/admin/news/list";
	}

	// ĐỔI TRẠNG THÁI ẨN / HIỆN (Thêm Transaction để cập nhật dữ liệu an toàn)
	@Transactional
	@RequestMapping(value = "toggle-status/{newsId}", method = RequestMethod.GET)
	public String toggleStatus(@PathVariable("newsId") int newsId) {
		News news = newsService.getById(newsId);
		if (news != null) {
			if (EnumStatus.ACTIVE.equals(news.getStatus())) {
				news.setStatus(EnumStatus.INACTIVE);
			} else {
				news.setStatus(EnumStatus.ACTIVE);
			}
			newsService.saveOrUpdate(news); 
		}
		return "redirect:/admin/news/list";
	}

	// XÓA VẬT LÝ HOÀN TOÀN (Thêm Transaction để giải quyết lỗi EntityManager)
	@Transactional
	@RequestMapping(value = "delete/{newsId}", method = RequestMethod.GET)
	public String delete(final Model model, @PathVariable("newsId") int newsId) {
		News news = newsService.getById(newsId);
		
		if (news != null) {
			// 1. Xóa file ảnh đại diện vật lý trên ổ cứng
			if (news.getAvatar() != null && !StringUtils.isEmpty(news.getAvatar())) {
				String path = FOLDER_UPLOAD + news.getAvatar();
				File file = new File(path);
				if (file.exists() && file.isFile()) {
					file.delete(); 
				}
			}
			
			// 2. Xóa vĩnh viễn dòng dữ liệu trong DB dưới một giao dịch an toàn
			newsService.delete(news); 
		}
		
		return "redirect:/admin/news/list";
	}
}