
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>${classroom.className}- Classroom</title>
<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: 'Segoe UI', Roboto, Arial, sans-serif;
	background-color: #ffffff;
	color: #1f1f1f;
}

.topbar {
	height: 64px;
	background-color: #ffffff;
	border-bottom: 1px solid #e0e3e7;
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 0 20px;
	gap: 14px;
	position: sticky;
	top: 0;
	z-index: 40;
}

.top-left {
	display: flex;
	align-items: center;
	gap: 10px;
	min-width: 0;
}

.icon-btn {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	border: none;
	background: transparent;
	color: #444746;
	font-size: 20px;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.icon-btn:hover {
	background-color: #f0f4f9;
}

.brand-link {
	display: inline-flex;
	align-items: center;
	gap: 9px;
	text-decoration: none;
	color: #1f1f1f;
	font-size: 19px;
	font-weight: 400;
	white-space: nowrap;
}

.brand-icon {
	width: 30px;
	height: 30px;
	border-radius: 7px;
	background-color: #0f9d58;
	color: #ffffff;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.brand-icon svg {
	width: 18px;
	height: 18px;
	stroke: currentColor;
	fill: none;
	stroke-width: 2;
	stroke-linecap: round;
	stroke-linejoin: round;
}

.crumb-title {
	font-size: 18px;
	font-weight: 400;
	color: #1f1f1f;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.nav-tabs {
	display: flex;
	align-items: center;
	height: 100%;
	gap: 24px;
}

.nav-tabs a {
	text-decoration: none;
	color: #444746;
	font-size: 14px;
	font-weight: 500;
	height: 100%;
	display: inline-flex;
	align-items: center;
	border-bottom: 3px solid transparent;
	white-space: nowrap;
}

.nav-tabs a.active {
	color: #0b57d0;
	border-bottom-color: #0b57d0;
	font-weight: 600;
}

.profile-wrap {
	position: relative;
	display: inline-flex;
	align-items: center;
	flex-shrink: 0;
}

.avatar-circle-btn {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	background-color: #1967d2;
	color: #ffffff;
	font-size: 15px;
	font-weight: 600;
	border: 2px solid #c2e7ff;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	text-transform: uppercase;
	flex-shrink: 0;
	user-select: none;
}

.shell {
	display: flex;
	align-items: flex-start;
	min-height: calc(100vh - 64px);
}

.main-area {
	flex: 1;
	max-width: 1120px;
	margin: 0 auto;
	padding: 20px 28px 48px;
	min-width: 0;
}

.class-hero {
	height: 200px;
	border-radius: 16px;
	padding: 24px;
	color: #1f1f1f;
	background: linear-gradient(120deg, #d3e3fd 0%, #e8f0fe 60%, #fef7e0 100%);
	display: flex;
	flex-direction: column;
	justify-content: flex-end;
	margin-bottom: 22px;
}

.class-hero h1 {
	margin: 0 0 6px 0;
	font-size: 32px;
	font-weight: 500;
}

.class-hero p {
	margin: 0;
	font-size: 14px;
	color: #3c4043;
}

.stream-layout {
	display: grid;
	grid-template-columns: 210px 1fr;
	gap: 20px;
	align-items: start;
}

@media ( max-width : 780px) {
	.stream-layout {
		grid-template-columns: 1fr;
	}
}

.left-stack {
	display: flex;
	flex-direction: column;
	gap: 14px;
}

.code-box, .upcoming-box {
	border: 1px solid #dadce0;
	border-radius: 12px;
	padding: 14px;
	background-color: #ffffff;
}

.code-box h4, .upcoming-box h4 {
	margin: 0 0 8px 0;
	font-size: 14px;
	font-weight: 600;
}

.code-value {
	font-size: 20px;
	font-weight: 700;
	color: #0b57d0;
	letter-spacing: 1.5px;
}

.upcoming-box p {
	margin: 0 0 10px 0;
	font-size: 12px;
	color: #5f6368;
	line-height: 1.45;
}

.upcoming-box a {
	color: #0b57d0;
	text-decoration: none;
	font-size: 12px;
	font-weight: 600;
	float: right;
}

.new-ann-btn {
	background-color: #c2e7ff;
	color: #001d35;
	border: none;
	border-radius: 999px;
	padding: 11px 20px;
	font-size: 13px;
	font-weight: 600;
	cursor: pointer;
	margin-bottom: 14px;
	display: inline-flex;
	align-items: center;
	gap: 8px;
}

.btn-svg-icon {
	width: 15px;
	height: 15px;
	stroke: currentColor;
	fill: none;
	stroke-width: 2;
	stroke-linecap: round;
	stroke-linejoin: round;
	flex-shrink: 0;
}

.panel-card {
	border: 1px solid #dadce0;
	border-radius: 12px;
	padding: 16px 18px;
	background-color: #ffffff;
	margin-bottom: 14px;
}

.ann-composer {
	display: none;
	margin-bottom: 16px;
}

.ann-composer.open {
	display: block;
}

.ann-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 10px;
}

.ann-author-wrap {
	display: flex;
	align-items: center;
	gap: 12px;
}

.ann-avatar {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	background-color: #0b57d0;
	color: #ffffff;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: 600;
	font-size: 14px;
	text-transform: uppercase;
}

.ann-text {
	margin: 0;
	font-size: 13px;
	line-height: 1.5;
	white-space: pre-line;
	color: #1f1f1f;
}

.comment-trigger-bar {
	border-top: 1px solid #e0e3e7;
	margin-top: 12px;
	padding-top: 10px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.comment-trigger-btn {
	border: none;
	background: transparent;
	color: #0b57d0;
	font-size: 13px;
	font-weight: 600;
	cursor: pointer;
	padding: 6px 10px;
	border-radius: 999px;
	display: inline-flex;
	align-items: center;
	gap: 8px;
}

.comment-trigger-btn:hover {
	background-color: #f0f4f9;
}

.comment-modal-backdrop {
	display: none;
	position: fixed;
	inset: 0;
	background-color: rgba(31, 31, 31, 0.42);
	z-index: 80;
	align-items: center;
	justify-content: center;
	padding: 16px;
}

.comment-modal-backdrop.open {
	display: flex;
}

.comment-modal {
	width: 100%;
	max-width: 680px;
	max-height: 86vh;
	background-color: #f0f4f9;
	border-radius: 20px;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.24);
	display: flex;
	flex-direction: column;
	overflow: hidden;
}

.comment-modal-header {
	background-color: #f0f4f9;
	padding: 16px 20px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	border-bottom: 1px solid #dadce0;
}

.comment-modal-header h3 {
	margin: 0;
	font-size: 18px;
	font-weight: 500;
	color: #1f1f1f;
}

.comment-modal-body {
	padding: 16px 20px;
	overflow-y: auto;
	flex: 1;
	display: flex;
	flex-direction: column;
	gap: 12px;
}

.comment-item-card {
	background-color: #ffffff;
	border: 1px solid #dadce0;
	border-radius: 12px;
	padding: 12px 14px;
}

.comment-item-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	margin-bottom: 6px;
}

.comment-author-row {
	display: flex;
	align-items: center;
	gap: 10px;
}

.comment-mini-avatar {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	background-color: #1967d2;
	color: #ffffff;
	font-size: 12px;
	font-weight: 600;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	text-transform: uppercase;
	flex-shrink: 0;
}

.comment-text-pre {
	margin: 0;
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas,
		monospace;
	font-size: 12px;
	line-height: 1.35;
	color: #1f1f1f;
	white-space: pre-wrap;
	word-break: break-word;
}

.comment-modal-footer {
	background-color: #f0f4f9;
	padding: 12px 20px 16px;
	border-top: 1px solid #dadce0;
}

.comment-composer-bar {
	display: flex;
	align-items: center;
	gap: 10px;
	background-color: #ffffff;
	border: 1px solid #dadce0;
	border-radius: 18px;
	padding: 8px 12px;
}

.comment-composer-bar textarea {
	flex: 1;
	border: none;
	outline: none;
	margin: 0;
	padding: 4px 6px;
	font-size: 13px;
	background: transparent;
	resize: none;
	min-height: 34px;
	max-height: 120px;
}

.comment-send-btn {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	border: none;
	background-color: #0b57d0;
	color: #ffffff;
	font-size: 15px;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.comment-send-btn:hover {
	background-color: #0842a0;
}

.cw-container {
	max-width: 820px;
	margin: 0 auto;
}

.cw-top-bar {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 22px;
	gap: 12px;
}

.create-pill-btn {
	background-color: #0b57d0;
	color: #ffffff;
	border: none;
	border-radius: 999px;
	padding: 10px 20px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	gap: 8px;
}

.create-pill-btn:hover {
	background-color: #0842a0;
}

.collapse-link {
	border: none;
	background: transparent;
	color: #0b57d0;
	font-size: 13px;
	font-weight: 500;
	cursor: pointer;
	padding: 6px 10px;
	border-radius: 999px;
	display: inline-flex;
	align-items: center;
	gap: 6px;
}

.collapse-link:hover {
	background-color: #f0f4f9;
}

.cw-form-box {
	display: none;
	margin-bottom: 20px;
}

.cw-form-box.open {
	display: block;
}

.topic-heading {
	font-size: 24px;
	font-weight: 400;
	color: #0b57d0;
	padding-bottom: 10px;
	border-bottom: 1px solid #dadce0;
	margin-bottom: 8px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.cw-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 13px 12px;
	border-bottom: 1px solid #e0e3e7;
	gap: 12px;
	border-radius: 8px;
}

.cw-row.clickable-assign {
	cursor: pointer;
	transition: background-color 0.15s ease;
}

.cw-row.clickable-assign:hover {
	background-color: #f0f4f9;
}

.cw-row-left {
	display: flex;
	align-items: center;
	gap: 14px;
	min-width: 0;
}

.cw-doc-icon {
	width: 34px;
	height: 34px;
	border-radius: 50%;
	background-color: #d3e3fd;
	color: #0b57d0;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 15px;
	flex-shrink: 0;
}

.cw-row-title {
	font-size: 14px;
	font-weight: 500;
	color: #1f1f1f;
}

.cw-row-sub {
	font-size: 12px;
	color: #5f6368;
	margin-top: 2px;
}

.cw-row-right {
	display: flex;
	align-items: center;
	gap: 12px;
	font-size: 12px;
	color: #5f6368;
	white-space: nowrap;
}

.attach-fields-grid {
	display: grid;
	grid-template-columns: 1fr;
	gap: 10px;
	margin-bottom: 12px;
}

.attach-box {
	border: 1px solid #e0e3e7;
	border-radius: 8px;
	padding: 8px 10px;
	background-color: #f8f9fa;
}

.attach-box label {
	display: block;
	font-size: 12px;
	font-weight: 600;
	color: #3c4043;
	margin-bottom: 5px;
}

.attach-box input {
	margin-bottom: 0;
	background-color: #ffffff;
}

.submit-backdrop {
	display: none;
	position: fixed;
	inset: 0;
	background-color: rgba(31, 31, 31, 0.42);
	z-index: 70;
	align-items: center;
	justify-content: center;
	padding: 16px;
}

.submit-backdrop.open {
	display: flex;
}

.submit-modal {
	width: 100%;
	max-width: 520px;
	max-height: 88vh;
	overflow-y: auto;
	background-color: #ffffff;
	border-radius: 20px;
	padding: 22px 24px;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.24);
}

.submit-modal-head {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 12px;
	margin-bottom: 12px;
	border-bottom: 1px solid #e0e3e7;
	padding-bottom: 10px;
}

.submit-modal-head h3 {
	margin: 0;
	font-size: 18px;
	font-weight: 600;
	color: #1f1f1f;
}

.submit-modal-desc {
	font-size: 13px;
	color: #444746;
	background: #f8f9fa;
	border-radius: 10px;
	padding: 10px 12px;
	margin-bottom: 14px;
	white-space: pre-line;
}

.people-container {
	max-width: 780px;
	margin: 0 auto;
}

.people-section-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #0b57d0;
	padding-bottom: 12px;
	margin-top: 24px;
	margin-bottom: 6px;
}

.people-section-head h2 {
	margin: 0;
	font-size: 28px;
	font-weight: 400;
	color: #0b57d0;
}

.people-count {
	font-size: 13px;
	color: #444746;
	font-weight: 500;
}

.invite-icon-btn {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	border: none;
	background: transparent;
	color: #444746;
	font-size: 17px;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
}

.invite-icon-btn:hover {
	background-color: #f0f4f9;
	color: #1f1f1f;
}

.person-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 12px 8px;
	border-bottom: 1px solid #e0e3e7;
	gap: 12px;
}

.person-info {
	display: flex;
	align-items: center;
	gap: 14px;
	min-width: 0;
}

.person-avatar {
	width: 34px;
	height: 34px;
	border-radius: 50%;
	background-color: #1967d2;
	color: #ffffff;
	font-size: 13px;
	font-weight: 600;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
	text-transform: uppercase;
}

.person-avatar.invited-avatar {
	background-color: #dadce0;
	color: #ffffff;
}

.invited-label {
	font-size: 14px;
	color: #80868b;
	font-weight: 400;
}

.invited-tag {
	font-size: 13px;
	color: #80868b;
	margin-left: 4px;
}

.invite-action-group {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	flex-shrink: 0;
}

.btn-accept-invite {
	background-color: #0b57d0;
	color: #ffffff;
	border: none;
	border-radius: 999px;
	padding: 6px 16px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
}

.btn-cancel-invite {
	background-color: #ffffff;
	color: #444746;
	border: 1px solid #dadce0;
	border-radius: 999px;
	padding: 6px 16px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
}

.people-toolbar {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 10px 8px;
	border-bottom: 1px solid #e0e3e7;
}

.actions-btn {
	border: 1px solid #dadce0;
	background-color: #f8f9fa;
	color: #5f6368;
	border-radius: 6px;
	padding: 6px 14px;
	font-size: 13px;
	cursor: pointer;
}

.student-menu-wrap {
	position: relative;
	display: inline-flex;
	align-items: center;
}

.dots-btn {
	width: 34px;
	height: 34px;
	border-radius: 50%;
	border: none;
	background: transparent;
	color: #5f6368;
	font-size: 18px;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
}

.dots-btn:hover {
	background-color: #f0f4f9;
	color: #1f1f1f;
}

.student-dropdown {
	display: none;
	position: absolute;
	right: 0;
	top: 38px;
	min-width: 180px;
	background-color: #ffffff;
	border-radius: 10px;
	padding: 6px 0;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.16);
	border: 1px solid #e0e3e7;
	z-index: 50;
}

.student-dropdown.open {
	display: block;
}

