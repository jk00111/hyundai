<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd60p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>첨부파일 업로드</h6>
		</article>
		<form id="popFileInfoForm" name="popFileInfoForm">
			<input type="hidden" id="fileId" name="fileId" value="${fileVO.fileId}" >
			<input type="hidden" id="fileSe" name="fileSe" value="<c:out value='${fileVO.fileSe}'/>">
			<input type="hidden" id="objId" name="objId" value="<c:out value='${fileVO.objId}'/>">
			<input type="hidden" id="editYn" name="editYn" value="<c:out value='${fileVO.editYn}'/>">
			<table class="tb02 mgT10 mgB20">
			<tr>
			<td>
			<div id="fileManageDiv">
				<div id="popFileuploader">파일추가</div>
				<div id="popFileuploaderOutput" style="/* border: solid 2px #2fa1d4; */overflow-x:hidden; overflow-y: auto;height: 200px;"></div>
			</div>
			</td>
		</tr>
			</table>

		</form>
		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn"  class="tbBtn">저장</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	$('.popContent').css('left',"200px");
	var fileObj = initFile();
	initEvent(fileObj);
	var editYn = $("#popFileInfoForm").find('#editYn').val();
	if(editYn != 'Y'){
		$("#pop02Btn").hide();
		$("#pop03Btn").val('닫기');
		$("#popFileInfoForm").find('.ajax-file-upload-progress').hide();
		$("#popFileInfoForm").find('.ajax-upload-dragdrop').hide();      // 파일추가 버튼
		$("#popFileInfoForm").find('.ajax-file-upload-red').hide();  // 삭제등 버튼
	}
});

function initFile(){

	var fileOpt = fileUploadOpt("popFileInfoForm", "fileId", "popFileuploader");
	fileOpt.autoSubmit = false;
	var fileObj  = $("#popFileuploader").uploadFile(fileOpt);
	return fileObj;
}

function initEvent(fileObj){

	var saveCallBack = function (data){

		if(typeof popFileSaveReturn === 'function'){
			popFileSaveReturn(data);
			$('#pop03Btn').click();
		}
	};

	//저장
	$('#pop02Btn').click(function() {
		var data = $("#popFileInfoForm").serializeFormJSON();
		fileObj.callBack = saveCallBack(data);
		fileObj.startUpload();
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



