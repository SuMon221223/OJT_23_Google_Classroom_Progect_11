package com.Spring.Controller;

import com.Spring.DTO.Assignment_DTO;
import com.Spring.DTO.Class_Room_DTO;
import com.Spring.DTO.Submission_DTO;
import com.Spring.DTO.User_DTO;
import com.Spring.Entity.Class_Student_Entity;
import com.Spring.Entity.Submission_Attachment_Entity;
import com.Spring.Entity.Submission_Entity;
import com.Spring.Entity.User_Entity;
import com.Spring.Repository.Notification_Repository;
import com.Spring.Repository.User_Settings_Repository;
import com.Spring.Service.Assignment_Submission_Service;
import com.Spring.Service.Class_Room_Service;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/classroom")
public class Assignment_Submission_Controller {

    private final Class_Room_Service classRoomService;
    private final Assignment_Submission_Service assignmentService;
    private final Notification_Repository notificationRepository;
    private final User_Settings_Repository settingsRepository;

    public Assignment_Submission_Controller(Class_Room_Service classRoomService,
                                            Assignment_Submission_Service assignmentService,
                                            Notification_Repository notificationRepository,
                                            User_Settings_Repository settingsRepository) {
        this.classRoomService = classRoomService;
        this.assignmentService = assignmentService;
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
            List<User_Entity> users = classRoomService.getAllUsers();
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
            User_Entity dbUser = classRoomService.findUserById(targetId);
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

        List<User_Entity> users = classRoomService.getAllUsers();
        if (users != null && !users.isEmpty()) {
            User_Entity firstUser = users.get(0);
            storeConstantUserInSession(session, firstUser);
            return firstUser;
        }
        return null;
    }

