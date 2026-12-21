<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initBtn();
});
function initGrid() {

}
function initBtn() {

}
</script>
<div id="subWrap">
	<div id="ad0401Mdiv">
		<article class="subConStit">
		<h6>유전자 분석</h6>
		<div class="tbBtnBox">
			<button type="button" id="ad0401Mbtn01" class="tbBtn">조회</button>
		</div>
		</article>
		<form id="ad0401MsearchForm" name="ad0401MsearchForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th>접수번호</th>
					<td>
					</td>
					<th>의뢰구분</th>
					<td>
					</td>
					<th>의뢰자</th>
					<td>
					</td>
				</tr>
				<tr>
					<th>제목</th>
					<td>
					</td>
					<th>의뢰업체명</th>
					<td>
					</td>
					<th>의뢰일자</th>
					<td>
					</td>
				</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_ad0401M" class="mgT5 w100p gridResize"></div>
		</form>
	</div>
</div>