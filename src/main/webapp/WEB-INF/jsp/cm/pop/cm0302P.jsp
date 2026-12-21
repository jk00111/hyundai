<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd90p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>첨부파일 업로드</h6>
		</article>		
			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>첨부파일</th>
			<td>
			<div id="fileManageDiv">
					<div id="popFileuploader">파일추가</div>
					<div id="popFileuploaderOutput"></div>
			</div>
			</td>
		</tr>
			</table>
			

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

<script type="text/javascript">
$(document).ready(function() {
	var fileObj = null;
	initFile();
	initEvent();

});
function initFile(){
	
	var fileOptions = fileUploadOpt("ar01InfoForm", "fileId2", "popFileuploader");

	fileObj  = $("#popFileuploader").uploadFile(fileOptions);

}
function initEvent(){

	//저장
	$('#pop02Btn').click(function() {
		
	fileObj.startUpload();
		
		//	alert(fileSeqKey);
			$('#pop03Btn').click();
		
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