    private void populateClassLists(Model model, User_Entity currentUser) {
        Integer userId = (currentUser != null) ? currentUser.getId() : null;
        List<Class_Room_DTO> teaching = classRoomService.getTeachingClasses(userId);
        List<Class_Room_DTO> enrolled = classRoomService.getEnrolledClasses(userId);

        if (teaching == null) teaching = Collections.emptyList();
        if (enrolled == null) enrolled = Collections.emptyList();

        List<Class_Room_DTO> allUserClasses = new ArrayList<>(teaching);
        for (Class_Room_DTO e : enrolled) {
            boolean exists = false;
            for (Class_Room_DTO t : teaching) {
                if (t.getId() != null && t.getId().equals(e.getId())) {
                    exists = true;
                    break;
                }
            }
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

    private Path getClassUploadDirectory(Integer classId, HttpSession session) {
        String baseUploadDir = session.getServletContext().getRealPath("/WEB-INF/uploads");
        if (baseUploadDir == null) {
            baseUploadDir = System.getProperty("java.io.tmpdir") + "/spring-classroom-uploads";
        }
        return Paths.get(baseUploadDir, "class_" + classId);
    }

    private boolean isAllowedPdfOrImage(MultipartFile file, String cleanName) {
        String contentType = Objects.toString(file.getContentType(), "").toLowerCase(Locale.ENGLISH);
        String lowerName = cleanName.toLowerCase(Locale.ENGLISH);
        return contentType.startsWith("image/")
                || "application/pdf".equals(contentType)
                || lowerName.endsWith(".pdf")
                || lowerName.endsWith(".png")
                || lowerName.endsWith(".jpg")
                || lowerName.endsWith(".jpeg")
                || lowerName.endsWith(".gif")
                || lowerName.endsWith(".webp");
    }

    private List<String[]> saveMultipleUploads(MultipartFile[] files, Integer classId, HttpSession session) {
        List<String[]> saved = new ArrayList<>();
        if (files == null || files.length == 0) {
            return saved;
        }
        try {
            Path classUploadDir = getClassUploadDirectory(classId, session);
            Files.createDirectories(classUploadDir);

            for (MultipartFile file : files) {
                if (file == null || file.isEmpty()) {
                    continue;
                }
                String rawName = Objects.toString(file.getOriginalFilename(), "attachment");
                String cleanName = Paths.get(rawName).getFileName().toString()
                        .replaceAll("[^a-zA-Z0-9._-]", "_");
                if (cleanName.isBlank()) {
                    cleanName = "attachment";
                }
                if (!isAllowedPdfOrImage(file, cleanName)) {
                    continue;
                }
                String uniqueStoredName = System.currentTimeMillis() + "_"
                        + UUID.randomUUID().toString().substring(0, 6) + "_" + cleanName;

                Path destFile = classUploadDir.resolve(uniqueStoredName);
                file.transferTo(destFile.toFile());
                saved.add(new String[]{cleanName, uniqueStoredName});
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return saved;
    }

    private void deleteUploadedFileQuietly(Integer classId, String storedFileName, HttpSession session) {
        if (storedFileName == null || storedFileName.isBlank()) {
            return;
        }
        try {
            Path classDir = getClassUploadDirectory(classId, session).normalize();
            Path filePath = classDir.resolve(storedFileName).normalize();
            if (filePath.startsWith(classDir)) {
                Files.deleteIfExists(filePath);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void streamStoredFile(Integer classId,
                                  String storedPath,
                                  String originalName,
                                  boolean inline,
                                  HttpSession session,
                                  HttpServletResponse response) throws IOException {
        Path classDir = getClassUploadDirectory(classId, session).normalize();
        Path filePath = classDir.resolve(storedPath).normalize();

        if (!filePath.startsWith(classDir) || !Files.exists(filePath)) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String downloadName = (originalName != null && !originalName.isBlank())
                ? originalName
                : filePath.getFileName().toString();

        String contentType = session.getServletContext().getMimeType(downloadName);
        if (contentType == null) {
            contentType = Files.probeContentType(filePath);
        }
        if (contentType == null) {
            contentType = "application/octet-stream";
        }

        response.setContentType(contentType);
        response.setContentLengthLong(Files.size(filePath));
        String disposition = inline ? "inline" : "attachment";
        response.setHeader("Content-Disposition", disposition + "; filename=\"" + downloadName.replace("\"", "") + "\"");

        Files.copy(filePath, response.getOutputStream());
        response.getOutputStream().flush();
    }

    @GetMapping("/to-review")
    public String toReviewPage(@RequestParam(value = "tab", defaultValue = "pending") String tab,
                               @RequestParam(value = "classId", required = false) Integer classId,
                               HttpSession session,
                               Model model) {
        User_Entity currentUser = getCurrentUser(session);
        populateClassLists(model, currentUser);
        populateNotifications(model, currentUser);

        List<Submission_DTO> allSubs = (currentUser != null && currentUser.getId() != null)
                ? assignmentService.getAllSubmissionsForTeaching(currentUser.getId(), classId)
                : Collections.emptyList();

        List<Submission_DTO> pendingList = new ArrayList<>();
        List<Submission_DTO> reviewedList = new ArrayList<>();
        for (Submission_DTO s : allSubs) {
            if ("GRADED".equalsIgnoreCase(s.getStatus())
                    || "REVIEWED".equalsIgnoreCase(s.getStatus())) {
                reviewedList.add(s);
            } else {
                pendingList.add(s);
            }
        }
        model.addAttribute("currentUser", currentUser);
        model.addAttribute("users", classRoomService.getAllUsers());
        model.addAttribute("activeNav", "to-review");
        model.addAttribute("activeReviewTab", tab);
        model.addAttribute("selectedClassId", classId);
        model.addAttribute("pendingSubmissions", pendingList);
        model.addAttribute("reviewedSubmissions", reviewedList);
        return "to-review";
    }

    @GetMapping("/todo")
    public String todoPage(@RequestParam(value = "filter", defaultValue = "assigned") String filter,
                           @RequestParam(value = "classId", required = false) Integer classId,
                           HttpSession session,
                           Model model) {
        User_Entity currentUser = getCurrentUser(session);
        populateClassLists(model, currentUser);
        populateNotifications(model, currentUser);

        List<Class_Room_DTO> enrolled = (currentUser != null && currentUser.getId() != null)
                ? classRoomService.getEnrolledClasses(currentUser.getId())
                : Collections.emptyList();

        List<Assignment_DTO> allAssignments = new ArrayList<>();
        List<Submission_DTO> allSubmissions = new ArrayList<>();

        for (Class_Room_DTO c : enrolled) {
            if (classId != null && !classId.equals(c.getId())) {
                continue;
            }
            List<Assignment_DTO> classAssignments = (currentUser != null && currentUser.getId() != null)
                    ? assignmentService.getAssignmentsForStudent(c.getId(), currentUser.getId())
                    : Collections.emptyList();
            if (classAssignments != null) {
                allAssignments.addAll(classAssignments);
            }

            List<Submission_DTO> classSubmissions = assignmentService.getSubmissionsByClass(c.getId());
            if (classSubmissions != null && currentUser != null) {
                for (Submission_DTO s : classSubmissions) {
                    boolean matchStudent = (s.getStudentId() != null && s.getStudentId().equals(currentUser.getId()))
                            || (s.getStudentName() != null && s.getStudentName().equals(currentUser.getFullName()));
                    if (matchStudent) {
                        allSubmissions.add(s);
                    }
                }
            }
        }

        model.addAttribute("currentUser", currentUser);
        model.addAttribute("users", classRoomService.getAllUsers());
        model.addAttribute("assignments", allAssignments);
        model.addAttribute("submissions", allSubmissions);
        model.addAttribute("activeNav", "todo");
        model.addAttribute("activeFilter", filter);
        model.addAttribute("selectedClassId", classId);
        return "todo";
    }

    @PostMapping("/{classId}/assignments")
    public String createAssignment(@PathVariable("classId") Integer classId,
                                   @ModelAttribute Assignment_DTO assignmentDTO,
                                   @RequestParam(value = "dueDateStr", required = false) String dueDateStr,
                                   @RequestParam(value = "assignMode", required = false, defaultValue = "ALL") String assignMode,
                                   @RequestParam(value = "assignedStudentIds", required = false) List<Integer> assignedStudentIds,
                                   HttpSession session,
                                   RedirectAttributes redirectAttributes) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {

            // --- Server-side Validation ---
            String title = (assignmentDTO.getTitle() != null) ? assignmentDTO.getTitle().trim() : "";
            if (title.isEmpty()) {
                redirectAttributes.addFlashAttribute("assignErrorMsg", "Assignment title is required.");
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }
            if (title.length() > 150) {
                redirectAttributes.addFlashAttribute("assignErrorMsg", "Title cannot exceed 150 characters.");
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }
            assignmentDTO.setTitle(title);

            Integer marks = assignmentDTO.getTotalMarks();
            if (marks == null || marks < 1 || marks > 1000) {
                redirectAttributes.addFlashAttribute("assignErrorMsg", "Points must be between 1 and 1000.");
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }

            if (dueDateStr != null && !dueDateStr.isBlank()) {
                try {
                    LocalDateTime due = LocalDateTime.parse(dueDateStr.trim());
                    if (due.isBefore(LocalDateTime.now())) {
                        redirectAttributes.addFlashAttribute("assignErrorMsg", "Due date must be in the future.");
                        return "redirect:/classroom/" + classId + "?tab=classwork";
                    }
                } catch (Exception e) {
                    redirectAttributes.addFlashAttribute("assignErrorMsg", "Invalid due date format.");
                    return "redirect:/classroom/" + classId + "?tab=classwork";
                }
            }

            List<Class_Student_Entity> students = classRoomService.getClassStudents(classId);
            Set<Integer> selectedIds = (assignedStudentIds != null) ? new HashSet<>(assignedStudentIds) : Collections.emptySet();
            if ("ONLY".equalsIgnoreCase(assignMode) && selectedIds.isEmpty()) {
                redirectAttributes.addFlashAttribute("assignErrorMsg", "Please select at least one student.");
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }
            if ("SKIP".equalsIgnoreCase(assignMode) && students != null && !students.isEmpty()
                    && selectedIds.size() >= students.size()) {
                redirectAttributes.addFlashAttribute("assignErrorMsg", "You cannot skip every student in the class.");
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }
            // --- End Validation ---

            assignmentDTO.setClassId(classId);
            assignmentService.createAssignment(assignmentDTO);

            Integer newAssignId = assignmentDTO.getId();
            if (newAssignId == null) {
                List<Assignment_DTO> allAssigns = assignmentService.getAssignments(classId);
                if (allAssigns != null) {
                    for (Assignment_DTO a : allAssigns) {
                        if (a != null && a.getId() != null && (newAssignId == null || a.getId() > newAssignId)) {
                            newAssignId = a.getId();
                        }
                    }
                }
            }
            String assignLink = "/classroom/" + classId + "?tab=classwork"
                    + (newAssignId != null ? "#assignment-" + newAssignId : "");

            // Assigned student တွေဆီ Notification ပို့မယ် (Settings စစ်ပြီးမှ)
            Class_Room_DTO classroom = classRoomService.getClassDetail(classId);
            String clsName = (classroom != null && classroom.getClassName() != null) ? classroom.getClassName() : "Classroom";
            String teacherName = (currentUser.getFullName() != null) ? currentUser.getFullName() : "Teacher";
            String assignTitle = !title.isBlank() ? title : "New Assignment";

            if (students != null) {
                for (Class_Student_Entity cs : students) {
                    if (cs == null || cs.getStudent() == null || cs.getStudent().getId() == null) {
                        continue;
                    }
                    Integer stId = cs.getStudent().getId();
                    if (Objects.equals(stId, currentUser.getId())) {
                        continue;
                    }
                    boolean shouldNotify;
                    if ("ONLY".equalsIgnoreCase(assignMode)) {
                        shouldNotify = selectedIds.contains(stId);
                    } else if ("SKIP".equalsIgnoreCase(assignMode)) {
                        shouldNotify = !selectedIds.contains(stId);
                    } else {
                        shouldNotify = true;
                    }
                    if (shouldNotify) {
                        notifyIfAllowed(stId, classId, "ASSIGNMENT",
                                teacherName + " posted a new assignment: " + assignTitle + " (" + clsName + ")",
                                assignLink);
                    }
                }
            }
            storeConstantUserInSession(session, currentUser);
        }
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @PostMapping("/{classId}/assignments/{assignmentId}/edit")
    public String updateAssignment(@PathVariable("classId") Integer classId,
                                   @PathVariable("assignmentId") Integer assignmentId,
                                   @ModelAttribute Assignment_DTO assignmentDTO,
                                   HttpSession session) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {
            assignmentService.updateAssignment(classId, assignmentId, assignmentDTO);
            storeConstantUserInSession(session, currentUser);
        }
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @PostMapping("/{classId}/assignments/{assignmentId}/delete")
    public String deleteAssignment(@PathVariable("classId") Integer classId,
                                   @PathVariable("assignmentId") Integer assignmentId,
                                   HttpSession session,
                                   RedirectAttributes redirectAttributes) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {

            // ကျောင်းသား Submission ရှိ/မရှိ အရင်စစ်မယ်
            boolean hasSubmissions = false;
            List<Submission_DTO> classSubs = assignmentService.getSubmissionsByClass(classId);
            if (classSubs != null) {
                for (Submission_DTO s : classSubs) {
                    if (s != null && assignmentId.equals(s.getAssignmentId())) {
                        hasSubmissions = true;
                        break;
                    }
                }
            }

            if (hasSubmissions) {
                redirectAttributes.addFlashAttribute("deleteAssignErrorMsg",
                        "Cannot delete this assignment because students have already submitted work.");
                storeConstantUserInSession(session, currentUser);
                return "redirect:/classroom/" + classId + "?tab=classwork";
            }

            assignmentService.deleteAssignment(assignmentId);
            storeConstantUserInSession(session, currentUser);
        }
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @PostMapping("/{classId}/submissions")
    public String submitAssignment(@PathVariable("classId") Integer classId,
                                   @RequestParam(value = "assignmentId", required = false) Integer assignmentId,
                                   @RequestParam(value = "answerText", required = false) String answerText,
                                   @RequestParam(value = "files", required = false) MultipartFile[] files,
                                   HttpSession session) {
        if (assignmentId == null) {
            return "redirect:/classroom/" + classId + "?tab=classwork";
        }

        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null) {
            List<String[]> savedFiles = saveMultipleUploads(files, classId, session);
            String cleanAnswer = (answerText != null) ? answerText.trim() : "";

            assignmentService.submitAssignment(
                    assignmentId,
                    currentUser.getId(),
                    cleanAnswer,
                    savedFiles
            );

            // Main Teacher နဲ့ Co-teacher တွေဆီ Submission Notification ပို့မယ် (Settings စစ်ပြီးမှ)
            Class_Room_DTO classroom = classRoomService.getClassDetail(classId);
            String clsName = (classroom != null && classroom.getClassName() != null) ? classroom.getClassName() : "Classroom";
            String studentName = (currentUser.getFullName() != null) ? currentUser.getFullName() : "A student";

            String assignTitle = null;
            List<Assignment_DTO> classAssignments = assignmentService.getAssignments(classId);
            if (classAssignments != null) {
                for (Assignment_DTO a : classAssignments) {
                    if (a != null && assignmentId.equals(a.getId())) {
                        assignTitle = a.getTitle();
                        break;
                    }
                }
            }
            String notifMsg = (assignTitle != null && !assignTitle.isBlank())
                    ? studentName + " submitted \"" + assignTitle + "\" in " + clsName
                    : studentName + " submitted an assignment in " + clsName;
            String subLink = "/classroom/" + classId + "?tab=classwork#assignment-" + assignmentId;

            Set<Integer> notifiedTeachers = new HashSet<>();
            if (classroom != null && classroom.getTeacherId() != null
                    && !Objects.equals(classroom.getTeacherId(), currentUser.getId())) {
                notifyIfAllowed(classroom.getTeacherId(), classId, "ASSIGNMENT", notifMsg, subLink);
                notifiedTeachers.add(classroom.getTeacherId());
            }

            List<Class_Student_Entity> coTeachers = classRoomService.getCoTeachers(classId);
            if (coTeachers != null) {
                for (Class_Student_Entity ct : coTeachers) {
                    if (ct != null && ct.getStudent() != null && ct.getStudent().getId() != null
                            && !Objects.equals(ct.getStudent().getId(), currentUser.getId())
                            && notifiedTeachers.add(ct.getStudent().getId())) {
                        notifyIfAllowed(ct.getStudent().getId(), classId, "ASSIGNMENT", notifMsg, subLink);
                    }
                }
            }

            storeConstantUserInSession(session, currentUser);
        }
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @PostMapping("/{classId}/submissions/unsubmit")
    public String unsubmitAssignment(@PathVariable("classId") Integer classId,
                                     @RequestParam(value = "assignmentId", required = false) Integer assignmentId,
                                     HttpSession session) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && assignmentId != null) {
            List<String> removedFiles = assignmentService.unsubmitAssignment(assignmentId, currentUser.getId());
            for (String storedName : removedFiles) {
                deleteUploadedFileQuietly(classId, storedName, session);
            }
            storeConstantUserInSession(session, currentUser);
        }
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @GetMapping("/{classId}/submissions/{submissionId}/files/{attachmentId}")
    public void openSubmissionAttachment(@PathVariable("classId") Integer classId,
                                         @PathVariable("submissionId") Integer submissionId,
                                         @PathVariable("attachmentId") Integer attachmentId,
                                         @RequestParam(value = "inline", defaultValue = "false") boolean inline,
                                         HttpSession session,
                                         HttpServletResponse response) throws IOException {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        Submission_Entity sub = assignmentService.findSubmissionById(submissionId);
        Submission_Attachment_Entity att = assignmentService.findAttachmentById(attachmentId);
        if (sub == null || att == null || att.getSubmission() == null
                || !submissionId.equals(att.getSubmission().getId())
                || sub.getAssignment() == null || sub.getAssignment().getClassroom() == null
                || !classId.equals(sub.getAssignment().getClassroom().getId())) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        boolean isTeacher = classRoomService.isTeacherInClass(classId, currentUser.getId());
        boolean isOwner = sub.getStudent() != null && currentUser.getId().equals(sub.getStudent().getId());
        if (!isTeacher && !isOwner) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        streamStoredFile(classId, att.getStoredPath(), att.getFileName(), inline, session, response);
    }

    @GetMapping("/{classId}/submissions/{submissionId}/file")
    public void openSubmissionLegacyFile(@PathVariable("classId") Integer classId,
                                         @PathVariable("submissionId") Integer submissionId,
                                         @RequestParam(value = "inline", defaultValue = "false") boolean inline,
                                         HttpSession session,
                                         HttpServletResponse response) throws IOException {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        Submission_Entity sub = assignmentService.findSubmissionById(submissionId);
        if (sub == null || sub.getAssignment() == null || sub.getAssignment().getClassroom() == null
                || !classId.equals(sub.getAssignment().getClassroom().getId())
                || sub.getAttachmentPath() == null || sub.getAttachmentPath().isBlank()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        boolean isTeacher = classRoomService.isTeacherInClass(classId, currentUser.getId());
        boolean isOwner = sub.getStudent() != null && currentUser.getId().equals(sub.getStudent().getId());
        if (!isTeacher && !isOwner) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        streamStoredFile(classId, sub.getAttachmentPath(), sub.getAttachmentName(), inline, session, response);
    }

    @PostMapping("/{classId}/submissions/{submissionId}/grade")
    public String gradeSubmission(@PathVariable("classId") Integer classId,
                                  @PathVariable("submissionId") Integer submissionId,
                                  @RequestParam("marksGiven") Integer marksGiven,
                                  @RequestParam(value = "tab", required = false, defaultValue = "grades") String tab,
                                  HttpSession session) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {
            assignmentService.gradeSubmission(submissionId, marksGiven);

            // Student ဆီ Grade Notification ပို့မယ် (Settings စစ်ပြီးမှ)
            Submission_Entity sub = assignmentService.findSubmissionById(submissionId);
            if (sub != null && sub.getStudent() != null && sub.getStudent().getId() != null
                    && !Objects.equals(sub.getStudent().getId(), currentUser.getId())) {
                String teacherName = (currentUser.getFullName() != null) ? currentUser.getFullName() : "Teacher";
                String assignTitle = (sub.getAssignment() != null && sub.getAssignment().getTitle() != null)
                        ? "\"" + sub.getAssignment().getTitle() + "\"" : "your assignment";
                String gradeLink = "/classroom/" + classId + "?tab=classwork"
                        + (sub.getAssignment() != null && sub.getAssignment().getId() != null
                                ? "#assignment-" + sub.getAssignment().getId() : "");
                notifyIfAllowed(sub.getStudent().getId(), classId, "GRADE",
                        teacherName + " graded " + assignTitle + " (" + marksGiven + " marks)",
                        gradeLink);
            }
        }
        storeConstantUserInSession(session, currentUser);

        String safeTab = ("classwork".equalsIgnoreCase(tab) || "stream".equalsIgnoreCase(tab) || "people".equalsIgnoreCase(tab))
                ? tab.toLowerCase()
                : "grades";
        return "redirect:/classroom/" + classId + "?tab=" + safeTab;
    }

    @PostMapping("/{classId}/assignments/{assignmentId}/auto-grade")
    public String autoGradeAssignment(@PathVariable("classId") Integer classId,
                                      @PathVariable("assignmentId") Integer assignmentId,
                                      HttpSession session) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {
            assignmentService.autoGradeAssignment(classId, assignmentId);

            String autoGradeLink = "/classroom/" + classId + "?tab=classwork#assignment-" + assignmentId;

            // Auto-grade ရသွားတဲ့ Student တွေဆီ Notification ပို့မယ် (Settings စစ်ပြီးမှ)
            List<Submission_DTO> subs = assignmentService.getSubmissionsByClass(classId);
            if (subs != null) {
                for (Submission_DTO s : subs) {
                    if (s != null && assignmentId.equals(s.getAssignmentId())
                            && s.getStudentId() != null && s.getMarksGiven() != null
                            && !Objects.equals(s.getStudentId(), currentUser.getId())) {
                        notifyIfAllowed(s.getStudentId(), classId, "GRADE",
                                "Your assignment was auto-graded (" + s.getMarksGiven() + " marks)",
                                autoGradeLink);
                    }
                }
            }
        }
        storeConstantUserInSession(session, currentUser);
        return "redirect:/classroom/" + classId + "?tab=classwork";
    }

    @PostMapping("/{classId}/grades/auto-grade")
    public String autoGradeClass(@PathVariable("classId") Integer classId,
                                 HttpSession session) {
        User_Entity currentUser = getCurrentUser(session);
        if (currentUser != null && currentUser.getId() != null
                && classRoomService.isTeacherInClass(classId, currentUser.getId())) {
            assignmentService.autoGradeClass(classId);

            // Auto-grade ရသွားတဲ့ Student တွေဆီ Notification ပို့မယ် (Settings စစ်ပြီးမှ)
            List<Submission_DTO> subs = assignmentService.getSubmissionsByClass(classId);
            if (subs != null) {
                Set<Integer> notifiedStudents = new HashSet<>();
                for (Submission_DTO s : subs) {
                    if (s != null && s.getStudentId() != null && s.getMarksGiven() != null
                            && !Objects.equals(s.getStudentId(), currentUser.getId())
                            && notifiedStudents.add(s.getStudentId())) {
                        String classAutoLink = "/classroom/" + classId + "?tab=classwork"
                                + (s.getAssignmentId() != null ? "#assignment-" + s.getAssignmentId() : "");
                        notifyIfAllowed(s.getStudentId(), classId, "GRADE",
                                "Your submissions were auto-graded in this class",
                                classAutoLink);
                    }
                }
            }
        }
        storeConstantUserInSession(session, currentUser);
        return "redirect:/classroom/" + classId + "?tab=grades";
    }
}