.student-menu-item {
	width: 100%;
	border: none;
	background: transparent;
	text-align: left;
	padding: 10px 16px;
	font-size: 13px;
	color: #1f1f1f;
	cursor: pointer;
	display: block;
	text-decoration: none;
}

.student-menu-item:hover {
	background-color: #f0f4f9;
}

.student-menu-item.danger {
	color: #b3261e;
}

.remove-backdrop {
	display: none;
	position: fixed;
	inset: 0;
	background-color: rgba(31, 31, 31, 0.42);
	z-index: 90;
	align-items: center;
	justify-content: center;
	padding: 16px;
}

.remove-backdrop.open {
	display: flex;
}

.remove-modal {
	width: 100%;
	max-width: 440px;
	background-color: #ffffff;
	border-radius: 24px;
	padding: 24px 28px 20px;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.24);
}

.remove-modal h3 {
	margin: 0 0 12px 0;
	font-size: 22px;
	font-weight: 400;
	color: #1f1f1f;
}

.remove-modal p {
	margin: 0 0 12px 0;
	font-size: 14px;
	color: #444746;
	line-height: 1.5;
}

.remove-student-bullet {
	margin: 0 0 24px 0;
	padding-left: 20px;
	font-size: 14px;
	color: #1f1f1f;
	font-weight: 500;
}

.remove-modal-actions {
	display: flex;
	justify-content: flex-end;
	gap: 10px;
}

.btn-remove-cancel, .btn-remove-confirm {
	border: none;
	background: transparent;
	color: #0b57d0;
	font-size: 14px;
	font-weight: 600;
	padding: 8px 16px;
	border-radius: 999px;
	cursor: pointer;
}

.btn-remove-cancel:hover {
	background-color: #f0f4f9;
}

.btn-remove-confirm:hover {
	background-color: #e8f0fe;
}

.invite-backdrop {
	display: none;
	position: fixed;
	inset: 0;
	background-color: rgba(31, 31, 31, 0.35);
	z-index: 60;
	align-items: center;
	justify-content: center;
	padding: 16px;
}

.invite-backdrop.open {
	display: flex;
}

.invite-modal {
	width: 100%;
	max-width: 490px;
	max-height: 85vh;
	background-color: #ffffff;
	border-radius: 24px;
	padding: 22px 24px 18px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.22);
	display: flex;
	flex-direction: column;
}

.invite-modal h3 {
	margin: 0 0 6px 0;
	font-size: 20px;
	font-weight: 400;
	color: #1f1f1f;
}

.invite-sub {
	margin: 0 0 14px 0;
	font-size: 12px;
	color: #5f6368;
}

.invite-link-box {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	border-bottom: 1px solid #dadce0;
	padding-bottom: 10px;
	margin-bottom: 12px;
}

.invite-link-text {
	font-size: 12px;
	color: #444746;
	overflow: hidden;
	text-overflow: ellipsis;
	white-space: nowrap;
}

.copy-link-btn {
	border: none;
	background: transparent;
	color: #444746;
	cursor: pointer;
	font-size: 15px;
	padding: 4px 8px;
	border-radius: 50%;
}

.copy-link-btn:hover {
	background-color: #f0f4f9;
}

.invite-search-input {
	width: 100%;
	border: none;
	border-bottom: 2px solid #0b57d0;
	border-radius: 0;
	padding: 8px 4px;
	margin-bottom: 10px;
	font-size: 14px;
	outline: none;
}

.candidate-list {
	overflow-y: auto;
	max-height: 270px;
	margin-bottom: 12px;
}

.candidate-item {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	padding: 9px 8px;
	border-radius: 10px;
	cursor: pointer;
}

.candidate-item:hover {
	background-color: #f0f4f9;
}

.candidate-item.selected {
	background-color: #e8f0fe;
}

.invite-footer {
	display: flex;
	justify-content: flex-end;
	gap: 10px;
	padding-top: 6px;
}

.btn-text-cancel {
	border: none;
	background: transparent;
	color: #0b57d0;
	font-size: 13px;
	font-weight: 600;
	padding: 8px 14px;
	border-radius: 18px;
	cursor: pointer;
}

.btn-invite-submit {
	border: none;
	background-color: #0b57d0;
	color: #ffffff;
	font-size: 13px;
	font-weight: 600;
	padding: 8px 18px;
	border-radius: 18px;
	cursor: pointer;
}

.btn-invite-submit:disabled {
	background-color: #e0e3e7;
	color: #9aa0a6;
	cursor: default;
}

.grades-toolbar {
	margin-bottom: 14px;
	display: flex;
	align-items: center;
	gap: 12px;
}

.sort-btn {
	border: 1px solid #dadce0;
	background-color: #ffffff;
	color: #1f1f1f;
	border-radius: 6px;
	padding: 8px 14px;
	font-size: 13px;
	font-weight: 500;
	cursor: pointer;
}

.grades-table-wrap {
	overflow-x: auto;
	border: 1px solid #dadce0;
	border-radius: 8px;
	background-color: #ffffff;
}

.grades-table {
	width: 100%;
	border-collapse: collapse;
	min-width: 560px;
}

.grades-table th, .grades-table td {
	border: 1px solid #dadce0;
	padding: 12px 14px;
	text-align: left;
	font-size: 13px;
	vertical-align: middle;
}

.grades-table thead th {
	background-color: #ffffff;
	font-weight: 500;
	color: #1f1f1f;
}

.avg-row td {
	background-color: #f8f9fa;
	font-weight: 500;
}

.grade-score-green {
	color: #137333;
	font-weight: 600;
}

.grade-input {
	width: 72px;
	padding: 5px 8px;
	border: 1px solid #dadce0;
	border-radius: 6px;
	font-size: 13px;
	margin: 0;
}

input, textarea {
	width: 100%;
	padding: 9px 12px;
	border: 1px solid #dadce0;
	border-radius: 8px;
	margin-bottom: 10px;
	font-family: inherit;
	font-size: 13px;
}

.btn-blue {
	background-color: #0b57d0;
	color: #ffffff;
	border: none;
	border-radius: 18px;
	padding: 8px 18px;
	font-size: 13px;
	font-weight: 600;
	cursor: pointer;
}

.btn-delete {
	background: transparent;
	color: #b3261e;
	border: none;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	padding: 4px 8px;
	border-radius: 8px;
}

.btn-delete:hover {
	background-color: #fce8e6;
}

.meta {
	font-size: 12px;
	color: #5f6368;
}

.teacher-sub-panel {
	display: none;
	margin-top: 4px;
	background-color: #f8f9fa;
}

.teacher-sub-panel.open {
	display: block;
}

.status-badge {
	display: inline-block;
	font-size: 11px;
	font-weight: 600;
	padding: 2px 8px;
	border-radius: 999px;
	vertical-align: middle;
}

.badge-turned-in {
	background-color: #e6f4ea;
	color: #137333;
}

.badge-late {
	background-color: #fce8e6;
	color: #c5221f;
}

.badge-missing {
	background-color: #fce8e6;
	color: #b3261e;
}

.badge-pending {
	background-color: #f1f3f4;
	color: #5f6368;
}

.badge-graded {
	background-color: #e8f0fe;
	color: #0b57d0;
}

.sub-summary-bar {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 8px;
	margin-bottom: 10px;
}

.sub-summary-pills {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	flex-wrap: wrap;
}

.reply-list {
	margin-top: 10px;
	margin-left: 22px;
	padding-left: 12px;
	border-left: 2px solid #d3e3fd;
	display: flex;
	flex-direction: column;
	gap: 8px;
}

.reply-item {
	background-color: #f8f9fa;
	border: 1px solid #e0e3e7;
	border-radius: 10px;
	padding: 8px 12px;
}

.reply-indicator {
	display: none;
	align-items: center;
	justify-content: space-between;
	background-color: #e8f0fe;
	color: #0b57d0;
	font-size: 12px;
	font-weight: 600;
	padding: 6px 12px;
	border-radius: 10px;
	margin-bottom: 8px;
}

.comment-clickable {
	cursor: pointer;
	border-radius: 6px;
	padding: 2px 4px;
	transition: background-color 0.15s ease;
}

.comment-clickable:hover {
	background-color: #f0f4f9;
}

.reaction-bar {
	display: flex;
	align-items: center;
	gap: 6px;
	margin-top: 8px;
}

.react-btn {
	display: inline-flex;
	align-items: center;
	gap: 4px;
	border: 1px solid #dadce0;
	background-color: #ffffff;
	color: #444746;
	border-radius: 999px;
	padding: 3px 10px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	transition: background-color 0.15s ease, border-color 0.15s ease;
}

.react-btn:hover {
	background-color: #f0f4f9;
}

.react-btn.active-love {
	background-color: #fce8e6;
	border-color: #f28b82;
	color: #c5221f;
}

.react-btn.active-haha {
	background-color: #fef7e0;
	border-color: #fdd663;
	color: #b06000;
}

.profile-wrap {
	gap: 10px;
}

.notif-wrap {
	position: relative;
	display: inline-flex;
	align-items: center;
	flex-shrink: 0;
}

.notif-btn {
	position: relative;
	width: 38px;
	height: 38px;
	border-radius: 50%;
	border: none;
	background: transparent;
	color: #444746;
	font-size: 18px;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
}

.notif-btn:hover {
	background-color: #f0f4f9;
}

.notif-badge {
	position: absolute;
	top: 2px;
	right: 2px;
	min-width: 17px;
	height: 17px;
	border-radius: 999px;
	background-color: #b3261e;
	color: #ffffff;
	font-size: 10px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 0 4px;
}

.notif-dropdown {
	display: none;
	position: fixed;
	right: 20px;
	top: 58px;
	width: 340px;
	max-height: 420px;
	overflow-y: auto;
	background-color: #ffffff;
	border: 1px solid #dadce0;
	border-radius: 14px;
	box-shadow: 0 10px 28px rgba(0, 0, 0, 0.18);
	z-index: 95;
	padding: 8px 0;
}

.notif-dropdown.open {
	display: block;
}

.notif-head {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 8px 14px;
	border-bottom: 1px solid #e0e3e7;
	font-size: 13px;
	font-weight: 600;
}

.notif-item-btn {
	width: 100%;
	border: none;
	background: transparent;
	text-align: left;
	padding: 10px 14px;
	cursor: pointer;
	border-bottom: 1px solid #f1f3f4;
	display: block;
}

.notif-item-btn.unread {
	background-color: #e8f0fe;
}

.notif-item-btn:hover {
	background-color: #f0f4f9;
}

.notif-highlight {
	outline: 2px solid #0b57d0;
	background-color: #e8f0fe !important;
	transition: background-color 0.6s ease, outline-color 0.6s ease;
}
/* Modern Create Assignment Card */
.assign-card {
	padding: 0;
	border: 1px solid #dbe2ea;
	border-radius: 18px;
	background-color: #ffffff;
	box-shadow: 0 10px 28px rgba(15, 23, 42, 0.08);
	overflow: hidden;
}

.assign-card-accent {
	height: 4px;
	background: linear-gradient(90deg, #0b57d0 0%, #0f9d58 100%);
}

.assign-card-head {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 16px 22px;
	border-bottom: 1px solid #edf0f3;
}

.assign-head-left {
	display: flex;
	align-items: center;
	gap: 12px;
}

.assign-head-icon {
	width: 38px;
	height: 38px;
	border-radius: 12px;
	background-color: #e8f0fe;
	color: #0b57d0;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.assign-head-icon svg {
	width: 20px;
	height: 20px;
	stroke: currentColor;
	fill: none;
	stroke-width: 2;
	stroke-linecap: round;
	stroke-linejoin: round;
}

.assign-card-head h3 {
	margin: 0;
	font-size: 17px;
	font-weight: 600;
	color: #1f1f1f;
}

.assign-card-head p {
	margin: 2px 0 0 0;
	font-size: 12px;
	color: #5f6368;
}

.assign-card-body {
	padding: 20px 22px 18px;
}

.assign-field {
	margin-bottom: 16px;
}

.assign-field label.field-lbl {
	display: block;
	font-size: 12.5px;
	font-weight: 600;
	color: #3c4043;
	margin-bottom: 6px;
}

.assign-card input[type="text"], .assign-card input[type="number"],
	.assign-card input[type="datetime-local"], .assign-card textarea {
	width: 100%;
	margin: 0;
	padding: 10px 13px;
	border: 1.5px solid #e0e3e7;
	border-radius: 11px;
	background-color: #f8fafc;
	color: #1f1f1f;
	font-size: 13.5px;
	font-family: inherit;
	outline: none;
	transition: background-color 0.15s ease, border-color 0.15s ease,
		box-shadow 0.15s ease;
}

.assign-card textarea {
	resize: vertical;
	min-height: 82px;
	line-height: 1.5;
}

.assign-card input[type="text"]:focus, .assign-card input[type="number"]:focus,
	.assign-card input[type="datetime-local"]:focus, .assign-card textarea:focus
	{
	background-color: #ffffff;
	border-color: #0b57d0;
	box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.12);
}

.assign-grid-2 {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 14px;
}

@media ( max-width : 600px) {
	.assign-grid-2 {
		grid-template-columns: 1fr;
	}
}

.assign-mode-box {
	border: 1px solid #e0e3e7;
	border-radius: 13px;
	padding: 14px;
	background-color: #f8fafc;
	margin-bottom: 18px;
}

.assign-mode-pills {
	display: flex;
	gap: 8px;
	flex-wrap: wrap;
}

.assign-mode-pill {
	position: relative;
	cursor: pointer;
	margin: 0;
}

.assign-mode-pill input[type="radio"] {
	position: absolute;
	opacity: 0;
	width: 0;
	height: 0;
	margin: 0;
}

.assign-mode-pill span {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 7px 14px;
	border-radius: 999px;
	border: 1px solid #dadce0;
	background-color: #ffffff;
	color: #444746;
	font-size: 12.5px;
	font-weight: 600;
	transition: all 0.15s ease;
}

.assign-mode-pill:hover span {
	background-color: #f0f4f9;
}

.assign-mode-pill input[type="radio"]:checked+span {
	background-color: #e8f0fe;
	border-color: #0b57d0;
	color: #0b57d0;
}

.assign-student-list {
	max-height: 170px;
	overflow-y: auto;
	display: flex;
	flex-direction: column;
	gap: 6px;
	margin-top: 8px;
}

.assign-student-row {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 7px 10px;
	border-radius: 9px;
	background-color: #ffffff;
	border: 1px solid #e5e7eb;
	font-size: 13px;
	cursor: pointer;
	transition: border-color 0.14s ease, background-color 0.14s ease;
}

.assign-student-row:hover {
	border-color: #c2d7fa;
	background-color: #f5f9ff;
}

