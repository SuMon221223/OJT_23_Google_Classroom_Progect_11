package com.Spring.Controller;

import com.Spring.DTO.Class_Room_DTO;
import com.Spring.DTO.Post_DTO;
import com.Spring.DTO.User_DTO;
import com.Spring.DTO.UserInviteNotice_DTO;
import com.Spring.Entity.Class_Student_Entity;
import com.Spring.Entity.Comment_Entity;
import com.Spring.Entity.Comment_Reaction_Entity;
import com.Spring.Entity.Classroom_Entity;
import com.Spring.Entity.Post_Entity;
import com.Spring.Entity.User_Entity;
import com.Spring.Entity.User_Settings_Entity;
import com.Spring.Repository.Class_Room_Repository;
import com.Spring.Repository.Notification_Repository;
import com.Spring.Repository.User_Settings_Repository;
import com.Spring.Service.Assignment_Submission_Service;
import com.Spring.Service.Class_Room_Service;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/classroom")
public class Class_Room_Controller {

	private static final int MAX_COMMENT_LENGTH = 5000;

	private final Class_Room_Service service;
	private final Assignment_Submission_Service assignmentService;
	private final Class_Room_Repository repository;
	private final Notification_Repository notificationRepository;
	private final User_Settings_Repository settingsRepository;

	public Class_Room_Controller(Class_Room_Service service, Assignment_Submission_Service assignmentService,
			Class_Room_Repository repository, Notification_Repository notificationRepository,
			User_Settings_Repository settingsRepository) {
		this.service = service;
		this.assignmentService = assignmentService;
		this.repository = repository;
		this.notificationRepository = notificationRepository;
		this.settingsRepository = settingsRepository;
	}

	private void storeConstantUserInSession(HttpSession session, User_Entity user) {
		if (session == null || user == null) {
			return;
		}
		session.setAttribute("currentUser", user);
		session.setAttribute("loggedInUser", user);
		if (user.getId() != null) {
			session.setAttribute("currentUserId", user.getId());
		}
	}

	private User_Entity getCurrentUser(HttpSession session) {
		if (session == null) {
			List<User_Entity> users = service.getAllUsers();
			return (users != null && !users.isEmpty()) ? users.get(0) : null;
		}

		Object sessionUser = session.getAttribute("currentUser");
		if (sessionUser == null) {
			sessionUser = session.getAttribute("loggedInUser");
		}

		Integer targetId = null;
		if (sessionUser instanceof User_Entity) {
			targetId = ((User_Entity) sessionUser).getId();
		} else if (sessionUser instanceof User_DTO) {
			targetId = ((User_DTO) sessionUser).getId();
		} else if (session.getAttribute("currentUserId") instanceof Integer) {
			targetId = (Integer) session.getAttribute("currentUserId");
		}

		if (targetId != null) {
			User_Entity dbUser = service.findUserById(targetId);
			if (dbUser != null) {
				storeConstantUserInSession(session, dbUser);
				return dbUser;
			}
		}

		if (sessionUser instanceof User_Entity) {
			User_Entity entityUser = (User_Entity) sessionUser;
			storeConstantUserInSession(session, entityUser);
			return entityUser;
		}

		List<User_Entity> users = service.getAllUsers();
		if (users != null && !users.isEmpty()) {
			User_Entity firstUser = users.get(0);
			storeConstantUserInSession(session, firstUser);
			return firstUser;
		}
		return null;
	}

	private String sanitizeCommentText(String rawText) {
		if (rawText == null) {
			return null;
		}
		String normalized = rawText.replace("\r\n", "\n").replace("\r", "\n");
		if (normalized.trim().isEmpty()) {
			return null;
		}
		return normalized.length() > MAX_COMMENT_LENGTH ? normalized.substring(0, MAX_COMMENT_LENGTH) : normalized;
	}

	private void populateClassLists(Model model, User_Entity currentUser) {
		Integer userId = (currentUser != null) ? currentUser.getId() : null;
		List<Class_Room_DTO> teaching = service.getTeachingClasses(userId);
		List<Class_Room_DTO> enrolled = service.getEnrolledClasses(userId);
		if (teaching == null)
			teaching = Collections.emptyList();
		if (enrolled == null)
			enrolled = Collections.emptyList();

		List<Class_Room_DTO> allUserClasses = new ArrayList<>(teaching);
		for (Class_Room_DTO e : enrolled) {
			boolean exists = teaching.stream().anyMatch(t -> t.getId() != null && t.getId().equals(e.getId()));
			if (!exists) {
				allUserClasses.add(e);
			}
		}

		model.addAttribute("teachingClasses", teaching);
		model.addAttribute("enrolledClasses", enrolled);
		model.addAttribute("classes", allUserClasses);
	}

