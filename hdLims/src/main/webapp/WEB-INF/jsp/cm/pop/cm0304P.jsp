<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	var dialogFileObj = initFile();
	initEvent(dialogFileObj);
	$("#cm0304Pbtn03").val('닫기');
	$("#popDiaFileInfoForm").find('.ajax-file-upload-progress').hide();
	$("#popDiaFileInfoForm").find('.ajax-upload-dragdrop').hide();      // 파일추가 버튼
	$("#popDiaFileInfoForm").find('.ajax-file-upload-red').hide();  // 삭제등 버튼
});

function initFile(){
	var dialogFileOpt = fileUploadOpt("popDiaFileInfoForm", "fileId", "popDiaFileuploader");
	var dialogFileObj  = $("#popDiaFileuploader").uploadFile(dialogFileOpt);
	return dialogFileObj;
}

function initEvent(dialogFileObj){
	//닫기
	$('#cm0304Pbtn03').click(function() {
		if(dialogFileObj != null)
			dialogFileObj.reset();
		$('#popDialog').dialog( "close" );
	});
}
</script>
<!-- <section class="popupWrap2"> -->
	<!-- 팝업 시작 -->
	<div class="popup2 popContent2">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent2">
		<article class="subConStit">
			<h6>첨부파일</h6>
		</article>
		<form id="popDiaFileInfoForm" name="popDiaFileInfoForm">
			<input type="hidden" id="fileId" name="fileId" value="${fileVO.fileId}" >
			<input type="hidden" id="fileSe" name="fileSe" value="<c:out value='${fileVO.fileSe}'/>">
			<table class="tb02 mgT10 mgB20">
			<tr>
			<td>
			<div id="fileManageDiv">
				<div id="popDiaFileuploader"></div>
				<div id="popDiaFileuploaderOutput" style="overflow-x:hidden; overflow-y: auto;height: 200px;"></div>
			</div>
			</td>
		</tr>
			</table>
		</form>
		<article class="subConStit">
			<div class="tbBtnBox">
				<input type="reset" id="cm0304Pbtn03" value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->
<!-- </section> -->


