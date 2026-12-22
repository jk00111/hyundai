<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>파일첨부</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.form.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.message.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var FileObj;
$(document).ready(function() {
	saveForm.fileId.value = '${lm01VO.fileId}';
	initFile();
	initEvent();

});

function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileObj  = $("#fileuploader").uploadFile(FileOptions);

}
function initEvent(){
	//저장
	$('#pop01Btn').click( async function() {
		await FileObj.startUpload();
		delay = setTimeout(fileIdReturn,1000);
	});
}
function fileIdReturn(){
	var cnt = 0;
	$(".ajax-file-upload-statusbar").each(function(){
		cnt++;
	});
	if(cnt > 0)
		cnt = $("#saveForm").find("#fileId").val();

	window.opener.getReturnValue({fileId:$("#saveForm").find("#fileId").val(), fileIdChk:cnt});
 	window.close();
}

</script>
</head>
<body>
	<div id="popWLMp" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>첨부파일 업로드</h6>
		</article>
		<form id="saveForm" >
			<input type="hidden" id="fileId" name="fileId" >
			<input type="hidden" id="fileSe" name="fileSe" value="LM01">

			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>첨부파일</th>
			<td>
			<div id="fileManageDiv">
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
			</div>
			</td>
		</tr>
			</table>
		</form>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn"  class="tbBtn">저장</button>
			</div>
		</article>
	</div>
</body>