	private void populateNotifications(Model model, User_Entity currentUser) {
		if (currentUser != null && currentUser.getId() != null) {
			model.addAttribute("notifications", notificationRepository.findByUserId(currentUser.getId()));
			model.addAttribute("unreadNotificationCount",
					notificationRepository.countUnreadByUserId(currentUser.getId()));
		} else {
			model.addAttribute("notifications", Collections.emptyList());
			model.addAttribute("unreadNotificationCount", 0L);
		}
	}

	private void notifyIfAllowed(Integer targetUserId, Integer classId, String type, String message, String linkUrl) {
		if (targetUserId != null && settingsRepository.canReceiveNotification(targetUserId, classId, type)) {
			notificationRepository.saveNotification(targetUserId, classId, message, linkUrl);
		}
	}

	@PostMapping("/notifications/{id}/read")
	public String markNotificationRead(@PathVariable("id") Integer id,
			@RequestParam(value = "redirectUrl", required = false) String redirectUrl, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null) {
			notificationRepository.markAsRead(id, currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		if (redirectUrl != null && redirectUrl.startsWith("/")) {
			return "redirect:" + redirectUrl;
		}
		return "redirect:/classroom";
	}

	@PostMapping("/notifications/read-all")
	public String markAllNotificationsRead(@RequestParam(value = "redirectUrl", required = false) String redirectUrl,
			HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null) {
			notificationRepository.markAllAsRead(currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		if (redirectUrl != null && redirectUrl.startsWith("/")) {
			return "redirect:" + redirectUrl;
		}
		return "redirect:/classroom";
	}

	@PostMapping("/notifications/delete-all")
	public String deleteAllNotifications(@RequestParam(value = "redirectUrl", required = false) String redirectUrl,
			HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null) {
			notificationRepository.deleteAllByUserId(currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		if (redirectUrl != null && redirectUrl.startsWith("/")) {
			return "redirect:" + redirectUrl;
		}
		return "redirect:/classroom";
	}

	private String normalizeTab(String tab) {
		if (tab == null || tab.isBlank()) {
			return "stream";
		}
		String lower = tab.toLowerCase();
		return Set.of("stream", "classwork", "people", "grades").contains(lower) ? lower : "stream";
	}

	private String modalQuery(String targetType, Integer targetId) {
		if (targetType == null || targetId == null) {
			return "";
		}
		return "&openModalType=" + targetType + "&openModalTargetId=" + targetId;
	}

	@PostMapping("/switch-user")
	public String switchUser(@RequestParam("userId") Integer userId) {
		if (userId != null) {
			User_Entity user = service.findUserById(userId);
			if (user != null && user.getEmail() != null && !user.getEmail().isBlank()) {
				return "redirect:/login?email=" + URLEncoder.encode(user.getEmail().trim(), StandardCharsets.UTF_8);
			}
		}
		return "redirect:/login";
	}

	@GetMapping
	public String home(@RequestParam(value = "mode", required = false) String mode, Model model, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		populateClassLists(model, currentUser);
		populateNotifications(model, currentUser);

		@SuppressWarnings("unchecked")
		List<Class_Room_DTO> enrolled = (List<Class_Room_DTO>) model.getAttribute("enrolledClasses");

		String activeMode = mode;
		if (activeMode == null || activeMode.isBlank()) {
			String savedMode = null;
			if (currentUser != null && currentUser.getId() != null) {
				User_Settings_Entity st = settingsRepository.getOrCreate(currentUser.getId());
				if (st != null) {
					savedMode = st.getDefaultHomeMode();
				}
			}
			activeMode = ("teaching".equalsIgnoreCase(savedMode) || "enrolled".equalsIgnoreCase(savedMode))
					? savedMode.toLowerCase()
					: ((enrolled != null && !enrolled.isEmpty()) ? "enrolled" : "teaching");
		}
		if (!"teaching".equalsIgnoreCase(activeMode) && !"enrolled".equalsIgnoreCase(activeMode)) {
			activeMode = "enrolled";
		}

		List<UserInviteNotice_DTO> pendingInvites = (currentUser != null)
				? service.getPendingInvitesForUser(currentUser.getId(), currentUser.getEmail())
				: Collections.emptyList();

		model.addAttribute("currentUser", currentUser);
		model.addAttribute("users", service.getAllUsers());
		model.addAttribute("pendingInvites", pendingInvites);
		model.addAttribute("activeNav", "home");
		model.addAttribute("activeMode", activeMode.toLowerCase());
		return "classroom-home";
	}

	@GetMapping("/calendar")
	public String calendarPage(@RequestParam(value = "classId", required = false) Integer classId, HttpSession session,
			Model model) {
		User_Entity currentUser = getCurrentUser(session);
		populateClassLists(model, currentUser);
		populateNotifications(model, currentUser);

		@SuppressWarnings("unchecked")
		List<Class_Room_DTO> allClasses = (List<Class_Room_DTO>) model.getAttribute("classes");
		if (allClasses == null) {
			allClasses = Collections.emptyList();
		}

		Map<Integer, String> classNameMap = new LinkedHashMap<>();
		List<com.Spring.DTO.Assignment_DTO> scheduledAssignments = new ArrayList<>();
		List<com.Spring.DTO.Assignment_DTO> noDueAssignments = new ArrayList<>();

		for (Class_Room_DTO c : allClasses) {
			if (c == null || c.getId() == null)
				continue;
			classNameMap.put(c.getId(), c.getClassName());
			if (classId != null && !classId.equals(c.getId()))
				continue;

			boolean isTeacherInCls = currentUser != null && service.isTeacherInClass(c.getId(), currentUser.getId());
			List<com.Spring.DTO.Assignment_DTO> classAssignments = isTeacherInCls
					? assignmentService.getAssignments(c.getId())
					: assignmentService.getAssignmentsForStudent(c.getId(),
							currentUser != null ? currentUser.getId() : null);

			if (classAssignments != null) {
				for (com.Spring.DTO.Assignment_DTO a : classAssignments) {
					if (a == null)
						continue;
					if (a.getDueDate() != null) {
						scheduledAssignments.add(a);
					} else {
						noDueAssignments.add(a);
					}
				}
			}
		}

		scheduledAssignments.sort(Comparator.comparing(com.Spring.DTO.Assignment_DTO::getDueDate));

		model.addAttribute("currentUser", currentUser);
		model.addAttribute("users", service.getAllUsers());
		model.addAttribute("activeNav", "calendar");
		model.addAttribute("selectedClassId", classId);
		model.addAttribute("classNameMap", classNameMap);
		model.addAttribute("scheduledAssignments", scheduledAssignments);
		model.addAttribute("noDueAssignments", noDueAssignments);
		return "calendar";
	}

	@GetMapping("/archived")
	public String archivedPage(HttpSession session, Model model) {
		User_Entity currentUser = getCurrentUser(session);
		populateClassLists(model, currentUser);
		populateNotifications(model, currentUser);

		List<Class_Room_DTO> archivedList = (currentUser != null && currentUser.getId() != null)
				? service.getArchivedClasses(currentUser.getId())
				: Collections.emptyList();

		model.addAttribute("currentUser", currentUser);
		model.addAttribute("users", service.getAllUsers());
		model.addAttribute("archivedClasses", archivedList);
		model.addAttribute("activeNav", "archived");
		return "archived";
	}

	@GetMapping("/settings")
	public String settingsPage(HttpSession session, Model model) {
		User_Entity currentUser = getCurrentUser(session);
		populateClassLists(model, currentUser);
		populateNotifications(model, currentUser);

		User_Settings_Entity userSettings = (currentUser != null && currentUser.getId() != null)
				? settingsRepository.getOrCreate(currentUser.getId())
				: new User_Settings_Entity();

		Set<Integer> mutedClassSet = new HashSet<>();
		if (userSettings.getMutedClassIds() != null && !userSettings.getMutedClassIds().isBlank()) {
			for (String s : userSettings.getMutedClassIds().split(",")) {
				try {
					mutedClassSet.add(Integer.parseInt(s.trim()));
				} catch (NumberFormatException ignored) {
				}
			}
		}

		model.addAttribute("currentUser", currentUser);
		model.addAttribute("users", service.getAllUsers());
		model.addAttribute("activeNav", "settings");
		model.addAttribute("settings", userSettings);
		model.addAttribute("mutedClassSet", mutedClassSet);
		return "settings";
	}

	@PostMapping("/settings/preferences")
	public String savePreferences(
			@RequestParam(value = "defaultHomeMode", defaultValue = "enrolled") String defaultHomeMode,
			@RequestParam(value = "notifyAnnouncements", defaultValue = "false") boolean notifyAnnouncements,
			@RequestParam(value = "notifyAssignments", defaultValue = "false") boolean notifyAssignments,
			@RequestParam(value = "notifyGrades", defaultValue = "false") boolean notifyGrades,
			@RequestParam(value = "notifyComments", defaultValue = "false") boolean notifyComments,
			@RequestParam(value = "mutedClassIds", required = false) List<Integer> mutedClassIds,
			HttpSession session,
			RedirectAttributes redirectAttributes) {

		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null) {
			User_Settings_Entity st = settingsRepository.getOrCreate(currentUser.getId());
			st.setDefaultHomeMode("teaching".equalsIgnoreCase(defaultHomeMode) ? "teaching" : "enrolled");
			st.setNotifyAnnouncements(notifyAnnouncements);
			st.setNotifyAssignments(notifyAssignments);
			st.setNotifyGrades(notifyGrades);
			st.setNotifyComments(notifyComments);

			if (mutedClassIds != null && !mutedClassIds.isEmpty()) {
				String joined = mutedClassIds.stream().map(String::valueOf).collect(Collectors.joining(","));
				st.setMutedClassIds(joined);
			} else {
				st.setMutedClassIds("");
			}
			settingsRepository.save(st);
			storeConstantUserInSession(session, currentUser);
			redirectAttributes.addFlashAttribute("settingsSavedMsg", "Preferences saved to your account.");
		}
		return "redirect:/classroom/settings";
	}

	@PostMapping("/settings/profile")
	@Transactional
	public String updateProfile(@RequestParam("fullName") String fullName,
			HttpSession session,
			RedirectAttributes redirectAttributes) {
		User_Entity currentUser = getCurrentUser(session);
		String cleanName = (fullName != null) ? fullName.trim() : "";
		if (currentUser != null && !cleanName.isEmpty()) {
			currentUser.setFullName(cleanName);
			repository.saveUser(currentUser);
			storeConstantUserInSession(session, currentUser);
			redirectAttributes.addFlashAttribute("settingsSavedMsg", "Profile name updated.");
		} else {
			redirectAttributes.addFlashAttribute("settingsErrorMsg", "Full name cannot be empty.");
		}
		return "redirect:/classroom/settings";
	}

	@PostMapping("/create")
	public String createClass(@ModelAttribute Class_Room_DTO classDTO, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null) {
			service.createClass(classDTO, currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		return "redirect:/classroom?mode=teaching";
	}

	@PostMapping("/{classId}/edit")
	public String editClass(@PathVariable("classId") Integer classId, @ModelAttribute Class_Room_DTO classDTO,
			HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.updateClass(classId, classDTO);
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom?mode=teaching";
	}

	@PostMapping("/{classId}/copy")
	public String copyClass(@PathVariable("classId") Integer classId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null) {
			service.copyClass(classId, currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		return "redirect:/classroom?mode=teaching";
	}

	@PostMapping("/{classId}/archive")
	public String archiveClass(@PathVariable("classId") Integer classId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.archiveClass(classId);
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom?mode=teaching";
	}

	@PostMapping("/{classId}/restore")
	public String restoreClass(@PathVariable("classId") Integer classId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.restoreClass(classId);
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom/archived";
	}

	@PostMapping("/{classId}/unenroll")
	public String unenrollClass(@PathVariable("classId") Integer classId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null) {
			service.unenrollStudent(classId, currentUser.getId());
			storeConstantUserInSession(session, currentUser);
		}
		return "redirect:/classroom?mode=enrolled";
	}

	@PostMapping("/join")
	public String joinClass(@RequestParam("classCode") String classCode, HttpSession session, Model model) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null) {
			String error = service.joinClassByCode(classCode, currentUser.getId());
			storeConstantUserInSession(session, currentUser);
			if (error != null) {
				populateClassLists(model, currentUser);
				populateNotifications(model, currentUser);
				List<UserInviteNotice_DTO> pendingInvites = service.getPendingInvitesForUser(currentUser.getId(),
						currentUser.getEmail());
				model.addAttribute("errorMsg", error);
				model.addAttribute("currentUser", currentUser);
				model.addAttribute("users", service.getAllUsers());
				model.addAttribute("pendingInvites", pendingInvites);
				model.addAttribute("activeNav", "home");
				model.addAttribute("activeMode", "enrolled");
				return "classroom-home";
			}
		}
		return "redirect:/classroom?mode=enrolled";
	}

	@Transactional
	@PostMapping("/{classId}/invite")
	public String inviteToClass(@PathVariable("classId") Integer classId,
			@RequestParam("targetUserId") Integer targetUserId,
			@RequestParam(value = "role", defaultValue = "student") String role, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.inviteUserToClass(classId, targetUserId, role);
		if (targetUserId != null && (currentUser == null || !Objects.equals(targetUserId, currentUser.getId()))) {
			Classroom_Entity cls = repository.findClassById(classId);
			String clsName = (cls != null && cls.getClassName() != null) ? cls.getClassName() : "Classroom";
			String inviter = (currentUser != null && currentUser.getFullName() != null) ? currentUser.getFullName()
					: "Teacher";
			notifyIfAllowed(targetUserId, classId, "INVITE",
					inviter + " invited you to " + clsName + ("teacher".equalsIgnoreCase(role) ? " as co-teacher" : ""),
					"/classroom");
		}
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom/" + classId + "?tab=people";
	}

	@PostMapping("/{classId}/people/remove")
	public String removeStudentFromClass(@PathVariable("classId") Integer classId,
			@RequestParam("studentId") Integer studentId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null && service.isTeacherInClass(classId, currentUser.getId())
				&& studentId != null) {
			service.unenrollStudent(classId, studentId);
		}
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom/" + classId + "?tab=people";
	}

