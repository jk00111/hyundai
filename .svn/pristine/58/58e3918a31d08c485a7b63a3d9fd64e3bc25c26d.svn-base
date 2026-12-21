<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	initGrid03();
	btnEvent();
});

// 그리드 초기세팅
function initGrid03(){
	var columnLayout = [
					{ dataField : "rgst1No", headerText : "ISO/IEC 17025 요건번호", width : 150},
	            	{ dataField : "rqst2No", headerText : "ISO/IEC 17020 요건번호", width : 150 },
	            	{ dataField : "content", headerText : "직무내용", width : 140 },
	            	{ dataField : "lstApprNm", headerText : "최종결재권자"},
	            	{ dataField : "rsfcDoc", headerText : "직무수행 관련문서"},
	            	{ dataField : "", headerText : "직무 대행자"}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

}
function btnEvent(){
	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap03", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_wrap03", false, {});
	});
}
</script>
<div id="mg0103Div">
	<article class="subConStit">
		<h6>직무기술서</h6>
		<div class="tbBtnBox">
		<button id="BtnExcel" class="tbBtn">엑셀</button>
		</div>
	</article>
		<div id="grid_wrap03" class="gridResize "></div>
</div>