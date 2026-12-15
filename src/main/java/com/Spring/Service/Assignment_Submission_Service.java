package com.Spring.Service;

import com.Spring.DTO.Assignment_DTO;
import com.Spring.DTO.Submission_DTO;
import com.Spring.Entity.Assignment_Entity;
import com.Spring.Entity.Class_Student_Entity;
import com.Spring.Entity.Classroom_Entity;
import com.Spring.Entity.Submission_Attachment_Entity;
import com.Spring.Entity.Submission_Entity;
import com.Spring.Entity.User_Entity;
import com.Spring.Mapper.Classroom_Mapper;
import com.Spring.Repository.Class_Room_Repository;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class Assignment_Submission_Service {

	private final Class_Room_Repository repository;
	private final Classroom_Mapper mapper;

	public Assignment_Submission_Service(Class_Room_Repository repository, Classroom_Mapper mapper) {
		this.repository = repository;
		this.mapper = mapper;
	}

	public void createAssignment(Assignment_DTO dto) {
		if (dto == null || dto.getClassId() == null) {
			return;
		}
		Classroom_Entity classroom = repository.findClassById(dto.getClassId());
		if (classroom == null) {
			return;
		}
		if (dto.getDueDate() == null && dto.getDueDateStr() != null && !dto.getDueDateStr().isBlank()) {
			try {
				dto.setDueDate(LocalDateTime.parse(dto.getDueDateStr().trim()));
			} catch (Exception ignored) {
			}
		}
		Assignment_Entity assignment = mapper.toAssignmentEntity(dto, classroom);

		String mode = (dto.getAssignMode() != null) ? dto.getAssignMode().trim().toUpperCase() : "ALL";
		List<Integer> selectedIds = (dto.getAssignedStudentIds() != null) ? dto.getAssignedStudentIds()
				: Collections.emptyList();

		if ("ONLY".equals(mode) && !selectedIds.isEmpty()) {
			for (Integer studentId : selectedIds) {
				if (studentId != null && repository.isStudentEnrolled(dto.getClassId(), studentId)) {
					User_Entity student = repository.findUserById(studentId);
					if (student != null) {
						assignment.getAssignedStudents().add(student);
					}
				}
			}
		} else if ("SKIP".equals(mode) && !selectedIds.isEmpty()) {
			List<Class_Student_Entity> enrolledList = repository.findStudentsInClass(dto.getClassId());
			for (Class_Student_Entity cs : enrolledList) {
				if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null) {
					if (!selectedIds.contains(cs.getStudent().getId())) {
						assignment.getAssignedStudents().add(cs.getStudent());
					}
				}
			}
		}

		repository.saveAssignment(assignment);
	}

	public void updateAssignment(Integer classId, Integer assignmentId, Assignment_DTO dto) {
		if (classId == null || assignmentId == null || dto == null) {
			return;
		}
		Assignment_Entity assignment = repository.findAssignmentById(assignmentId);
		if (assignment == null || assignment.getClassroom() == null
				|| !classId.equals(assignment.getClassroom().getId())) {
			return;
		}

		if (dto.getTitle() != null && !dto.getTitle().isBlank()) {
			assignment.setTitle(dto.getTitle().trim());
		}
		assignment.setDescription(dto.getDescription() != null ? dto.getDescription().trim() : "");
		if (dto.getTotalMarks() != null && dto.getTotalMarks() >= 0) {
			assignment.setTotalMarks(dto.getTotalMarks());
		}

		if (dto.getDueDateStr() != null && !dto.getDueDateStr().isBlank()) {
			try {
				assignment.setDueDate(LocalDateTime.parse(dto.getDueDateStr().trim()));
			} catch (Exception ignored) {
			}
		} else {
			assignment.setDueDate(null);
		}

		assignment.getAssignedStudents().clear();

		String mode = (dto.getAssignMode() != null) ? dto.getAssignMode().trim().toUpperCase() : "ALL";
		List<Integer> selectedIds = (dto.getAssignedStudentIds() != null) ? dto.getAssignedStudentIds()
				: Collections.emptyList();

		if ("ONLY".equals(mode) && !selectedIds.isEmpty()) {
			for (Integer studentId : selectedIds) {
				if (studentId != null && repository.isStudentEnrolled(classId, studentId)) {
					User_Entity student = repository.findUserById(studentId);
					if (student != null) {
						assignment.getAssignedStudents().add(student);
					}
				}
			}
		} else if ("SKIP".equals(mode) && !selectedIds.isEmpty()) {
			List<Class_Student_Entity> enrolledList = repository.findStudentsInClass(classId);
			for (Class_Student_Entity cs : enrolledList) {
				if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null) {
					if (!selectedIds.contains(cs.getStudent().getId())) {
						assignment.getAssignedStudents().add(cs.getStudent());
					}
				}
			}
		}

		repository.saveAssignment(assignment);
	}

	@Transactional(readOnly = true)
	public List<Assignment_DTO> getAssignments(Integer classId) {
		if (classId == null) {
			return Collections.emptyList();
		}
		List<Assignment_Entity> list = repository.findAssignmentsByClassId(classId);
		if (list == null) {
			return Collections.emptyList();
		}
		return list.stream().map(mapper::toAssignmentDTO).collect(Collectors.toList());
	}

	@Transactional(readOnly = true)
	public List<Assignment_DTO> getAssignmentsForStudent(Integer classId, Integer studentId) {
		if (classId == null || studentId == null) {
			return Collections.emptyList();
		}
		List<Assignment_DTO> all = getAssignments(classId);
		return all.stream()
				.filter(a -> a.isAssignedToAll()
						|| (a.getAssignedStudentIds() != null && a.getAssignedStudentIds().contains(studentId)))
				.collect(Collectors.toList());
	}

	public void submitAssignment(Integer assignmentId, Integer userId, String answerText,
			List<String[]> uploadedFiles) {
		if (assignmentId == null || userId == null) {
			return;
		}
		Assignment_Entity assignment = repository.findAssignmentById(assignmentId);
		User_Entity student = repository.findUserById(userId);
		if (assignment == null || student == null) {
			return;
		}

		if (assignment.getAssignedStudents() != null && !assignment.getAssignedStudents().isEmpty()) {
			boolean isAssigned = assignment.getAssignedStudents().stream()
					.anyMatch(u -> u != null && Objects.equals(u.getId(), userId));
			if (!isAssigned) {
				return;
			}
		}

		Submission_Entity sub = null;
		if (assignment.getClassroom() != null && assignment.getClassroom().getId() != null) {
			List<Submission_Entity> existingList = repository
					.findSubmissionsByClassId(assignment.getClassroom().getId());
			if (existingList != null) {
				for (Submission_Entity item : existingList) {
					if (item != null && item.getAssignment() != null
							&& Objects.equals(item.getAssignment().getId(), assignmentId) && item.getStudent() != null
							&& Objects.equals(item.getStudent().getId(), userId)) {
						sub = item;
						break;
					}
				}
			}
		}

		if (sub == null) {
			sub = new Submission_Entity();
		}

		LocalDateTime now = LocalDateTime.now();
		boolean isLate = (assignment.getDueDate() != null && now.isAfter(assignment.getDueDate()));

		int autoMarks = isLate ? 10 : 20;
		Integer maxMarks = assignment.getTotalMarks();
		if (maxMarks != null && autoMarks > maxMarks) {
			autoMarks = maxMarks;
		}

		sub.setAssignment(assignment);
		sub.setStudent(student);
		sub.setAnswerText(answerText);
		sub.setFileLink(null);
		sub.setAttachmentName(null);
		sub.setAttachmentPath(null);
		sub.setSubmittedAt(now);
		sub.setMarksGiven(autoMarks);
		sub.setMarksGiven(autoMarks);
        sub.setStatus(isLate ? "LATE" : "TURNED_IN");

		sub.getAttachments().clear();
		if (uploadedFiles != null) {
			for (String[] pair : uploadedFiles) {
				if (pair != null && pair.length >= 2 && pair[0] != null && pair[1] != null) {
					Submission_Attachment_Entity att = new Submission_Attachment_Entity();
					att.setSubmission(sub);
					att.setFileName(pair[0]);
					att.setStoredPath(pair[1]);
					sub.getAttachments().add(att);
				}
			}
		}

		repository.saveOrUpdateSubmission(sub);
	}

	public List<String> unsubmitAssignment(Integer assignmentId, Integer userId) {
		if (assignmentId == null || userId == null) {
			return Collections.emptyList();
		}
		Assignment_Entity assignment = repository.findAssignmentById(assignmentId);
		if (assignment == null || assignment.getClassroom() == null || assignment.getClassroom().getId() == null) {
			return Collections.emptyList();
		}
		List<Submission_Entity> list = repository.findSubmissionsByClassId(assignment.getClassroom().getId());
		if (list == null) {
			return Collections.emptyList();
		}
		for (Submission_Entity item : list) {
			if (item != null && item.getAssignment() != null
					&& Objects.equals(item.getAssignment().getId(), assignmentId) && item.getStudent() != null
					&& Objects.equals(item.getStudent().getId(), userId)) {
				// Teacher ကိုယ်တိုင် GRADED လုပ်ပြီးမှသာ unsubmit ပိတ်မယ်
                if ("GRADED".equalsIgnoreCase(item.getStatus())) {
                    return Collections.emptyList();
                }
				List<String> removedFiles = new ArrayList<>();
				if (item.getAttachmentPath() != null && !item.getAttachmentPath().isBlank()) {
					removedFiles.add(item.getAttachmentPath());
				}
				if (item.getAttachments() != null) {
					for (Submission_Attachment_Entity att : item.getAttachments()) {
						if (att != null && att.getStoredPath() != null && !att.getStoredPath().isBlank()) {
							removedFiles.add(att.getStoredPath());
						}
					}
				}
				repository.deleteSubmission(item.getId());
				return removedFiles;
			}
		}
		return Collections.emptyList();
	}

	@Transactional(readOnly = true)
	public Submission_Entity findSubmissionById(Integer submissionId) {
		return (submissionId != null) ? repository.findSubmissionById(submissionId) : null;
	}

	@Transactional(readOnly = true)
	public Submission_Attachment_Entity findAttachmentById(Integer attachmentId) {
		return (attachmentId != null) ? repository.findAttachmentById(attachmentId) : null;
	}

	@Transactional(readOnly = true)
	public List<Submission_DTO> getSubmissionsByClass(Integer classId) {
		if (classId == null) {
			return Collections.emptyList();
		}
		List<Submission_Entity> list = repository.findSubmissionsByClassId(classId);
		if (list == null) {
			return Collections.emptyList();
		}
		return list.stream().map(mapper::toSubmissionDTO).collect(Collectors.toList());
	}

	@Transactional(readOnly = true)
	public List<Submission_DTO> getAllSubmissionsForTeaching(Integer teacherId, Integer classId) {
		if (teacherId == null) {
			return Collections.emptyList();
		}
		List<Classroom_Entity> taughtClasses = repository.findClassesByTeacher(teacherId);
		List<Submission_DTO> result = new ArrayList<>();
		if (taughtClasses == null) {
			return result;
		}
		for (Classroom_Entity c : taughtClasses) {
			if (c == null || c.getId() == null || c.isArchived()) {
				continue;
			}
			if (classId != null && !classId.equals(c.getId())) {
				continue;
			}
			List<Submission_DTO> subs = getSubmissionsByClass(c.getId());
			if (subs != null) {
				result.addAll(subs);
			}
		}
		return result;
	}

	public void gradeSubmission(Integer submissionId, Integer marksGiven) {
		if (submissionId == null) {
			return;
		}
		Submission_Entity sub = repository.findSubmissionById(submissionId);
		if (sub != null) {
			sub.setMarksGiven(marksGiven);
			sub.setStatus("GRADED");
			repository.saveOrUpdateSubmission(sub);
		}
	}

	public void deleteAssignment(Integer assignmentId) {
		if (assignmentId != null) {
			repository.flushDeleteById(com.Spring.Entity.Assignment_Entity.class, assignmentId);
		}
	}

	private void applyAutoGrade(Submission_Entity sub) {
		if (sub == null || sub.getMarksGiven() != null) {
			return;
		}
		boolean isLate = "LATE".equalsIgnoreCase(sub.getStatus());
		if (!isLate && sub.getSubmittedAt() != null && sub.getAssignment() != null
				&& sub.getAssignment().getDueDate() != null
				&& sub.getSubmittedAt().isAfter(sub.getAssignment().getDueDate())) {
			isLate = true;
		}

		int autoMarks = isLate ? 10 : 20;
		Integer maxMarks = (sub.getAssignment() != null) ? sub.getAssignment().getTotalMarks() : null;
		if (maxMarks != null && autoMarks > maxMarks) {
			autoMarks = maxMarks;
		}

		sub.setMarksGiven(autoMarks);
		sub.setStatus("GRADED");
		repository.saveOrUpdateSubmission(sub);
	}

	public void autoGradeAssignment(Integer classId, Integer assignmentId) {
		if (classId == null || assignmentId == null) {
			return;
		}
		List<Submission_Entity> list = repository.findSubmissionsByClassId(classId);
		if (list == null) {
			return;
		}
		for (Submission_Entity sub : list) {
			if (sub != null && sub.getAssignment() != null
					&& Objects.equals(sub.getAssignment().getId(), assignmentId)) {
				applyAutoGrade(sub);
			}
		}
	}

	public void autoGradeClass(Integer classId) {
		if (classId == null) {
			return;
		}
		List<Submission_Entity> list = repository.findSubmissionsByClassId(classId);
		if (list == null) {
			return;
		}
		for (Submission_Entity sub : list) {
			applyAutoGrade(sub);
		}
	}
}