	@PostMapping("/{classId}/people/remove-teacher")
	public String removeCoTeacherFromClass(@PathVariable("classId") Integer classId,
			@RequestParam("teacherId") Integer teacherId, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null && currentUser.getId() != null && service.isTeacherInClass(classId, currentUser.getId())
				&& teacherId != null) {
			service.removeCoTeacher(classId, teacherId);
		}
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom/" + classId + "?tab=people";
	}

	@PostMapping("/{classId}/invite/accept")
	public String acceptInvite(@PathVariable("classId") Integer classId,
			@RequestParam(value = "targetUserId", required = false) Integer targetUserId,
			@RequestParam(value = "role", defaultValue = "teacher") String role,
			@RequestParam(value = "redirectTo", required = false) String redirectTo, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		Integer effectiveTargetId = (currentUser != null && currentUser.getId() != null) ? currentUser.getId()
				: targetUserId;
		service.acceptInvite(classId, effectiveTargetId, role);
		storeConstantUserInSession(session, currentUser);
		if ("home".equalsIgnoreCase(redirectTo)) {
			return "teacher".equalsIgnoreCase(role) ? "redirect:/classroom?mode=teaching"
					: "redirect:/classroom?mode=enrolled";
		}
		return "redirect:/classroom/" + classId + "?tab=people";
	}

	@PostMapping("/{classId}/invite/cancel")
	public String cancelInvite(@PathVariable("classId") Integer classId,
			@RequestParam("targetUserId") Integer targetUserId,
			@RequestParam(value = "role", defaultValue = "teacher") String role,
			@RequestParam(value = "redirectTo", required = false) String redirectTo, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.removePendingInviteByUser(classId, targetUserId, role);
		storeConstantUserInSession(session, currentUser);
		return "home".equalsIgnoreCase(redirectTo) ? "redirect:/classroom"
				: "redirect:/classroom/" + classId + "?tab=people";
	}

	@GetMapping("/{classId}")
	@Transactional(readOnly = true)
	public String classDetail(@PathVariable("classId") Integer classId,
			@RequestParam(value = "tab", defaultValue = "stream") String tab,
			@RequestParam(value = "openModalType", required = false) String openModalType,
			@RequestParam(value = "openModalTargetId", required = false) Integer openModalTargetId, HttpSession session,
			HttpServletResponse response, Model model) {
		Class_Room_DTO classroom = service.getClassDetail(classId);
		if (classroom == null) {
			response.setStatus(HttpServletResponse.SC_NOT_FOUND);
			return "error-404";
		}

		User_Entity currentUser = getCurrentUser(session);
		populateClassLists(model, currentUser);
		populateNotifications(model, currentUser);

		String safeModalType = ("POST".equalsIgnoreCase(openModalType) || "ASSIGNMENT".equalsIgnoreCase(openModalType))
				? openModalType.toUpperCase()
				: "";

		boolean isTeacher = currentUser != null && service.isTeacherInClass(classId, currentUser.getId());
		boolean isStudent = currentUser != null && service.isStudentInClass(classId, currentUser.getId());
		boolean isMainTeacher = currentUser != null && classroom.getTeacherId() != null
				&& classroom.getTeacherId().equals(currentUser.getId());

		model.addAttribute("currentUser", currentUser);
		model.addAttribute("users", service.getAllUsers());
		model.addAttribute("selectedClassId", classId);
		model.addAttribute("isTeacher", isTeacher);
		model.addAttribute("isMainTeacher", isMainTeacher);
		model.addAttribute("isStudent", isStudent);
		model.addAttribute("activeTab", normalizeTab(tab));
		model.addAttribute("classroom", classroom);
		model.addAttribute("posts", service.getPosts(classId));
		model.addAttribute("assignments",
				isTeacher ? assignmentService.getAssignments(classId)
						: assignmentService.getAssignmentsForStudent(classId,
								currentUser != null ? currentUser.getId() : null));
		model.addAttribute("submissions", assignmentService.getSubmissionsByClass(classId));

		List<Comment_Entity> classComments = repository.findCommentsByClassId(classId);
		List<Integer> commentIds = new ArrayList<>();
		for (Comment_Entity c : classComments) {
			if (c != null && c.getId() != null) {
				commentIds.add(c.getId());
			}
		}

		Map<Integer, Integer> loveCounts = new LinkedHashMap<>();
		Map<Integer, Integer> hahaCounts = new LinkedHashMap<>();
		Map<Integer, String> myReactions = new LinkedHashMap<>();

		List<Comment_Reaction_Entity> reactions = repository.findReactionsByCommentIds(commentIds);
		for (Comment_Reaction_Entity r : reactions) {
			if (r == null || r.getCommentId() == null)
				continue;
			if ("LOVE".equalsIgnoreCase(r.getReactionType())) {
				loveCounts.put(r.getCommentId(), loveCounts.getOrDefault(r.getCommentId(), 0) + 1);
			} else if ("HAHA".equalsIgnoreCase(r.getReactionType())) {
				hahaCounts.put(r.getCommentId(), hahaCounts.getOrDefault(r.getCommentId(), 0) + 1);
			}
			if (currentUser != null && Objects.equals(r.getUserId(), currentUser.getId())) {
				myReactions.put(r.getCommentId(), r.getReactionType().toUpperCase());
			}
		}

		model.addAttribute("comments", classComments);
		model.addAttribute("loveCounts", loveCounts);
		model.addAttribute("hahaCounts", hahaCounts);
		model.addAttribute("myReactions", myReactions);
		model.addAttribute("openModalType", safeModalType);
		model.addAttribute("openModalTargetId", openModalTargetId);
		model.addAttribute("students", service.getClassStudents(classId));
		model.addAttribute("coTeachers", service.getCoTeachers(classId));
		model.addAttribute("invitedTeachers", service.getInvitedTeachers(classId));
		model.addAttribute("invitedStudents", service.getInvitedStudents(classId));
		return "classroom-detail";
	}

	@Transactional
	@PostMapping("/{classId}/posts")
	public String createPost(@PathVariable("classId") Integer classId, @RequestParam("message") String message,
			HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		if (currentUser != null) {
			Post_DTO dto = new Post_DTO();
			dto.setClassId(classId);
			dto.setUserId(currentUser.getId());
			dto.setMessage(message);
			service.addPost(dto);

			Integer newPostId = repository.findPostsByClassId(classId).stream()
					.map(Post_Entity::getId)
					.filter(Objects::nonNull)
					.max(Integer::compareTo)
					.orElse(null);
			String postLink = "/classroom/" + classId + "?tab=stream"
					+ (newPostId != null ? "#post-" + newPostId : "");

			Classroom_Entity cls = repository.findClassById(classId);
			String clsName = (cls != null && cls.getClassName() != null) ? cls.getClassName() : "Classroom";
			String authorName = (currentUser.getFullName() != null) ? currentUser.getFullName() : "Someone";

			Set<Integer> notifiedUsers = new HashSet<>();
			for (Class_Student_Entity cs : service.getClassStudents(classId)) {
				if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null
						&& !Objects.equals(cs.getStudent().getId(), currentUser.getId())
						&& notifiedUsers.add(cs.getStudent().getId())) {
					notifyIfAllowed(cs.getStudent().getId(), classId, "ANNOUNCEMENT",
							authorName + " posted an announcement in " + clsName, postLink);
				}
			}
			if (cls != null && cls.getTeacher() != null && cls.getTeacher().getId() != null
					&& !Objects.equals(cls.getTeacher().getId(), currentUser.getId())
					&& notifiedUsers.add(cls.getTeacher().getId())) {
				notifyIfAllowed(cls.getTeacher().getId(), classId, "ANNOUNCEMENT",
						authorName + " posted an announcement in " + clsName, postLink);
			}
			for (Class_Student_Entity ct : service.getCoTeachers(classId)) {
				if (ct != null && ct.getStudent() != null && ct.getStudent().getId() != null
						&& !Objects.equals(ct.getStudent().getId(), currentUser.getId())
						&& notifiedUsers.add(ct.getStudent().getId())) {
					notifyIfAllowed(ct.getStudent().getId(), classId, "ANNOUNCEMENT",
							authorName + " posted an announcement in " + clsName, postLink);
				}
			}
			storeConstantUserInSession(session, currentUser);
		}
		return "redirect:/classroom/" + classId + "?tab=stream";
	}

	@PostMapping("/{classId}/posts/{postId}/delete")
	public String deletePost(@PathVariable("classId") Integer classId, @PathVariable("postId") Integer postId,
			HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		service.deletePost(postId);
		storeConstantUserInSession(session, currentUser);
		return "redirect:/classroom/" + classId + "?tab=stream";
	}

	private String saveCommentAndRedirect(Integer classId, String targetType, Integer targetId, String commentText,
			Integer parentCommentId, String tab, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		String cleanText = sanitizeCommentText(commentText);
		if (currentUser != null && currentUser.getId() != null && cleanText != null) {
			Classroom_Entity classroom = repository.findClassById(classId);
			User_Entity author = repository.findUserById(currentUser.getId());
			if (classroom != null && author != null && repository.existsTargetInClass(classId, targetType, targetId)) {
				Comment_Entity comment = new Comment_Entity();
				comment.setTargetType(targetType);
				comment.setTargetId(targetId);
				comment.setCommentText(cleanText);
				comment.setCreatedAt(LocalDateTime.now());
				comment.setClassroom(classroom);
				comment.setAuthor(author);

				if (parentCommentId != null) {
					Comment_Entity parent = repository.findCommentById(parentCommentId);
					if (parent != null && parent.getClassroom() != null
							&& Objects.equals(parent.getClassroom().getId(), classId)) {
						comment.setParentCommentId(
								parent.getParentCommentId() != null ? parent.getParentCommentId() : parent.getId());
					}
				}

				repository.saveComment(comment);

				String actorName = (author.getFullName() != null) ? author.getFullName() : "Someone";
				String anchor = "ASSIGNMENT".equalsIgnoreCase(targetType)
						? "#assignment-" + targetId
						: "#post-" + targetId;
				String targetLink = "/classroom/" + classId
						+ ("ASSIGNMENT".equalsIgnoreCase(targetType) ? "?tab=classwork" : "?tab=stream")
						+ modalQuery(targetType, targetId)
						+ anchor;

				if (comment.getParentCommentId() != null) {
					Comment_Entity parent = repository.findCommentById(comment.getParentCommentId());
					if (parent != null && parent.getAuthor() != null && parent.getAuthor().getId() != null
							&& !Objects.equals(parent.getAuthor().getId(), author.getId())) {
						notifyIfAllowed(parent.getAuthor().getId(), classId, "COMMENT",
								actorName + " replied to your comment", targetLink);
					}
				} else if ("POST".equalsIgnoreCase(targetType)) {
					Post_Entity post = repository.findPostsByClassId(classId).stream()
							.filter(p -> p.getId() != null && p.getId().equals(targetId))
							.findFirst().orElse(null);
					if (post != null && post.getAuthor() != null && post.getAuthor().getId() != null
							&& !Objects.equals(post.getAuthor().getId(), author.getId())) {
						notifyIfAllowed(post.getAuthor().getId(), classId, "COMMENT",
								actorName + " commented on your post", targetLink);
					}
				} else if ("ASSIGNMENT".equalsIgnoreCase(targetType)) {
					if (classroom.getTeacher() != null && classroom.getTeacher().getId() != null
							&& !Objects.equals(classroom.getTeacher().getId(), author.getId())) {
						notifyIfAllowed(classroom.getTeacher().getId(), classId, "COMMENT",
								actorName + " commented on an assignment in " + classroom.getClassName(), targetLink);
					}
					if (service.isTeacherInClass(classId, author.getId())) {
						for (Class_Student_Entity cs : service.getClassStudents(classId)) {
							if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null
									&& !Objects.equals(cs.getStudent().getId(), author.getId())) {
								notifyIfAllowed(cs.getStudent().getId(), classId, "COMMENT",
										actorName + " commented on an assignment in " + classroom.getClassName(),
										targetLink);
							}
						}
					}
				}
			}
			storeConstantUserInSession(session, currentUser);
		}
		return "redirect:/classroom/" + classId + "?tab=" + tab + modalQuery(targetType, targetId);
	}

	@Transactional
	@PostMapping("/{classId}/posts/{postId}/comments")
	public String addPostComment(@PathVariable("classId") Integer classId, @PathVariable("postId") Integer postId,
			@RequestParam("commentText") String commentText,
			@RequestParam(value = "parentCommentId", required = false) Integer parentCommentId, HttpSession session) {
		return saveCommentAndRedirect(classId, "POST", postId, commentText, parentCommentId, "stream", session);
	}

	@Transactional
	@PostMapping("/{classId}/assignments/{assignmentId}/comments")
	public String addAssignmentComment(@PathVariable("classId") Integer classId,
			@PathVariable("assignmentId") Integer assignmentId, @RequestParam("commentText") String commentText,
			@RequestParam(value = "parentCommentId", required = false) Integer parentCommentId, HttpSession session) {
		return saveCommentAndRedirect(classId, "ASSIGNMENT", assignmentId, commentText, parentCommentId, "classwork",
				session);
	}

	@PostMapping("/{classId}/comments/{commentId}/react")
	@Transactional
	public String reactToComment(@PathVariable("classId") Integer classId, @PathVariable("commentId") Integer commentId,
			@RequestParam("reactionType") String reactionType,
			@RequestParam(value = "tab", required = false, defaultValue = "stream") String tab, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		String safeTab = normalizeTab(tab);
		String suffix = "";

		if (currentUser != null && currentUser.getId() != null) {
			Comment_Entity comment = repository.findCommentById(commentId);
			if (comment != null && comment.getClassroom() != null
					&& Objects.equals(comment.getClassroom().getId(), classId)) {
				suffix = modalQuery(comment.getTargetType(), comment.getTargetId());
				repository.toggleCommentReaction(commentId, currentUser.getId(), reactionType);
			}
			storeConstantUserInSession(session, currentUser);
		}

		return "redirect:/classroom/" + classId + "?tab=" + safeTab + suffix;
	}

	@PostMapping("/{classId}/comments/{commentId}/edit")
	@Transactional
	public String editComment(@PathVariable("classId") Integer classId, @PathVariable("commentId") Integer commentId,
			@RequestParam("commentText") String commentText,
			@RequestParam(value = "tab", required = false, defaultValue = "stream") String tab, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		String safeTab = normalizeTab(tab);
		String suffix = "";
		String cleanText = sanitizeCommentText(commentText);

		if (currentUser != null && currentUser.getId() != null) {
			Comment_Entity comment = repository.findCommentById(commentId);
			if (comment != null && comment.getAuthor() != null
					&& Objects.equals(comment.getAuthor().getId(), currentUser.getId())
					&& comment.getClassroom() != null && Objects.equals(comment.getClassroom().getId(), classId)) {
				suffix = modalQuery(comment.getTargetType(), comment.getTargetId());
				if (cleanText != null) {
					comment.setCommentText(cleanText);
					repository.saveComment(comment);
				}
			}
			storeConstantUserInSession(session, currentUser);
		}

		return "redirect:/classroom/" + classId + "?tab=" + safeTab + suffix;
	}

	@PostMapping("/{classId}/comments/{commentId}/delete")
	@Transactional
	public String deleteComment(@PathVariable("classId") Integer classId, @PathVariable("commentId") Integer commentId,
			@RequestParam(value = "tab", required = false, defaultValue = "stream") String tab, HttpSession session) {
		User_Entity currentUser = getCurrentUser(session);
		String safeTab = normalizeTab(tab);
		String suffix = "";

		if (currentUser != null && currentUser.getId() != null) {
			Comment_Entity comment = repository.findCommentById(commentId);
			if (comment != null && comment.getAuthor() != null
					&& Objects.equals(comment.getAuthor().getId(), currentUser.getId())
					&& comment.getClassroom() != null && Objects.equals(comment.getClassroom().getId(), classId)) {
				suffix = modalQuery(comment.getTargetType(), comment.getTargetId());
				repository.deleteComment(commentId);
			}
			storeConstantUserInSession(session, currentUser);
		}

		return "redirect:/classroom/" + classId + "?tab=" + safeTab + suffix;
	}
}