.assign-card-footer {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 10px;
	padding: 14px 22px;
	border-top: 1px solid #edf0f3;
	background-color: #fafbfc;
}
.assign-field-err {
            display: none;
            color: #b3261e;
            font-size: 12px;
            font-weight: 500;
            margin-top: 5px;
        }
        .assign-input-error {
            border-color: #b3261e !important;
            background-color: #fff8f8 !important;
        }
        .assign-server-err {
            background-color: #fce8e6;
            color: #b3261e;
            border: 1px solid #f6aea9;
            border-radius: 10px;
            padding: 10px 12px;
            font-size: 13px;
            margin-bottom: 14px;
        }
</style>
</head>
<body>
	<header class="topbar">
		<div class="top-left">
			<button type="button" class="icon-btn" onclick="toggleSidebar()"
				title="Main menu">&#9776;</button>
			<a href="${pageContext.request.contextPath}/classroom"
				class="brand-link"> <span class="brand-icon" aria-hidden="true">
					<svg viewBox="0 0 24 24">
	                    <path d="M22 10L12 5 2 10l10 5 10-5z" />
	                    <path d="M6 12v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5" />
	                </svg>
			</span> <span>Classroom</span>
			</a> <span style="color: #5f6368;">&rsaquo;</span> <span
				class="crumb-title">${classroom.className}</span>
		</div>

		<div class="nav-tabs">
			<a
				href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=stream"
				class="${activeTab == 'stream' ? 'active' : ''}">Stream</a> <a
				href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=classwork"
				class="${activeTab == 'classwork' ? 'active' : ''}">Classwork</a> <a
				href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=people"
				class="${activeTab == 'people' ? 'active' : ''}">People</a>
			<c:if test="${isTeacher}">
				<a
					href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=grades"
					class="${activeTab == 'grades' ? 'active' : ''}">Grades</a>
			</c:if>
		</div>

		<c:if test="${not empty currentUser}">
			<div class="profile-wrap">
				<div class="notif-wrap" onclick="event.stopPropagation()">
					<button type="button" class="notif-btn"
						onclick="toggleNotifDropdown(event)" title="Notifications"
						aria-label="Notifications">
						&#128276;
						<c:if test="${unreadNotificationCount > 0}">
							<span class="notif-badge">${unreadNotificationCount}</span>
						</c:if>
					</button>
					<div id="notifDropdown" class="notif-dropdown">
						<div class="notif-head">
							<span>Notifications</span>
							<c:if test="${not empty notifications}">
								<div
									style="display: inline-flex; align-items: center; gap: 10px;">
									<c:if test="${unreadNotificationCount > 0}">
										<form
											action="${pageContext.request.contextPath}/classroom/notifications/read-all"
											method="post" style="margin: 0;">
											<input type="hidden" name="redirectUrl"
												value="/classroom/${classroom.id}?tab=${activeTab}" />
											<button type="submit"
												style="border: none; background: transparent; color: #0b57d0; font-size: 11px; font-weight: 600; cursor: pointer; width: auto; margin: 0; padding: 0;">
												Mark all read</button>
										</form>
									</c:if>
									<form
										action="${pageContext.request.contextPath}/classroom/notifications/delete-all"
										method="post" style="margin: 0;">
										<input type="hidden" name="redirectUrl"
											value="/classroom/${classroom.id}?tab=${activeTab}" />
										<button type="submit"
											style="border: none; background: transparent; color: #b3261e; font-size: 11px; font-weight: 600; cursor: pointer; width: auto; margin: 0; padding: 0;">
											Delete</button>
									</form>
								</div>
							</c:if>
						</div>
						<c:choose>
							<c:when test="${empty notifications}">
								<div class="meta" style="padding: 16px; text-align: center;">No
									notifications yet.</div>
							</c:when>
							<c:otherwise>
								<c:forEach var="n" items="${notifications}">
									<form
										action="${pageContext.request.contextPath}/classroom/notifications/${n.id}/read"
										method="post" style="margin: 0;">
										<input type="hidden" name="redirectUrl" value="${n.linkUrl}" />
										<button type="submit"
											class="notif-item-btn ${!n.read ? 'unread' : ''}">
											<div
												style="font-size:12px; color:#1f1f1f; font-weight:${!n.read ? '600' : '400'};">
												<c:out value="${n.message}" />
											</div>
											<div class="meta" style="font-size: 11px; margin-top: 2px;">${n.formattedCreatedAt}</div>
										</button>
									</form>
								</c:forEach>
							</c:otherwise>
						</c:choose>
					</div>
				</div>

				<span class="avatar-circle-btn"
					title="${currentUser.fullName} (${currentUser.email})"
					aria-label="Account profile"> ${not empty currentUser.fullName ? fn:substring(currentUser.fullName, 0, 1) : 'U'}
				</span>
			</div>
		</c:if>
	</header>

	<div class="shell">
		<jsp:include page="sidebar.jsp" />

		<main class="main-area">
			<%-- 1. STREAM TAB --%>
			<c:if test="${activeTab == 'stream'}">
				<div class="class-hero">
					<h1>${classroom.className}</h1>
					<p>${classroom.subject}&bull; ${classroom.teacherName}</p>
				</div>

				<div class="stream-layout">
					<div class="left-stack">
						<c:if test="${isTeacher}">
							<div class="code-box">
								<h4>Class code</h4>
								<div class="code-value">${classroom.classCode}</div>
							</div>
						</c:if>

						<aside class="upcoming-box">
							<h4>Upcoming</h4>
							<p>No work due soon</p>
							<a
								href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=classwork">View
								all</a>
							<div style="clear: both;"></div>
						</aside>
					</div>

					<div>
						<button type="button" class="new-ann-btn"
							onclick="toggleComposer()">
							<svg class="btn-svg-icon" viewBox="0 0 24 24" aria-hidden="true">
	                            <path d="M12 20h9" />
	                            <path
									d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z" />
	                        </svg>
							<span>New announcement</span>
						</button>

						<div id="annComposer" class="panel-card ann-composer">
							<form
								action="${pageContext.request.contextPath}/classroom/${classroom.id}/posts"
								method="post" style="margin: 0;">
								<textarea name="message" rows="3"
									placeholder="Announce something to your class..." required></textarea>
								<button type="submit" class="btn-blue">Post</button>
							</form>
						</div>

						<c:forEach var="p" items="${posts}">
							<c:set var="postCommentCount" value="0" />
							<c:forEach var="c" items="${comments}">
								<c:if test="${c.targetType == 'POST' && c.targetId == p.id}">
									<c:set var="postCommentCount" value="${postCommentCount + 1}" />
								</c:if>
							</c:forEach>

							<article id="post-${p.id}" class="panel-card">
								<div class="ann-header">
									<div class="ann-author-wrap">
										<div class="ann-avatar">${not empty p.authorName ? fn:substring(p.authorName, 0, 1) : 'U'}
										</div>
										<div>
											<div style="font-size: 13px; font-weight: 600;">${p.authorName}</div>
											<div class="meta">${p.createdAt}</div>
										</div>
									</div>
									<c:if test="${isTeacher}">
										<form
											action="${pageContext.request.contextPath}/classroom/${classroom.id}/posts/${p.id}/delete"
											method="post" style="margin: 0;">
											<button type="submit" class="btn-delete">Delete</button>
										</form>
									</c:if>
								</div>
								<p class="ann-text">${p.message}</p>

								<div class="comment-trigger-bar">
									<button type="button" class="comment-trigger-btn"
										onclick="openCommentsModal('POST', '${p.id}', 'stream')">
										<span>&#128172;</span> <span>${postCommentCount > 0 ? postCommentCount : ''}
											${postCommentCount > 0 ? (postCommentCount == 1 ? 'class comment' : 'class comments') : 'Add class comment...'}</span>
									</button>
								</div>
							</article>
						</c:forEach>
					</div>
				</div>
			</c:if>

			<%-- 2. CLASSWORK TAB --%>
			<c:if test="${activeTab == 'classwork'}">
				<div class="cw-container">
					<div class="cw-top-bar">
					<c:if test="${not empty deleteAssignErrorMsg}">
	                    <div class="assign-server-err"><c:out value="${deleteAssignErrorMsg}"/></div>
	                </c:if>
						<div>
							<c:if test="${isTeacher}">
								<button type="button" class="create-pill-btn"
									onclick="toggleCreateForm()">
									<svg class="btn-svg-icon" viewBox="0 0 24 24"
										aria-hidden="true">
	                                    <line x1="12" y1="5" x2="12"
											y2="19" />
	                                    <line x1="5" y1="12" x2="19"
											y2="12" />
	                                </svg>
									<span>Create</span>
								</button>
							</c:if>
						</div>
						<button type="button" class="collapse-link"
							onclick="toggleTopicList()">
							<svg class="btn-svg-icon" viewBox="0 0 24 24" aria-hidden="true">
	                            <polyline points="7 15 12 20 17 15" />
	                            <polyline points="7 9 12 4 17 9" />
	                        </svg>
							<span>Collapse all</span>
						</button>
					</div>

					<c:if test="${isTeacher}">
	                    <div id="createAssignmentBox" class="assign-card cw-form-box ${not empty assignErrorMsg ? 'open' : ''}">
	                        <div class="assign-card-accent"></div>
	                        <div class="assign-card-head">
	                            <div class="assign-head-left">
	                                <span class="assign-head-icon" aria-hidden="true">
	                                    <svg viewBox="0 0 24 24">
	                                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
	                                        <polyline points="14 2 14 8 20 8"/>
	                                        <line x1="16" y1="13" x2="8" y2="13"/>
	                                        <line x1="16" y1="17" x2="8" y2="17"/>
	                                    </svg>
	                                </span>
	                                <div>
	                                    <h3>New Assignment</h3>
	                                    <p>Set instructions, points, due date, and target students</p>
	                                </div>
	                            </div>
	                            <button type="button" class="icon-btn" onclick="toggleCreateForm()" title="Close" aria-label="Close">&times;</button>
	                        </div>

	                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/assignments"
	                              method="post" style="margin:0;" novalidate
	                              onsubmit="return validateCreateAssignmentForm()">
	                            <div class="assign-card-body">
	                                <c:if test="${not empty assignErrorMsg}">
	                                    <div class="assign-server-err"><c:out value="${assignErrorMsg}"/></div>
	                                </c:if>

	                                <div class="assign-field">
	                                    <label class="field-lbl" for="createAssignTitle">Title <span style="color:#b3261e;">*</span></label>
	                                    <input type="text" id="createAssignTitle" name="title"
	                                           maxlength="150"
	                                           placeholder="e.g. Week 3 Homework - Spring MVC"
	                                           oninput="clearAssignFieldError('createAssignTitle', 'errAssignTitle')" />
	                                    <span id="errAssignTitle" class="assign-field-err"></span>
	                                </div>

	                                <div class="assign-field">
	                                    <label class="field-lbl" for="createAssignDesc">Instructions (optional)</label>
	                                    <textarea id="createAssignDesc" name="description" rows="3"
	                                              maxlength="2000"
	                                              placeholder="Add clear instructions, grading criteria, or helpful notes..."></textarea>
	                                </div>

	                                <div class="assign-grid-2">
	                                    <div class="assign-field">
	                                        <label class="field-lbl" for="createAssignMarks">Points (Total Marks) <span style="color:#b3261e;">*</span></label>
	                                        <input type="number" id="createAssignMarks" name="totalMarks" value="100" min="1" max="1000"
	                                               oninput="clearAssignFieldError('createAssignMarks', 'errAssignMarks')" />
	                                        <span id="errAssignMarks" class="assign-field-err"></span>
	                                    </div>
	                                    <div class="assign-field">
	                                        <label class="field-lbl" for="createAssignDue">Due Date</label>
	                                        <input type="datetime-local" id="createAssignDue" name="dueDateStr"
	                                               oninput="clearAssignFieldError('createAssignDue', 'errAssignDue')" />
	                                        <span id="errAssignDue" class="assign-field-err"></span>
	                                    </div>
	                                </div>

	                                <%-- Assign Mode Selector --%>
	                                <div class="assign-mode-box">
	                                    <label class="field-lbl" style="margin-bottom:8px;">Assign to</label>

	                                    <div class="assign-mode-pills">
	                                        <label class="assign-mode-pill">
	                                            <input type="radio" name="assignMode" value="ALL" checked onchange="onAssignModeChange()" />
	                                            <span>All students</span>
	                                        </label>
	                                        <label class="assign-mode-pill">
	                                            <input type="radio" name="assignMode" value="SKIP" onchange="onAssignModeChange()" />
	                                            <span>Skip selected</span>
	                                        </label>
	                                        <label class="assign-mode-pill">
	                                            <input type="radio" name="assignMode" value="ONLY" onchange="onAssignModeChange()" />
	                                            <span>Only selected</span>
	                                        </label>
	                                    </div>

	                                    <c:if test="${not empty students}">
	                                        <div id="studentPickerBox" style="display:none; border-top:1px solid #e0e3e7; margin-top:12px; padding-top:10px;">
	                                            <div id="studentPickerHint" class="meta" style="font-weight:600; color:#0b57d0;"></div>
	                                            <div class="assign-student-list">
	                                                <c:forEach var="st" items="${students}">
	                                                    <label class="assign-student-row">
	                                                        <input type="checkbox" class="student-assign-cb" name="assignedStudentIds"
	                                                               value="${st.student.id}" style="width:auto; margin:0;" />
	                                                        <span class="person-avatar" style="width:26px; height:26px; font-size:11px; background-color:#1e8e3e;">
	                                                            ${not empty st.student.fullName ? fn:substring(st.student.fullName, 0, 1) : 'S'}
	                                                        </span>
	                                                        <span style="font-weight:500; color:#1f1f1f;"><c:out value="${st.student.fullName}"/></span>
	                                                        <span class="meta">(<c:out value="${st.student.email}"/>)</span>
	                                                    </label>
	                                                </c:forEach>
	                                            </div>
	                                        </div>
	                                    </c:if>

	                                    <div id="assignSelectError" style="display:none; color:#b3261e; font-size:12px; margin-top:8px; font-weight:500;"></div>
	                                </div>
	                            </div>

	                            <div class="assign-card-footer">
	                                <button type="button" class="btn-text-cancel" onclick="toggleCreateForm()">Cancel</button>
	                                <button type="submit" class="btn-blue" style="padding:9px 24px;">Assign</button>
	                            </div>
	                        </form>
	                    </div>
	                </c:if>

					<div class="topic-heading">
						<span>No topic</span> <span
							style="font-size: 14px; color: #5f6368; cursor: pointer;"
							onclick="toggleTopicList()">&#8963;</span>
					</div>

					<div id="topicItems">
						<c:choose>
							<c:when test="${empty assignments}">
								<p class="meta" style="padding: 14px 8px;">No assignments in
									this class yet.</p>
							</c:when>
							<c:otherwise>
								<c:forEach var="a" items="${assignments}">
									<c:set var="mySub" value="${null}" />
									<c:forEach var="s" items="${submissions}">
										<c:if
											test="${s.assignmentId == a.id && currentUser != null && ((s.studentId != null && s.studentId == currentUser.id) || (s.studentId == null && s.studentName != null && s.studentName == currentUser.fullName))}">
											<c:set var="mySub" value="${s}" />
										</c:if>
									</c:forEach>

									<c:set var="assignCommentCount" value="0" />
									<c:forEach var="c" items="${comments}">
										<c:if
											test="${c.targetType == 'ASSIGNMENT' && c.targetId == a.id}">
											<c:set var="assignCommentCount"
												value="${assignCommentCount + 1}" />
										</c:if>
									</c:forEach>

									<c:choose>
										<c:when test="${!isTeacher}">
											<div id="assignment-${a.id}" class="cw-row clickable-assign"
												onclick="openSubmitModal('${a.id}', '<c:out value="${fn:escapeXml(a.title)}"/>', '<c:out value="${fn:escapeXml(a.description)}"/>', ${mySub != null}, ${mySub != null && mySub.status == 'GRADED'})">
										</c:when>
										<c:otherwise>
											<div id="assignment-${a.id}" class="cw-row clickable-assign"
												onclick="toggleTeacherSubmissions('${a.id}')"
												title="Click to view student submissions">
										</c:otherwise>
									</c:choose>
									<div class="cw-row-left">
										<span class="cw-doc-icon">&#128203;</span>
										<div>
											<div class="cw-row-title">
												<c:out value="${a.title}" />
											</div>
											<c:if test="${not empty a.description}">
												<div class="cw-row-sub">
													<c:out value="${a.description}" />
												</div>
											</c:if>
											<c:if test="${isTeacher}">
												<div class="cw-row-sub" style="color: #0b57d0;">
													<c:choose>
														<c:when test="${a.assignedToAll}">
	                                                                    Assigned to: All students
	                                                                </c:when>
														<c:otherwise>
	                                                                    Assigned to: ${fn:length(a.assignedStudentNames)} student(s) (<c:out
																value="${a.assignedStudentNamesText}" />)
	                                                                </c:otherwise>
													</c:choose>
												</div>
											</c:if>
										</div>
									</div>
									<div class="cw-row-right">
										<c:choose>
											<c:when test="${!isTeacher && mySub != null && mySub.late}">
												<span class="status-badge badge-late">Turned in
													(Late)</span>
											</c:when>
											<c:when test="${!isTeacher && mySub != null}">
												<span class="status-badge badge-turned-in">Turned in</span>
											</c:when>
											<c:when test="${!isTeacher && mySub == null && a.pastDue}">
												<span class="status-badge badge-missing">Missing —
													Click to Turn in</span>
											</c:when>
											<c:when test="${!isTeacher && mySub == null}">
												<span style="color: #0b57d0; font-weight: 600;">Click
													to Turn in</span>
											</c:when>
											<c:otherwise>
												<a
													href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=grades"
													onclick="event.stopPropagation()"
													style="color: #0b57d0; font-weight: 600; text-decoration: none;">
													Grade (${a.totalMarks} pts) </a>
											</c:otherwise>
										</c:choose>
										<c:if test="${isTeacher}">
											<button type="button" class="btn-delete"
												style="color: #0b57d0;" data-id="${a.id}"
												data-title="<c:out value='${a.title}'/>"
												data-desc="<c:out value='${a.description}'/>"
												data-marks="${a.totalMarks}" data-due="${a.dueDateForInput}"
												data-all="${a.assignedToAll}"
												data-student-ids="${a.assignedStudentIdsCsv}"
												onclick="event.stopPropagation(); openEditAssignmentModal(this)">
												Edit</button>
											<form
												action="${pageContext.request.contextPath}/classroom/${classroom.id}/assignments/${a.id}/delete"
												method="post" style="display: inline; margin: 0 6px;"
												onclick="event.stopPropagation()">
												<button type="submit" class="btn-delete">Delete</button>
											</form>
											<span id="subArrow-${a.id}"
												style="font-size: 14px; color: #5f6368;">&#9662;</span>
										</c:if>
										<c:if test="${!isTeacher}">
											<span>&#8942;</span>
										</c:if>
									</div>
					</div>

					<div style="padding: 4px 12px 10px;">
						<button type="button" class="comment-trigger-btn"
							onclick="openCommentsModal('ASSIGNMENT', '${a.id}', 'classwork')">
							<span>&#128172;</span> <span>${assignCommentCount > 0 ? assignCommentCount : ''}
								${assignCommentCount > 0 ? (assignCommentCount == 1 ? 'class comment' : 'class comments') : 'Add class comment...'}</span>
						</button>
					</div>

					<%-- TEACHER: Student Submissions & Status List (Click assignment row to expand) --%>
					<c:if test="${isTeacher}">
						<c:set var="turnedInCount" value="0" />
						<c:set var="lateCount" value="0" />
						<c:set var="notTurnedInCount" value="0" />

						<c:forEach var="st" items="${students}">
							<c:set var="stAssigned" value="${a.assignedToAll}" />
							<c:if test="${!stAssigned}">
								<c:forEach var="aid" items="${a.assignedStudentIds}">
									<c:if test="${aid == st.student.id}">
										<c:set var="stAssigned" value="${true}" />
									</c:if>
								</c:forEach>
							</c:if>
							<c:if test="${stAssigned}">
								<c:set var="stSub" value="${null}" />
								<c:forEach var="s" items="${submissions}">
									<c:if
										test="${s.assignmentId == a.id && ((s.studentId != null && s.studentId == st.student.id) || (s.studentId == null && s.studentName != null && s.studentName == st.student.fullName))}">
										<c:set var="stSub" value="${s}" />
									</c:if>
								</c:forEach>
								<c:choose>
									<c:when test="${stSub != null}">
										<c:set var="turnedInCount" value="${turnedInCount + 1}" />
										<c:if test="${stSub.late}">
											<c:set var="lateCount" value="${lateCount + 1}" />
										</c:if>
									</c:when>
									<c:otherwise>
										<c:set var="notTurnedInCount" value="${notTurnedInCount + 1}" />
									</c:otherwise>
								</c:choose>
							</c:if>
						</c:forEach>

						<div id="teacherSubBox-${a.id}"
							class="panel-card teacher-sub-panel">
							<div class="sub-summary-bar">
								<div style="font-size: 12px; font-weight: 600; color: #1f1f1f;">
									Student Submissions</div>
								<div class="sub-summary-pills">
									<span class="status-badge badge-turned-in">Turned in:
										${turnedInCount}</span>
									<c:if test="${lateCount > 0}">
										<span class="status-badge badge-late">Late:
											${lateCount}</span>
									</c:if>
									<span
										class="status-badge ${a.pastDue && notTurnedInCount > 0 ? 'badge-missing' : 'badge-pending'}">
										${a.pastDue ? 'Missing' : 'Not turned in'}:
										${notTurnedInCount} </span>
									<c:if test="${turnedInCount > 0}">
										<form
											action="${pageContext.request.contextPath}/classroom/${classroom.id}/assignments/${a.id}/auto-grade"
											method="post" style="margin: 0; display: inline;">
											<button type="submit" class="btn-blue"
												style="padding: 4px 12px; font-size: 11px;"
												title="On-time: 20 marks, Late: 10 marks">Auto
												Grade (20 / 10)</button>
										</form>
									</c:if>
								</div>
							</div>

							<c:set var="hasAssignedStudent" value="${false}" />
							<c:forEach var="st" items="${students}">
								<c:set var="stAssigned" value="${a.assignedToAll}" />
								<c:if test="${!stAssigned}">
									<c:forEach var="aid" items="${a.assignedStudentIds}">
										<c:if test="${aid == st.student.id}">
											<c:set var="stAssigned" value="${true}" />
										</c:if>
									</c:forEach>
								</c:if>

								<c:if test="${stAssigned}">
									<c:set var="hasAssignedStudent" value="${true}" />
									<c:set var="s" value="${null}" />
									<c:forEach var="subItem" items="${submissions}">
										<c:if
											test="${subItem.assignmentId == a.id && ((subItem.studentId != null && subItem.studentId == st.student.id) || (subItem.studentId == null && subItem.studentName != null && subItem.studentName == st.student.fullName))}">
											<c:set var="s" value="${subItem}" />
										</c:if>
									</c:forEach>

									<c:choose>
										<c:when test="${s != null}">
											<div
												style="background:#ffffff; border:1px solid ${s.late ? '#f2b8b5' : '#dadce0'}; border-radius:8px; padding:10px 12px; margin-bottom:8px; font-size:12px;">
												<div
													style="display: flex; justify-content: space-between; align-items: center; gap: 10px; flex-wrap: wrap;">
													<div
														style="display: flex; align-items: center; gap: 6px; flex-wrap: wrap;">
														<strong><c:out value="${st.student.fullName}" /></strong>
														<c:choose>
															<c:when test="${s.status == 'GRADED'}">
																<span class="status-badge badge-graded">Graded:
																	${s.marksGiven} / ${a.totalMarks}</span>
															</c:when>
															<c:when test="${s.marksGiven != null}">
																<span class="status-badge badge-turned-in">Auto:
																	${s.marksGiven} / ${a.totalMarks}</span>
															</c:when>
															<c:otherwise>
																<span class="status-badge badge-turned-in">Turned
																	in</span>
															</c:otherwise>
														</c:choose>
														<c:if test="${s.late}">
															<span class="status-badge badge-late">Late</span>
														</c:if>
														<c:if test="${not empty s.formattedSubmittedAt}">
															<span class="meta">(${s.formattedSubmittedAt})</span>
														</c:if>
													</div>
													<form
														action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/grade"
														method="post"
														style="display: inline-flex; align-items: center; gap: 6px; margin: 0;">
														<input type="hidden" name="tab" value="classwork" /> <input
															type="number" name="marksGiven" value="${s.marksGiven}"
															min="0" max="${a.totalMarks}" placeholder="Pts"
															class="grade-input" required /> <span
															class="grade-score-green">/ ${a.totalMarks}</span>
														<button type="submit" class="btn-blue"
															style="padding: 4px 12px; font-size: 11px;">Give
															Marks</button>
													</form>
												</div>

												<c:if test="${not empty s.answerText}">
													<div
														style="margin-top: 6px; color: #1f1f1f; white-space: pre-line;">
														<c:out value="${s.answerText}" />
													</div>
												</c:if>

												<c:if test="${not empty s.attachments}">
													<div
														style="margin-top: 8px; display: flex; flex-direction: column; gap: 6px;">
														<c:forEach var="att" items="${s.attachments}">
															<div
																style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; background: #f8f9fa; padding: 6px 8px; border-radius: 6px; border: 1px solid #e0e3e7;">
																<c:if test="${att.image}">
																	<a
																		href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/files/${att.id}?inline=true"
																		target="_blank" title="Open full image"> <img
																		src="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/files/${att.id}?inline=true"
																		alt="<c:out value='${att.fileName}'/>"
																		style="width: 48px; height: 48px; object-fit: cover; border-radius: 6px; border: 1px solid #dadce0;" />
																	</a>
																</c:if>
																<div>
																	<a
																		href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/files/${att.id}?inline=true"
																		target="_blank"
																		style="color: #0b57d0; font-weight: 600; text-decoration: none;">
																		${att.image ? '&#128444;' : '&#128196;'} <c:out
																			value="${att.fileName}" />
																	</a> &nbsp;|&nbsp; <a
																		href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/files/${att.id}"
																		style="color: #5f6368;">Download</a>
																</div>
															</div>
														</c:forEach>
													</div>
												</c:if>

												<c:if
													test="${empty s.attachments && not empty s.attachmentPath}">
													<div style="margin-top: 6px;">
														File: <a
															href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/file?inline=true"
															target="_blank" style="color: #0b57d0; font-weight: 600;">
															<c:out
																value="${not empty s.attachmentName ? s.attachmentName : 'Open file'}" />
														</a> &nbsp;|&nbsp; <a
															href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${s.id}/file"
															style="color: #444746;">Download</a>
													</div>
												</c:if>
											</div>
										</c:when>
										<c:otherwise>
											<div
												style="background: #ffffff; border: 1px dashed #dadce0; border-radius: 8px; padding: 8px 12px; margin-bottom: 6px; font-size: 12px; display: flex; justify-content: space-between; align-items: center; gap: 8px;">
												<div>
													<strong><c:out value="${st.student.fullName}" /></strong>
													<c:if test="${not empty st.student.email}">
														<span class="meta"> (<c:out
																value="${st.student.email}" />)
														</span>
													</c:if>
												</div>
												<c:choose>
													<c:when test="${a.pastDue}">
														<span class="status-badge badge-missing">Missing</span>
													</c:when>
													<c:otherwise>
														<span class="status-badge badge-pending">Not turned
															in</span>
													</c:otherwise>
												</c:choose>
											</div>
										</c:otherwise>
									</c:choose>
								</c:if>
							</c:forEach>

							<c:if test="${!hasAssignedStudent}">
								<div class="meta">No students assigned to this assignment
									yet.</div>
							</c:if>
						</div>
					</c:if>

					<%-- STUDENT: My Submission Card --%>
					<c:if test="${!isTeacher && mySub != null}">
						<div class="panel-card" style="margin-top: 4px;">
							<div style="font-size: 12px;">
								<div
									style="display: flex; justify-content: space-between; align-items: center; gap: 10px; flex-wrap: wrap;">
									<div>
										<strong style="color: #137333;">Turned in</strong>
										(${mySub.status})
										<c:if test="${mySub.marksGiven != null}">
													        &bull; <strong style="color: #137333;">
												${mySub.status == 'GRADED' ? 'Score' : 'Auto Score'}:
												${mySub.marksGiven} / ${a.totalMarks} </strong>
										</c:if>
									</div>

									<c:choose>
										<c:when test="${mySub.status != 'GRADED'}">
											<form
												action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/unsubmit"
												method="post" style="margin: 0;">
												<input type="hidden" name="assignmentId" value="${a.id}" />
												<button type="submit" class="btn-delete"
													style="border: 1px solid #dadce0; background: #ffffff; padding: 5px 14px; border-radius: 999px;">
													Unsubmit</button>
											</form>
										</c:when>
										<c:otherwise>
											<span
												style="color: #0b57d0; font-weight: 600; font-size: 12px;">Graded
												by teacher</span>
										</c:otherwise>
									</c:choose>
								</div>

								<c:if test="${not empty mySub.answerText}">
									<div
										style="margin-top: 8px; color: #1f1f1f; background: #f8f9fa; padding: 8px 10px; border-radius: 8px; white-space: pre-line;">
										<c:out value="${mySub.answerText}" />
									</div>
								</c:if>

								<c:if test="${not empty mySub.attachments}">
									<div
										style="margin-top: 8px; display: flex; flex-direction: column; gap: 6px;">
										<c:forEach var="att" items="${mySub.attachments}">
											<div
												style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; background: #f8f9fa; padding: 6px 10px; border-radius: 8px; border: 1px solid #e0e3e7;">
												<c:if test="${att.image}">
													<a
														href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/files/${att.id}?inline=true"
														target="_blank"> <img
														src="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/files/${att.id}?inline=true"
														alt="<c:out value='${att.fileName}'/>"
														style="width: 46px; height: 46px; object-fit: cover; border-radius: 6px; border: 1px solid #dadce0;" />
													</a>
												</c:if>
												<div>
													<a
														href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/files/${att.id}?inline=true"
														target="_blank"
														style="color: #0b57d0; font-weight: 600; text-decoration: none;">
														${att.image ? '&#128444;' : '&#128196;'} <c:out
															value="${att.fileName}" />
													</a> &nbsp;|&nbsp; <a
														href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/files/${att.id}"
														style="color: #444746;">Download</a>
												</div>
											</div>
										</c:forEach>
									</div>
								</c:if>

								<c:if
									test="${empty mySub.attachments && not empty mySub.attachmentPath}">
									<div style="margin-top: 6px;">
										File: <a
											href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/file?inline=true"
											target="_blank" style="color: #0b57d0; font-weight: 600;">
											<c:out
												value="${not empty mySub.attachmentName ? mySub.attachmentName : 'Open file'}" />
										</a> &nbsp;|&nbsp; <a
											href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${mySub.id}/file"
											style="color: #444746;">Download</a>
									</div>
								</c:if>
							</div>
						</div>
					</c:if>
					</c:forEach>
					</c:otherwise>
					</c:choose>
				</div>
	</div>

	<%-- EDIT ASSIGNMENT MODAL (Teacher) --%>
	<c:if test="${isTeacher}">
		<div id="editAssignModal" class="submit-backdrop"
			onclick="if(event.target === this) closeEditAssignmentModal()">
			<div class="submit-modal">
				<div class="submit-modal-head">
					<h3>Edit Assignment</h3>
					<button type="button" class="icon-btn"
						onclick="closeEditAssignmentModal()">&times;</button>
				</div>

				<form id="editAssignForm" action="" method="post" style="margin: 0;"
					onsubmit="return validateEditAssignSelection()">
					<label class="meta">Title:</label> <input type="text"
						id="editAssignTitle" name="title" placeholder="Title" required />

					<label class="meta">Instructions (optional):</label>
					<textarea id="editAssignDesc" name="description" rows="2"
						placeholder="Instructions (optional)"></textarea>

					<label class="meta">Total Marks:</label> <input type="number"
						id="editAssignMarks" name="totalMarks" min="0" required /> <label
						class="meta">Due Date:</label> <input type="datetime-local"
						id="editAssignDue" name="dueDateStr" />

					<div
						style="border: 1px solid #dadce0; border-radius: 8px; padding: 10px 12px; margin-bottom: 12px; background: #f8f9fa;">
						<div
							style="font-size: 12px; font-weight: 600; color: #3c4043; margin-bottom: 8px;">Assign
							to:</div>

						<div
							style="display: flex; gap: 14px; flex-wrap: wrap; margin-bottom: 8px;">
							<label
								style="display: inline-flex; align-items: center; gap: 6px; font-size: 13px; cursor: pointer;">
								<input type="radio" name="assignMode" value="ALL"
								onchange="onEditAssignModeChange()"
								style="width: auto; margin: 0;" /> <span>All students</span>
							</label> <label
								style="display: inline-flex; align-items: center; gap: 6px; font-size: 13px; cursor: pointer;">
								<input type="radio" name="assignMode" value="SKIP"
								onchange="onEditAssignModeChange()"
								style="width: auto; margin: 0;" /> <span>Skip selected</span>
							</label> <label
								style="display: inline-flex; align-items: center; gap: 6px; font-size: 13px; cursor: pointer;">
								<input type="radio" name="assignMode" value="ONLY"
								onchange="onEditAssignModeChange()"
								style="width: auto; margin: 0;" /> <span>Only selected</span>
							</label>
						</div>

						<c:if test="${not empty students}">
							<div id="editStudentPickerBox"
								style="display: none; border-top: 1px solid #e0e3e7; padding-top: 8px;">
								<div id="editStudentPickerHint" class="meta"
									style="margin-bottom: 6px; font-weight: 600; color: #0b57d0;"></div>
								<div
									style="max-height: 150px; overflow-y: auto; display: flex; flex-direction: column; gap: 6px;">
									<c:forEach var="st" items="${students}">
										<label
											style="display: flex; align-items: center; gap: 8px; font-size: 13px; cursor: pointer;">
											<input type="checkbox" class="edit-student-assign-cb"
											name="assignedStudentIds" value="${st.student.id}"
											style="width: auto; margin: 0;" /> <span><c:out
													value="${st.student.fullName}" /></span> <span class="meta">(<c:out
													value="${st.student.email}" />)
										</span>
										</label>
									</c:forEach>
								</div>
							</div>
						</c:if>

						<div id="editAssignSelectError"
							style="display: none; color: #b3261e; font-size: 12px; margin-top: 6px;"></div>
					</div>

					<div
						style="display: flex; justify-content: flex-end; gap: 10px; margin-top: 8px;">
						<button type="button" class="btn-text-cancel"
							onclick="closeEditAssignmentModal()">Cancel</button>
						<button type="submit" class="btn-blue">Save changes</button>
					</div>
				</form>
			</div>
		</div>
	</c:if>

	<%-- SUBMIT ASSIGNMENT MODAL (Student: Multiple PDFs & Images, No Link URL) --%>
	<c:if test="${!isTeacher}">
		<div id="submitAssignModal" class="submit-backdrop"
			onclick="if(event.target === this) closeSubmitModal()">
			<div class="submit-modal">
				<div class="submit-modal-head">
					<h3 id="submitModalTitle">Turn in Assignment</h3>
					<button type="button" class="icon-btn" onclick="closeSubmitModal()">&times;</button>
				</div>
				<div id="submitModalDesc" class="submit-modal-desc"
					style="display: none;"></div>

				<div id="submitModalAlreadyTurnedIn"
					style="display: none; background: #e6f4ea; color: #137333; padding: 10px 12px; border-radius: 10px; font-size: 13px; font-weight: 600; margin-bottom: 12px;">
					Turned in already. Click "Unsubmit" below to remove your submission
					and submit again.</div>

				<form id="submitAssignForm"
					action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions"
					method="post" enctype="multipart/form-data" style="margin: 0;">
					<input type="hidden" id="submitAssignmentIdInput"
						name="assignmentId" value="" /> <label
						style="display: block; font-size: 12px; font-weight: 600; margin-bottom: 4px;">Your
						work / answer (optional)</label>
					<textarea name="answerText" rows="3"
						placeholder="Write your answer or notes..."></textarea>

					<div class="attach-fields-grid">
						<div class="attach-box">
							<label for="modal_files">Attachments — PDF &amp; Images
								(Multiple allowed)</label> <input id="modal_files" type="file"
								name="files" accept="image/*,.pdf,application/pdf" multiple
								onchange="handleMultiFileSelect(this)" />
							<div class="meta" style="margin-top: 4px;">You can select
								multiple PDFs and Images at once (or add more in batches).</div>
							<div id="selectedFilesPreview"
								style="margin-top: 8px; display: flex; flex-direction: column; gap: 6px;"></div>
						</div>
					</div>

					<div
						style="display: flex; justify-content: flex-end; gap: 10px; margin-top: 8px;">
						<button type="button" class="btn-text-cancel"
							onclick="closeSubmitModal()">Cancel</button>
						<button type="submit" id="modalTurnInBtn" class="btn-blue">Turn
							in</button>
					</div>
				</form>

				<form id="modalUnsubmitForm"
					action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/unsubmit"
					method="post"
					style="display: none; justify-content: flex-end; gap: 10px; margin-top: 10px;">
					<input type="hidden" id="unsubmitAssignmentIdInput"
						name="assignmentId" value="" />
					<button type="button" class="btn-text-cancel"
						onclick="closeSubmitModal()">Close</button>
					<button type="submit" class="btn-delete"
						style="border: 1px solid #dadce0; background: #ffffff; padding: 7px 16px; border-radius: 999px;">
						Unsubmit</button>
				</form>
			</div>
		</div>
	</c:if>
	</c:if>

	<%-- 3. PEOPLE TAB --%>
	<c:if test="${activeTab == 'people'}">
		<div class="people-container">
			<div class="people-section-head">
				<h2>Teachers</h2>
				<c:if test="${isTeacher}">
					<button type="button" class="invite-icon-btn"
						onclick="openInviteModal('teacher')" title="Invite teachers"
						aria-label="Invite teachers">
						<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
							stroke-linejoin="round" aria-hidden="true">
	                                <path
								d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2" />
	                                <circle cx="9" cy="7" r="4" />
	                                <line x1="19" y1="8" x2="19" y2="14" />
	                                <line x1="22" y1="11" x2="16" y2="11" />
	                            </svg>
					</button>
				</c:if>
			</div>



			<div class="person-row">
				<div class="person-info">
					<span class="person-avatar">${not empty classroom.teacherName ? fn:substring(classroom.teacherName, 0, 1) : 'T'}</span>
					<span style="font-size: 14px; font-weight: 500;">${classroom.teacherName}</span>
				</div>
			</div>

			<c:forEach var="ct" items="${coTeachers}">
				<div class="person-row">
					<div class="person-info">
						<span class="person-avatar" style="background-color: #0b57d0;">
							${not empty ct.student.fullName ? fn:substring(ct.student.fullName, 0, 1) : 'T'}
						</span>
						<div>
							<div style="font-size: 14px; font-weight: 500;">
								<c:out value="${ct.student.fullName}" />
								<span class="meta" style="margin-left: 6px; color: #0b57d0;">(Co-teacher)</span>
							</div>
							<c:if test="${isTeacher && not empty ct.student.email}">
								<div class="meta">
									<c:out value="${ct.student.email}" />
								</div>
							</c:if>
						</div>
					</div>
					<c:if test="${isMainTeacher}">
						<form
							action="${pageContext.request.contextPath}/classroom/${classroom.id}/people/remove-teacher"
							method="post" style="margin: 0;">
							<input type="hidden" name="teacherId" value="${ct.student.id}" />
							<button type="submit" class="btn-delete">Remove</button>
						</form>
					</c:if>
				</div>
			</c:forEach>

			<c:forEach var="inv" items="${invitedTeachers}">
				<c:set var="isInvitedUser"
					value="${currentUser != null && ((currentUser.id != null && currentUser.id == inv.userId) || (currentUser.email != null && currentUser.email.equalsIgnoreCase(inv.email)))}" />
				<div class="person-row">
					<div class="person-info">
						<span class="person-avatar invited-avatar">&#128100;</span> <span
							class="invited-label">${inv.email} <span
							class="invited-tag">(invited)</span></span>
					</div>
					<c:if test="${isInvitedUser || isTeacher}">
						<div class="invite-action-group">
							<c:if test="${isInvitedUser}">
								<form
									action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/accept"
									method="post" style="margin: 0;">
									<input type="hidden" name="targetUserId"
										value="${currentUser.id}" /> <input type="hidden" name="role"
										value="teacher" />
									<button type="submit" class="btn-accept-invite">Accept</button>
								</form>
							</c:if>
							<form
								action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel"
								method="post" style="margin: 0;">
								<input type="hidden" name="targetUserId" value="${inv.userId}" />
								<input type="hidden" name="role" value="teacher" />
								<button type="submit" class="btn-cancel-invite">Cancel</button>
							</form>
						</div>
					</c:if>
				</div>
			</c:forEach>

			<div class="people-section-head">
				<h2>${isTeacher ? 'Students' : 'Classmates'}</h2>
				<div style="display: flex; align-items: center; gap: 14px;">
					<span class="people-count">${not empty students ? students.size() : 0}
						students</span>
					<c:if test="${isTeacher}">
						<button type="button" class="invite-icon-btn"
							onclick="openInviteModal('student')" title="Invite students"
							aria-label="Invite students">
							<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
								stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
								stroke-linejoin="round" aria-hidden="true">
	                                    <path
									d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2" />
	                                    <circle cx="9" cy="7" r="4" />
	                                    <line x1="19" y1="8" x2="19"
									y2="14" />
	                                    <line x1="22" y1="11" x2="16"
									y2="11" />
	                                </svg>
						</button>
					</c:if>
				</div>
			</div>

			<c:if test="${isTeacher}">
				<div class="people-toolbar">
					<div style="display: flex; align-items: center; gap: 14px;">
						<input type="checkbox" style="width: auto; margin: 0;" />
						<button type="button" class="actions-btn">Actions &#9662;</button>
					</div>
					<span class="meta" title="Sort">&#8645;</span>
				</div>
			</c:if>

			<c:choose>
				<c:when test="${empty students && empty invitedStudents}">
					<p class="meta" style="padding: 14px 8px;">No students in this
						class yet.</p>
				</c:when>
				<c:otherwise>
					<c:forEach var="st" items="${students}">
						<div class="person-row">
							<div class="person-info">
								<c:if test="${isTeacher}">
									<input type="checkbox" style="width: auto; margin: 0;" />
								</c:if>
								<span class="person-avatar" style="background-color: #1e8e3e;">
									${not empty st.student.fullName ? fn:substring(st.student.fullName, 0, 1) : 'S'}
								</span>
								<div>
									<div style="font-size: 14px; font-weight: 500;">
										<c:out value="${st.student.fullName}" />
									</div>
									<c:if test="${isTeacher && not empty st.student.email}">
										<div class="meta">
											<c:out value="${st.student.email}" />
										</div>
									</c:if>
								</div>
							</div>
							<c:if test="${isTeacher}">
								<div class="student-menu-wrap">
									<button type="button" class="dots-btn"
										onclick="toggleStudentMenu(event, this)" title="More options">&#8942;</button>
									<div class="student-dropdown">
										<c:if test="${not empty st.student.email}">
											<a class="student-menu-item"
												href="mailto:${fn:escapeXml(st.student.email)}">Email
												student</a>
										</c:if>
										<button type="button" class="student-menu-item danger"
											onclick="openRemoveModal('${st.student.id}', '${fn:escapeXml(st.student.fullName)}', '${fn:escapeXml(st.student.email)}')">
											Remove</button>
										<button type="button" class="student-menu-item"
											onclick="alert('Mute ${fn:escapeXml(st.student.fullName)}')">
											Mute ${fn:escapeXml(st.student.fullName)}</button>
									</div>
								</div>
							</c:if>
						</div>
					</c:forEach>

					<c:forEach var="invS" items="${invitedStudents}">
						<c:set var="isInvitedStudentUser"
							value="${currentUser != null && ((currentUser.id != null && currentUser.id == invS.userId) || (currentUser.email != null && currentUser.email.equalsIgnoreCase(invS.email)))}" />
						<div class="person-row">
							<div class="person-info">
								<span class="person-avatar invited-avatar">&#128100;</span> <span
									class="invited-label">${invS.email} <span
									class="invited-tag">(invited)</span></span>
							</div>
							<c:if test="${isInvitedStudentUser || isTeacher}">
								<div class="invite-action-group">
									<c:if test="${isInvitedStudentUser}">
										<form
											action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/accept"
											method="post" style="margin: 0;">
											<input type="hidden" name="targetUserId"
												value="${currentUser.id}" /> <input type="hidden"
												name="role" value="student" />
											<button type="submit" class="btn-accept-invite">Accept</button>
										</form>
									</c:if>
									<form
										action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel"
										method="post" style="margin: 0;">
										<input type="hidden" name="targetUserId"
											value="${invS.userId}" /> <input type="hidden" name="role"
											value="student" />
										<button type="submit" class="btn-cancel-invite">Cancel</button>
									</form>
								</div>
							</c:if>
						</div>
					</c:forEach>
				</c:otherwise>
			</c:choose>
		</div>

		<div id="removeStudentModal" class="remove-backdrop"
			onclick="if(event.target === this) closeRemoveModal()">
			<div class="remove-modal">
				<h3>Remove student?</h3>
				<p>Are you sure that you want to remove this student from the
					class?</p>
				<ul class="remove-student-bullet">
					<li id="removeStudentSummary"></li>
				</ul>

				<form id="removeStudentForm"
					action="${pageContext.request.contextPath}/classroom/${classroom.id}/people/remove"
					method="post" style="margin: 0;">
					<input type="hidden" id="removeStudentIdInput" name="studentId"
						value="" />
					<div class="remove-modal-actions">
						<button type="button" class="btn-remove-cancel"
							onclick="closeRemoveModal()">Cancel</button>
						<button type="submit" class="btn-remove-confirm">Remove</button>
					</div>
				</form>
			</div>
		</div>

		<div id="inviteModal" class="invite-backdrop"
			onclick="if(event.target === this) closeInviteModal()">
			<div class="invite-modal">
				<h3 id="inviteModalTitle">Invite students</h3>
				<p id="inviteModalDesc" class="invite-sub" style="display: none;">
					Teachers you add can do everything you can, except delete the
					class.</p>

				<div id="inviteLinkRow" class="invite-link-box">
					<div style="min-width: 0;">
						<div style="font-size: 12px; font-weight: 600; color: #1f1f1f;">Invite
							link</div>
						<div id="inviteCodeDisplay" class="invite-link-text">Class
							code: ${classroom.classCode}</div>
					</div>
					<button type="button" class="copy-link-btn"
						onclick="copyClassCode()" title="Copy class code">&#128203;</button>
				</div>

				<form id="inviteForm"
					action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite"
					method="post"
					style="margin: 0; display: flex; flex-direction: column; flex: 1; min-height: 0;">
					<input type="hidden" id="inviteRoleInput" name="role"
						value="student" /> <input type="hidden" id="selectedTargetUserId"
						name="targetUserId" value="" /> <input type="text"
						id="inviteSearchInput" class="invite-search-input"
						placeholder="Type a name or email"
						oninput="filterInviteCandidates()" autocomplete="off" />

					<div id="candidateList" class="candidate-list">
						<c:forEach var="u" items="${users}">
							<div class="candidate-item" data-userid="${u.id}"
								data-search="${u.fullName} ${u.email}"
								onclick="selectCandidate(this, '${u.id}')">
								<div
									style="display: flex; align-items: center; gap: 12px; min-width: 0;">
									<span class="person-avatar" style="background-color: #7b1fa2;">
										${not empty u.fullName ? fn:substring(u.fullName, 0, 1) : 'U'}
									</span>
									<div style="min-width: 0;">
										<div
											style="font-size: 13px; font-weight: 500; color: #1f1f1f;">${u.fullName}</div>
										<div class="meta"
											style="overflow: hidden; text-overflow: ellipsis;">${u.email}</div>
									</div>
								</div>
							</div>
						</c:forEach>
					</div>

					<div class="invite-footer">
						<button type="button" class="btn-text-cancel"
							onclick="closeInviteModal()">Cancel</button>
						<button type="submit" id="inviteSubmitBtn"
							class="btn-invite-submit" disabled>Invite</button>
					</div>
				</form>
			</div>
		</div>
	</c:if>

	<%-- 4. GRADES TAB --%>
	<c:if test="${activeTab == 'grades' && isTeacher}">
		<div class="grades-toolbar">
			<button type="button" id="sortNumberBtn" class="sort-btn"
				onclick="sortGradesByNumber()">Sort by number (High to Low) &#9662;</button>
			<form
				action="${pageContext.request.contextPath}/classroom/${classroom.id}/grades/auto-grade"
				method="post" style="margin: 0;">
				<button type="submit" class="btn-blue"
					title="Auto grade all ungraded submissions (On-time: 20, Late: 10)">
					Auto Grade All (20 / 10)</button>
			</form>
		</div>

		<div class="grades-table-wrap">
			<table id="gradesTable" class="grades-table">
				<thead>
					<tr>
						<th style="width: 230px;">Student</th>
						<c:forEach var="a" items="${assignments}">
							<th>
								<div class="meta">${not empty a.dueDate ? a.dueDate : 'No due date'}</div>
								<div style="color: #0b57d0; font-weight: 500; margin: 2px 0;">
									<c:out value="${a.title}" />
								</div>
								<div class="meta">out of ${a.totalMarks}</div>
							</th>
						</c:forEach>
					</tr>
				</thead>
				<tbody>

					<c:forEach var="st" items="${students}">
						<tr class="student-grade-row">
							<td>
								<div style="display: flex; align-items: center; gap: 10px;">
									<span class="person-avatar"
										style="width: 30px; height: 30px; font-size: 12px;">
										${not empty st.student.fullName ? fn:substring(st.student.fullName, 0, 1) : 'S'}
									</span> <span class="student-name-cell"><c:out
											value="${st.student.fullName}" /></span>
								</div>
							</td>
							<c:forEach var="a" items="${assignments}">
								<td><c:set var="isStudentAssigned"
										value="${a.assignedToAll}" /> <c:if
										test="${!isStudentAssigned}">
										<c:forEach var="aid" items="${a.assignedStudentIds}">
											<c:if test="${aid == st.student.id}">
												<c:set var="isStudentAssigned" value="${true}" />
											</c:if>
										</c:forEach>
									</c:if> <c:set var="matchedSub" value="${null}" /> <c:forEach var="s"
										items="${submissions}">
										<c:if
											test="${s.assignmentId == a.id && ((s.studentId != null && s.studentId == st.student.id) || (s.studentId == null && s.studentName != null && s.studentName == st.student.fullName))}">
											<c:set var="matchedSub" value="${s}" />
										</c:if>
									</c:forEach> <c:choose>
										<c:when test="${!isStudentAssigned}">
											<span class="meta" style="color: #9aa0a6;">Not
												assigned</span>
										</c:when>
										<c:when test="${matchedSub != null}">
											<div style="display: flex; flex-direction: column; gap: 6px;">
												<c:if test="${matchedSub.late}">
													<div>
														<span class="status-badge badge-late">Late</span>
													</div>
												</c:if>
												<c:if test="${not empty matchedSub.answerText}">
													<div
														style="font-size: 12px; color: #1f1f1f; background: #f8f9fa; padding: 6px 8px; border-radius: 6px;">
														<c:out value="${matchedSub.answerText}" />
													</div>
												</c:if>

												<c:if test="${not empty matchedSub.attachments}">
													<c:forEach var="att" items="${matchedSub.attachments}">
														<div
															style="font-size: 12px; display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
															<c:if test="${att.image}">
																<a
																	href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/files/${att.id}?inline=true"
																	target="_blank" title="Open full image"> <img
																	src="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/files/${att.id}?inline=true"
																	alt="<c:out value='${att.fileName}'/>"
																	style="width: 52px; height: 52px; object-fit: cover; border-radius: 6px; border: 1px solid #dadce0;" />
																</a>
															</c:if>
															<div>
																<a
																	href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/files/${att.id}?inline=true"
																	target="_blank"
																	style="color: #0b57d0; font-weight: 600; text-decoration: none;">
																	${att.image ? '&#128444;' : '&#128196;'} <c:out
																		value="${att.fileName}" />
																</a> <br /> <a
																	href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/files/${att.id}"
																	style="color: #5f6368; font-size: 11px;">Download</a>
															</div>
														</div>
													</c:forEach>
												</c:if>

												<c:if
													test="${empty matchedSub.attachments && not empty matchedSub.attachmentPath}">
													<div style="font-size: 12px;">
														<a
															href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/file?inline=true"
															target="_blank"
															style="color: #0b57d0; font-weight: 600; text-decoration: none;">
															&#128196; <c:out
																value="${not empty matchedSub.attachmentName ? matchedSub.attachmentName : 'View file'}" />
														</a> <br /> <a
															href="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/file"
															style="color: #5f6368; font-size: 11px;">Download</a>
													</div>
												</c:if>

												<form
													action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/grade"
													method="post"
													style="display: inline-flex; align-items: center; gap: 4px; margin: 0;">
													<input type="hidden" name="tab" value="grades" /> <input
														type="number" name="marksGiven"
														value="${matchedSub.marksGiven}" min="0"
														max="${a.totalMarks}" class="grade-input" required /> <span
														class="grade-score-green">/ ${a.totalMarks}</span>
													<button type="submit" class="btn-blue"
														style="padding: 4px 10px; font-size: 11px;">Save</button>
												</form>
											</div>
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${a.pastDue}">
													<span class="status-badge badge-missing">Missing</span>
												</c:when>
												<c:otherwise>
													<span class="meta">Not turned in</span>
												</c:otherwise>
											</c:choose>
											<div class="meta" style="margin-top: 3px;">__ /
												${a.totalMarks}</div>
										</c:otherwise>
									</c:choose></td>
							</c:forEach>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</c:if>
	</main>
	</div>

	<%-- CLASS COMMENTS MODAL --%>
	<div id="classCommentsModal" class="comment-modal-backdrop"
		onclick="if(event.target === this) closeCommentsModal()">
		<div class="comment-modal">
			<div class="comment-modal-header">
				<h3>Class comments</h3>
				<button type="button" class="icon-btn"
					onclick="closeCommentsModal()" aria-label="Close">&times;</button>
			</div>

			<div class="comment-modal-body">
				<div id="commentsEmptyState" class="meta"
					style="text-align: center; padding: 18px 8px; display: none;">
					No class comments yet.</div>

				<c:forEach var="c" items="${comments}">
					<c:if test="${c.parentCommentId == null}">
						<div class="comment-item-card"
							data-comment-target-type="${c.targetType}"
							data-comment-target-id="${c.targetId}" style="display: none;">
							<div class="comment-item-top">
								<div class="comment-author-row">
									<span class="comment-mini-avatar"> ${not empty c.author.fullName ? fn:substring(c.author.fullName, 0, 1) : 'U'}
									</span>
									<div>
										<div
											style="font-size: 13px; font-weight: 600; color: #1f1f1f;">
											<c:out value="${c.author.fullName}" />
										</div>
										<div class="meta">${not empty c.formattedCreatedAt ? c.formattedCreatedAt : c.createdAt}</div>
									</div>
								</div>

								<div
									style="display: inline-flex; align-items: center; gap: 4px;">
									<button type="button" class="btn-delete"
										style="color: #137333; padding: 3px 8px; font-size: 11px;"
										onclick="replyToComment('${c.id}', '${fn:escapeXml(c.author.fullName)}', false)">Reply</button>
									<c:if
										test="${currentUser != null && c.author != null && c.author.id == currentUser.id}">
										<button type="button" class="btn-delete"
											style="color: #0b57d0; padding: 3px 8px; font-size: 11px;"
											onclick="openCommentEdit('${c.id}')">Edit</button>
										<form class="comment-delete-form"
											action="${pageContext.request.contextPath}/classroom/${classroom.id}/comments/${c.id}/delete"
											method="post" style="margin: 0;">
											<input type="hidden" class="comment-delete-tab" name="tab"
												value="stream" />
											<button type="submit" class="btn-delete"
												style="padding: 3px 8px; font-size: 11px;">Delete</button>
										</form>
									</c:if>
								</div>
							</div>

							<pre id="commentText-${c.id}"
								class="comment-text-pre comment-clickable"
								title="Click to reply"
								onclick="replyToComment('${c.id}', '${fn:escapeXml(c.author.fullName)}', false)">
								<c:out value="${c.commentText}" />
							</pre>




							<c:if
								test="${currentUser != null && c.author != null && c.author.id == currentUser.id}">
								<form id="commentEditForm-${c.id}" class="comment-edit-form"
									action="${pageContext.request.contextPath}/classroom/${classroom.id}/comments/${c.id}/edit"
									method="post" style="display: none; margin: 8px 0 0 0;">
									<input type="hidden" class="comment-edit-tab" name="tab"
										value="stream" />
									<textarea id="commentEditInput-${c.id}" name="commentText"
										rows="2" style="margin-bottom: 6px; font-size: 12px;" required><c:out
											value="${c.commentText}" /></textarea>
									<div
										style="display: flex; justify-content: flex-end; gap: 6px;">
										<button type="button" class="btn-text-cancel"
											style="padding: 4px 10px; font-size: 11px;"
											onclick="cancelCommentEdit('${c.id}')">Cancel</button>
										<button type="submit" class="btn-blue"
											style="padding: 4px 12px; font-size: 11px;">Save</button>
									</div>
								</form>
							</c:if>

							<%-- REPLIES UNDER THIS COMMENT --%>
							<c:set var="hasReplies" value="${false}" />
							<c:forEach var="rCheck" items="${comments}">
								<c:if test="${rCheck.parentCommentId == c.id}">
									<c:set var="hasReplies" value="${true}" />
								</c:if>
							</c:forEach>

							<c:if test="${hasReplies}">
								<div class="reply-list">
									<c:forEach var="r" items="${comments}">
										<c:if test="${r.parentCommentId == c.id}">
											<div class="reply-item">
												<div class="comment-item-top">
													<div class="comment-author-row">
														<span class="comment-mini-avatar"
															style="width: 24px; height: 24px; font-size: 11px; background-color: #0f9d58;">
															${not empty r.author.fullName ? fn:substring(r.author.fullName, 0, 1) : 'U'}
														</span>
														<div>
															<div
																style="font-size: 12px; font-weight: 600; color: #1f1f1f;">
																<c:out value="${r.author.fullName}" />
															</div>
															<div class="meta" style="font-size: 11px;">${not empty r.formattedCreatedAt ? r.formattedCreatedAt : r.createdAt}</div>
														</div>
													</div>

													<div
														style="display: inline-flex; align-items: center; gap: 4px;">
														<button type="button" class="btn-delete"
															style="color: #137333; padding: 2px 6px; font-size: 11px;"
															onclick="replyToComment('${c.id}', '${fn:escapeXml(r.author.fullName)}', true)">Reply</button>
														<c:if
															test="${currentUser != null && r.author != null && r.author.id == currentUser.id}">
															<button type="button" class="btn-delete"
																style="color: #0b57d0; padding: 2px 6px; font-size: 11px;"
																onclick="openCommentEdit('${r.id}')">Edit</button>
															<form class="comment-delete-form"
																action="${pageContext.request.contextPath}/classroom/${classroom.id}/comments/${r.id}/delete"
																method="post" style="margin: 0;">
																<input type="hidden" class="comment-delete-tab"
																	name="tab" value="stream" />
																<button type="submit" class="btn-delete"
																	style="padding: 2px 6px; font-size: 11px;">Delete</button>
															</form>
														</c:if>
													</div>
												</div>

												<pre id="commentText-${r.id}"
													class="comment-text-pre comment-clickable"
													title="Click to reply"
													onclick="replyToComment('${c.id}', '${fn:escapeXml(r.author.fullName)}', true)">
													<c:out value="${r.commentText}" />
												</pre>

												<c:if
													test="${currentUser != null && r.author != null && r.author.id == currentUser.id}">
													<form id="commentEditForm-${r.id}"
														class="comment-edit-form"
														action="${pageContext.request.contextPath}/classroom/${classroom.id}/comments/${r.id}/edit"
														method="post" style="display: none; margin: 6px 0 0 0;">
														<input type="hidden" class="comment-edit-tab" name="tab"
															value="stream" />
														<textarea id="commentEditInput-${r.id}" name="commentText"
															rows="2" style="margin-bottom: 6px; font-size: 12px;"
															required><c:out value="${r.commentText}" /></textarea>
														<div
															style="display: flex; justify-content: flex-end; gap: 6px;">
															<button type="button" class="btn-text-cancel"
																style="padding: 3px 8px; font-size: 11px;"
																onclick="cancelCommentEdit('${r.id}')">Cancel</button>
															<button type="submit" class="btn-blue"
																style="padding: 3px 10px; font-size: 11px;">Save</button>
														</div>
													</form>
												</c:if>
											</div>
										</c:if>
									</c:forEach>
								</div>
							</c:if>
						</div>
					</c:if>
				</c:forEach>
			</div>

			<div class="comment-modal-footer">
				<div id="replyIndicatorBar" class="reply-indicator">
					<span id="replyIndicatorText">Replying to ...</span>
					<button type="button" onclick="cancelReply()"
						style="border: none; background: transparent; color: #0b57d0; font-size: 15px; font-weight: 700; cursor: pointer; width: auto; margin: 0; padding: 0 4px;">
						&times;</button>
				</div>
				<form id="commentAddForm" action="" method="post" style="margin: 0;">
					<input type="hidden" id="replyParentIdInput" name="parentCommentId"
						value="" />
					<div class="comment-composer-bar">
						<span class="comment-mini-avatar"> ${not empty currentUser.fullName ? fn:substring(currentUser.fullName, 0, 1) : 'U'}
						</span>
						<textarea id="commentInputField" name="commentText" rows="2"
							placeholder="Add class comment..."
							onkeydown="handleCommentKeydown(event)" required></textarea>
						<button type="submit" class="comment-send-btn"
							title="Send comment" aria-label="Send comment">&#10148;</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<script>
	    var classroomContextPath = '${pageContext.request.contextPath}';
	    var classroomIdValue = '${classroom.id}';
	    var activeTabValue = '${activeTab}';
	    var initialModalType = '${openModalType}';
	    var initialModalTargetId = '${openModalTargetId}';
	
	    function toggleById(id, className) {
	        var el = document.getElementById(id);
	        if (el && className) el.classList.toggle(className);
	        return el;
	    }
	
	    function toggleComposer() { toggleById('annComposer', 'open'); }
	    function toggleCreateForm() { toggleById('createAssignmentBox', 'open'); }
	    function toggleTopicList() {
	        var list = document.getElementById('topicItems');
	        if (list) list.style.display = (list.style.display === 'none') ? 'block' : 'none';
	    }
	
	    function toggleTeacherSubmissions(assignmentId) {
	        var panel = document.getElementById('teacherSubBox-' + assignmentId);
	        if (!panel) return;
	        var isOpen = panel.classList.toggle('open');
	        var arrow = document.getElementById('subArrow-' + assignmentId);
	        if (arrow) {
	            arrow.innerHTML = isOpen ? '&#9652;' : '&#9662;';
	        }
	    }
	
	    function onAssignModeChange() {
	        var selected = document.querySelector('input[name="assignMode"]:checked');
	        var mode = selected ? selected.value : 'ALL';
	        var pickerBox = document.getElementById('studentPickerBox');
	        var hint = document.getElementById('studentPickerHint');
	        var err = document.getElementById('assignSelectError');
	
	        if (err) err.style.display = 'none';
	        if (!pickerBox) return;
	
	        if (mode === 'ALL') {
	            pickerBox.style.display = 'none';
	            document.querySelectorAll('.student-assign-cb').forEach(function (cb) {
	                cb.checked = false;
	            });
	        } else {
	            pickerBox.style.display = 'block';
	            if (hint) {
	                hint.textContent = (mode === 'SKIP')
	                        ? 'Select student(s) to SKIP (everyone else will get this assignment):'
	                        : 'Select student(s) who WILL receive this assignment:';
	            }
	        }
	    }
	
	    function validateAssignSelection() {
	        var selected = document.querySelector('input[name="assignMode"]:checked');
	        var mode = selected ? selected.value : 'ALL';
	        var err = document.getElementById('assignSelectError');
	        if (err) err.style.display = 'none';
	
	        if (mode === 'ALL') return true;
	
	        var boxes = Array.from(document.querySelectorAll('.student-assign-cb'));
	        if (boxes.length === 0) return true;
	
	        var checkedCount = boxes.filter(function (cb) { return cb.checked; }).length;
	
	        if (mode === 'ONLY' && checkedCount === 0) {
	            if (err) {
	                err.textContent = 'Please select at least one student.';
	                err.style.display = 'block';
	            }
	            return false;
	        }
	        if (mode === 'SKIP' && checkedCount === boxes.length) {
	            if (err) {
	                err.textContent = 'You cannot skip every student in the class.';
	                err.style.display = 'block';
	            }
	            return false;
	        }
	        return true;
	    }
	    function setAssignFieldError(inputId, errId, msg) {
	        var inp = document.getElementById(inputId);
	        var err = document.getElementById(errId);
	        if (inp) inp.classList.add('assign-input-error');
	        if (err) {
	            err.textContent = msg;
	            err.style.display = 'block';
	        }
	    }

	    function clearAssignFieldError(inputId, errId) {
	        var inp = document.getElementById(inputId);
	        var err = document.getElementById(errId);
	        if (inp) inp.classList.remove('assign-input-error');
	        if (err) {
	            err.textContent = '';
	            err.style.display = 'none';
	        }
	    }

	    function validateCreateAssignmentForm() {
	        var valid = true;

	        clearAssignFieldError('createAssignTitle', 'errAssignTitle');
	        clearAssignFieldError('createAssignMarks', 'errAssignMarks');
	        clearAssignFieldError('createAssignDue', 'errAssignDue');

	        // 1. Title စစ်မယ်
	        var titleInput = document.getElementById('createAssignTitle');
	        var titleVal = titleInput ? titleInput.value.trim() : '';
	        if (!titleVal) {
	            setAssignFieldError('createAssignTitle', 'errAssignTitle', 'Assignment title is required.');
	            valid = false;
	        } else if (titleVal.length > 150) {
	            setAssignFieldError('createAssignTitle', 'errAssignTitle', 'Title cannot exceed 150 characters.');
	            valid = false;
	        }

	        // 2. Total Marks စစ်မယ်
	        var marksInput = document.getElementById('createAssignMarks');
	        var marksRaw = marksInput ? marksInput.value.trim() : '';
	        var marksNum = Number(marksRaw);
	        if (!marksRaw || !Number.isInteger(marksNum) || marksNum < 1 || marksNum > 1000) {
	            setAssignFieldError('createAssignMarks', 'errAssignMarks', 'Points must be a whole number between 1 and 1000.');
	            valid = false;
	        }

	        // 3. Due Date ထည့်ထားရင် အတိတ်ရက်စွဲ မဖြစ်ရဘူး
	        var dueInput = document.getElementById('createAssignDue');
	        if (dueInput && dueInput.value) {
	            var dueDate = new Date(dueInput.value);
	            if (isNaN(dueDate.getTime())) {
	                setAssignFieldError('createAssignDue', 'errAssignDue', 'Please enter a valid due date.');
	                valid = false;
	            } else if (dueDate.getTime() < Date.now()) {
	                setAssignFieldError('createAssignDue', 'errAssignDue', 'Due date must be in the future.');
	                valid = false;
	            }
	        }

	        // 4. Student selection (ALL / SKIP / ONLY) စစ်မယ်
	        if (!validateAssignSelection()) {
	            valid = false;
	        }

	        return valid;
	    }
	    
	    
	    function openEditAssignmentModal(btn) {
	        var modal = document.getElementById('editAssignModal');
	        var form = document.getElementById('editAssignForm');
	        if (!modal || !form) return;
	
	        var id = btn.getAttribute('data-id');
	        var title = btn.getAttribute('data-title') || '';
	        var desc = btn.getAttribute('data-desc') || '';
	        var marks = btn.getAttribute('data-marks') || '100';
	        var due = btn.getAttribute('data-due') || '';
	        var isAll = btn.getAttribute('data-all') === 'true';
	        var idsCsv = btn.getAttribute('data-student-ids') || '';
	        var assignedIds = idsCsv ? idsCsv.split(',').map(function (s) { return s.trim(); }) : [];
	
	        form.action = classroomContextPath + '/classroom/' + classroomIdValue + '/assignments/' + id + '/edit';
	        document.getElementById('editAssignTitle').value = title;
	        document.getElementById('editAssignDesc').value = desc;
	        document.getElementById('editAssignMarks').value = marks;
	        document.getElementById('editAssignDue').value = due;
	
	        var targetMode = isAll ? 'ALL' : 'ONLY';
	        form.querySelectorAll('input[name="assignMode"]').forEach(function (r) {
	            r.checked = (r.value === targetMode);
	        });
	
	        onEditAssignModeChange();
	
	        if (!isAll) {
	            form.querySelectorAll('.edit-student-assign-cb').forEach(function (cb) {
	                cb.checked = assignedIds.indexOf(String(cb.value)) !== -1;
	            });
	        }
	
	        modal.classList.add('open');
	    }
	
	    function closeEditAssignmentModal() {
	        var modal = document.getElementById('editAssignModal');
	        if (modal) modal.classList.remove('open');
	    }
	
	    function onEditAssignModeChange() {
	        var form = document.getElementById('editAssignForm');
	        if (!form) return;
	        var selected = form.querySelector('input[name="assignMode"]:checked');
	        var mode = selected ? selected.value : 'ALL';
	        var pickerBox = document.getElementById('editStudentPickerBox');
	        var hint = document.getElementById('editStudentPickerHint');
	        var err = document.getElementById('editAssignSelectError');
	
	        if (err) err.style.display = 'none';
	        if (!pickerBox) return;
	
	        if (mode === 'ALL') {
	            pickerBox.style.display = 'none';
	            form.querySelectorAll('.edit-student-assign-cb').forEach(function (cb) {
	                cb.checked = false;
	            });
	        } else {
	            pickerBox.style.display = 'block';
	            if (hint) {
	                hint.textContent = (mode === 'SKIP')
	                        ? 'Select student(s) to SKIP (everyone else will get this assignment):'
	                        : 'Select student(s) who WILL receive this assignment:';
	            }
	        }
	    }
	
	    function validateEditAssignSelection() {
	        var form = document.getElementById('editAssignForm');
	        if (!form) return true;
	        var selected = form.querySelector('input[name="assignMode"]:checked');
	        var mode = selected ? selected.value : 'ALL';
	        var err = document.getElementById('editAssignSelectError');
	        if (err) err.style.display = 'none';
	
	        if (mode === 'ALL') return true;
	
	        var boxes = Array.from(form.querySelectorAll('.edit-student-assign-cb'));
	        if (boxes.length === 0) return true;
	
	        var checkedCount = boxes.filter(function (cb) { return cb.checked; }).length;
	
	        if (mode === 'ONLY' && checkedCount === 0) {
	            if (err) {
	                err.textContent = 'Please select at least one student.';
	                err.style.display = 'block';
	            }
	            return false;
	        }
	        if (mode === 'SKIP' && checkedCount === boxes.length) {
	            if (err) {
	                err.textContent = 'You cannot skip every student in the class.';
	                err.style.display = 'block';
	            }
	            return false;
	        }
	        return true;
	    }
	
	    function toggleStudentMenu(event, btn) {
	        event.stopPropagation();
	        var menu = btn.nextElementSibling;
	        document.querySelectorAll('.student-dropdown.open').forEach(function (openMenu) {
	            if (openMenu !== menu) openMenu.classList.remove('open');
	        });
	        menu.classList.toggle('open');
	    }
	
	    function openRemoveModal(studentId, studentName, studentEmail) {
	        document.querySelectorAll('.student-dropdown.open').forEach(function (menu) {
	            menu.classList.remove('open');
	        });
	        document.getElementById('removeStudentIdInput').value = studentId;
	        var emailPart = studentEmail ? ' (' + studentEmail + ')' : '';
	        document.getElementById('removeStudentSummary').textContent = studentName + emailPart;
	        document.getElementById('removeStudentModal').classList.add('open');
	    }
	
	    function closeRemoveModal() {
	        var modal = document.getElementById('removeStudentModal');
	        if (modal) modal.classList.remove('open');
	    }
	
	    document.addEventListener('click', function () {
	        document.querySelectorAll('.student-dropdown.open').forEach(function (menu) {
	            menu.classList.remove('open');
	        });
	    });
	
	    document.addEventListener('keydown', function (e) {
	        if (e.key === 'Escape') {
	            closeRemoveModal();
	            closeCommentsModal();
	            closeSubmitModal();
	            closeEditAssignmentModal();
	            closeInviteModal();
	        }
	    });
	
	    function handleCommentKeydown(e) {
	        if (e.key === 'Enter' && !e.shiftKey && e.target && e.target.value.trim().length > 0) {
	            e.preventDefault();
	            if (e.target.form) e.target.form.submit();
	        }
	    }
	
	    function openCommentsModal(targetType, targetId, tabName) {
	        var modal = document.getElementById('classCommentsModal');
	        if (!modal) return;

	        cancelReply();
	        var effectiveTab = tabName || activeTabValue || 'stream';
	        var visibleCount = 0;

	        modal.querySelectorAll('.comment-item-card').forEach(function (card) {
	            var match = card.getAttribute('data-comment-target-type') === targetType
	                     && String(card.getAttribute('data-comment-target-id')) === String(targetId);
	            card.style.display = match ? 'block' : 'none';

	            card.querySelectorAll('.comment-edit-form').forEach(function (f) { f.style.display = 'none'; });
	            card.querySelectorAll('.comment-text-pre').forEach(function (p) { p.style.display = 'block'; });

	            if (match) {
	                visibleCount++;
	                card.querySelectorAll('.comment-delete-tab').forEach(function (el) { el.value = effectiveTab; });
	                card.querySelectorAll('.comment-edit-tab').forEach(function (el) { el.value = effectiveTab; });
	            }
	        });

	        var emptyEl = document.getElementById('commentsEmptyState');
	        if (emptyEl) emptyEl.style.display = (visibleCount === 0) ? 'block' : 'none';

	        var form = document.getElementById('commentAddForm');
	        if (form) {
	            var pathPart = (targetType === 'ASSIGNMENT') ? '/assignments/' : '/posts/';
	            form.action = classroomContextPath + '/classroom/' + classroomIdValue + pathPart + targetId + '/comments';
	        }

	        var input = document.getElementById('commentInputField');
	        if (input) input.value = '';

	        modal.classList.add('open');
	        if (input) setTimeout(function () { input.focus(); }, 40);
	    }

	    function replyToComment(parentCommentId, authorName, prefillMention) {
	        var parentInput = document.getElementById('replyParentIdInput');
	        var bar = document.getElementById('replyIndicatorBar');
	        var barText = document.getElementById('replyIndicatorText');
	        var input = document.getElementById('commentInputField');

	        if (parentInput) parentInput.value = parentCommentId;
	        if (barText) barText.textContent = 'Replying to ' + (authorName || 'comment');
	        if (bar) bar.style.display = 'flex';
	        if (input) {
	            input.placeholder = 'Reply to ' + (authorName || 'comment') + '...';
	            if (prefillMention && authorName && input.value.indexOf('@' + authorName) !== 0) {
	                input.value = '@' + authorName + ' ' + input.value;
	            }
	            input.focus();
	        }
	    }

	    function cancelReply() {
	        var parentInput = document.getElementById('replyParentIdInput');
	        var bar = document.getElementById('replyIndicatorBar');
	        var input = document.getElementById('commentInputField');

	        if (parentInput) parentInput.value = '';
	        if (bar) bar.style.display = 'none';
	        if (input) input.placeholder = 'Add class comment...';
	    }
	    function openCommentEdit(commentId) {
	        var textPre = document.getElementById('commentText-' + commentId);
	        var editForm = document.getElementById('commentEditForm-' + commentId);
	        var editInput = document.getElementById('commentEditInput-' + commentId);
	        if (!editForm) return;

	        if (textPre && editInput) {
	            editInput.value = textPre.textContent;
	        }
	        if (textPre) textPre.style.display = 'none';
	        editForm.style.display = 'block';
	        if (editInput) {
	            editInput.focus();
	            editInput.setSelectionRange(editInput.value.length, editInput.value.length);
	        }
	    }

	    function cancelCommentEdit(commentId) {
	        var textPre = document.getElementById('commentText-' + commentId);
	        var editForm = document.getElementById('commentEditForm-' + commentId);
	        if (editForm) editForm.style.display = 'none';
	        if (textPre) textPre.style.display = 'block';
	    }
	
	    function closeCommentsModal() {
	        var modal = document.getElementById('classCommentsModal');
	        if (modal) modal.classList.remove('open');
	    }
	
	    document.addEventListener('DOMContentLoaded', function () {
	        if (initialModalType && initialModalTargetId) {
	            openCommentsModal(initialModalType, initialModalTargetId, activeTabValue);
	        }

	        if (window.location.hash) {
	            var targetId = window.location.hash.substring(1);
	            var targetEl = document.getElementById(targetId);
	            if (targetEl) {
	                targetEl.scrollIntoView({ behavior: 'smooth', block: 'center' });
	                targetEl.classList.add('notif-highlight');

	                if (targetId.indexOf('assignment-') === 0) {
	                    var assignId = targetId.replace('assignment-', '');
	                    var subBox = document.getElementById('teacherSubBox-' + assignId);
	                    if (subBox && !subBox.classList.contains('open')) {
	                        toggleTeacherSubmissions(assignId);
	                    }
	                }

	                setTimeout(function () {
	                    targetEl.classList.remove('notif-highlight');
	                }, 3000);
	            }
	        }
	    });
	
	    var accumulatedFilesDT = (typeof DataTransfer !== 'undefined') ? new DataTransfer() : null;
	
	    function resetSelectedFiles() {
	        if (typeof DataTransfer !== 'undefined') {
	            accumulatedFilesDT = new DataTransfer();
	        }
	        var input = document.getElementById('modal_files');
	        if (input) input.value = '';
	        renderSelectedFilesPreview();
	    }
	
	    function handleMultiFileSelect(input) {
	        if (!accumulatedFilesDT || !input || !input.files) return;
	        for (var i = 0; i < input.files.length; i++) {
	            var f = input.files[i];
	            var exists = false;
	            for (var j = 0; j < accumulatedFilesDT.files.length; j++) {
	                var existing = accumulatedFilesDT.files[j];
	                if (existing.name === f.name && existing.size === f.size) {
	                    exists = true;
	                    break;
	                }
	            }
	            if (!exists) {
	                accumulatedFilesDT.items.add(f);
	            }
	        }
	        input.files = accumulatedFilesDT.files;
	        renderSelectedFilesPreview();
	    }
	
	    function removeSelectedFileAt(index) {
	        if (!accumulatedFilesDT) return;
	        var nextDT = new DataTransfer();
	        for (var i = 0; i < accumulatedFilesDT.files.length; i++) {
	            if (i !== index) {
	                nextDT.items.add(accumulatedFilesDT.files[i]);
	            }
	        }
	        accumulatedFilesDT = nextDT;
	        var input = document.getElementById('modal_files');
	        if (input) input.files = accumulatedFilesDT.files;
	        renderSelectedFilesPreview();
	    }
	
	    function renderSelectedFilesPreview() {
	        var box = document.getElementById('selectedFilesPreview');
	        if (!box) return;
	        box.innerHTML = '';
	        if (!accumulatedFilesDT || accumulatedFilesDT.files.length === 0) return;
	
	        for (var i = 0; i < accumulatedFilesDT.files.length; i++) {
	            (function (idx, file) {
	                var row = document.createElement('div');
	                row.style.cssText = 'display:flex; align-items:center; justify-content:space-between; gap:8px; background:#ffffff; border:1px solid #dadce0; border-radius:6px; padding:5px 9px; font-size:12px;';
	                var isImg = file.type && file.type.indexOf('image/') === 0;
	                var label = document.createElement('span');
	                label.style.cssText = 'overflow:hidden; text-overflow:ellipsis; white-space:nowrap;';
	                label.textContent = (isImg ? '🖼 ' : '📄 ') + file.name + ' (' + Math.max(1, Math.round(file.size / 1024)) + ' KB)';
	
	                var delBtn = document.createElement('button');
	                delBtn.type = 'button';
	                delBtn.textContent = '×';
	                delBtn.title = 'Remove file';
	                delBtn.style.cssText = 'border:none; background:transparent; color:#b3261e; font-size:16px; font-weight:700; cursor:pointer; padding:0 4px; width:auto; margin:0;';
	                delBtn.onclick = function () { removeSelectedFileAt(idx); };
	
	                row.appendChild(label);
	                row.appendChild(delBtn);
	                box.appendChild(row);
	            })(i, accumulatedFilesDT.files[i]);
	        }
	    }
	
	    function openSubmitModal(assignmentId, title, desc, alreadyTurnedIn, isTeacherGraded) {
	        var modal = document.getElementById('submitAssignModal');
	        if (!modal) return;
	
	        var titleEl = document.getElementById('submitModalTitle');
	        var descEl = document.getElementById('submitModalDesc');
	        var alreadyEl = document.getElementById('submitModalAlreadyTurnedIn');
	        var submitForm = document.getElementById('submitAssignForm');
	        var unsubmitForm = document.getElementById('modalUnsubmitForm');
	        var subIdInput = document.getElementById('submitAssignmentIdInput');
	        var unsubIdInput = document.getElementById('unsubmitAssignmentIdInput');
	
	        if (titleEl) titleEl.textContent = title || 'Assignment';
	        if (descEl) {
	            var hasDesc = desc && desc.trim().length > 0;
	            descEl.textContent = hasDesc ? desc : '';
	            descEl.style.display = hasDesc ? 'block' : 'none';
	        }
	        if (subIdInput) subIdInput.value = assignmentId;
	        if (unsubIdInput) unsubIdInput.value = assignmentId;
	
	        if (alreadyEl) {
	            alreadyEl.style.display = alreadyTurnedIn ? 'block' : 'none';
	            alreadyEl.textContent = isTeacherGraded
	                    ? 'This assignment has been graded by your teacher and cannot be unsubmitted.'
	                    : 'Turned in already. Click "Unsubmit" below to remove your submission and submit again.';
	        }
	        if (submitForm) {
	            submitForm.style.display = alreadyTurnedIn ? 'none' : 'block';
	            if (!alreadyTurnedIn) {
	                submitForm.reset();
	                resetSelectedFiles();
	                if (subIdInput) subIdInput.value = assignmentId;
	            }
	        }
	        if (unsubmitForm) {
	            unsubmitForm.style.display = (alreadyTurnedIn && !isTeacherGraded) ? 'flex' : 'none';
	        }
	
	        modal.classList.add('open');
	    }
	
	    function closeSubmitModal() {
	        var modal = document.getElementById('submitAssignModal');
	        if (modal) modal.classList.remove('open');
	    }
	    
	    var gradeSortDesc = true;

	    function getStudentTotalMarks(row) {
	        var inputs = row.querySelectorAll('input[name="marksGiven"]');
	        var sum = 0;
	        var hasMark = false;
	        inputs.forEach(function (inp) {
	            var raw = (inp.value || '').trim();
	            if (raw !== '' && !isNaN(Number(raw))) {
	                sum += Number(raw);
	                hasMark = true;
	            }
	        });
	        return hasMark ? sum : -1;
	    }

	    function sortGradesByNumber() {
	        var table = document.getElementById('gradesTable');
	        if (!table) return;
	        var tbody = table.querySelector('tbody');
	        var rows = Array.from(tbody.querySelectorAll('tr.student-grade-row'));

	        rows.sort(function (a, b) {
	            var scoreA = getStudentTotalMarks(a);
	            var scoreB = getStudentTotalMarks(b);
	            return gradeSortDesc ? (scoreB - scoreA) : (scoreA - scoreB);
	        });

	        rows.forEach(function (r) { tbody.appendChild(r); });

	        var btn = document.getElementById('sortNumberBtn');
	        if (btn) {
	            btn.innerHTML = gradeSortDesc
	                ? 'Sort by number (High to Low) &#9662;'
	                : 'Sort by number (Low to High) &#9652;';
	        }
	        gradeSortDesc = !gradeSortDesc;
	    }
	
	    function openInviteModal(role) {
	        var modal = document.getElementById('inviteModal');
	        if (!modal) return;
	
	        var isTeacherRole = (role === 'teacher');
	        var title = document.getElementById('inviteModalTitle');
	        var desc = document.getElementById('inviteModalDesc');
	        var linkRow = document.getElementById('inviteLinkRow');
	        var roleInput = document.getElementById('inviteRoleInput');
	        var searchInput = document.getElementById('inviteSearchInput');
	        var userInput = document.getElementById('selectedTargetUserId');
	        var submitBtn = document.getElementById('inviteSubmitBtn');
	
	        if (roleInput) roleInput.value = role;
	        if (userInput) userInput.value = '';
	        if (submitBtn) submitBtn.disabled = true;
	        if (searchInput) {
	            searchInput.value = '';
	            filterInviteCandidates();
	        }
	        document.querySelectorAll('.candidate-item').forEach(function (el) { el.classList.remove('selected'); });
	
	        if (title) title.textContent = isTeacherRole ? 'Invite teachers' : 'Invite students';
	        if (desc) desc.style.display = isTeacherRole ? 'block' : 'none';
	        if (linkRow) linkRow.style.display = isTeacherRole ? 'none' : 'flex';
	
	        modal.classList.add('open');
	        if (searchInput) setTimeout(function () { searchInput.focus(); }, 40);
	    }
	
	    function closeInviteModal() {
	        var modal = document.getElementById('inviteModal');
	        if (modal) modal.classList.remove('open');
	    }
	
	    function selectCandidate(el, userId) {
	        document.querySelectorAll('.candidate-item').forEach(function (item) { item.classList.remove('selected'); });
	        el.classList.add('selected');
	        var userInput = document.getElementById('selectedTargetUserId');
	        var submitBtn = document.getElementById('inviteSubmitBtn');
	        if (userInput) userInput.value = userId;
	        if (submitBtn) submitBtn.disabled = false;
	    }
	
	    function filterInviteCandidates() {
	        var input = document.getElementById('inviteSearchInput');
	        var q = (input ? input.value : '').trim().toLowerCase();
	        document.querySelectorAll('.candidate-item').forEach(function (item) {
	            var hay = (item.getAttribute('data-search') || '').toLowerCase();
	            item.style.display = (!q || hay.indexOf(q) !== -1) ? 'flex' : 'none';
	        });
	    }
	
	    function copyClassCode() {
	        var code = '${classroom.classCode}';
	        if (navigator.clipboard && code) navigator.clipboard.writeText(code).catch(function () {});
	    }
	    function toggleNotifDropdown(event) {
	        if (event) event.stopPropagation();
	        var dd = document.getElementById('notifDropdown');
	        if (dd) dd.classList.toggle('open');
	    }

	    document.addEventListener('click', function () {
	        var dd = document.getElementById('notifDropdown');
	        if (dd) dd.classList.remove('open');
	    });
	</script>
</body>
</html>