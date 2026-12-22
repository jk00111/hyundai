<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>이미지 첨부 관리</title>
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
<style type="text/css">
.file_input_div {
	position: relative;
	width: 80px;
	height: 24px;
	overflow:hidden;
/* 	background-color:blue; */
}
.file_input_hidden{
	font-size:29px;
	position: absolute;
	right:0px;
	top:0px;
	opacity:0;
	filter:alpha(opacity=0);
	-ms-filter:alpha(opacity=0);
	cursor:pointer;
}
a:link {
	color:green;
}
a:hover {
	color:red;
	font-weight: bold;
	cursor: pointer;
}
</style>
<script type="text/javascript">
$(document).ready(function() {
	initBtnDivSet();
	//최초조회
	initSearchImgFile();
	//이미지 첨부
	initFileChange();
	//버튼 이벤트
	initBtnEvent();

	//파일업로드 버튼 hide
	if('${sc01ImgVO.editable}' == 'false') {
		$('.tbBtn').hide();
		$('#sc0101Pbtn02').show();
	}
	if('${sc01ImgVO.chekProgsSeq}' == '1') {
		$('#img4Form').find('#fileUpDiv').hide();
		$('#img5Form').find('#fileUpDiv').hide();
		$('#img6Form').find('#fileUpDiv').hide();

		$('#img4Form').find('#delImg').hide();
		$('#img5Form').find('#delImg').hide();
		$('#img6Form').find('#delImg').hide();
	} else {
		$('#img1Form').find('#fileUpDiv').hide();
		$('#img2Form').find('#fileUpDiv').hide();
		$('#img3Form').find('#fileUpDiv').hide();

		$('#img1Form').find('#delImg').hide();
		$('#img2Form').find('#delImg').hide();
		$('#img3Form').find('#delImg').hide();
	}
});
function initBtnDivSet () {
	$('.btnDiv').hide();
}
function initSearchImgFile () {
	var data = $("#addImgPopForm").serializeFormJSON();
	var json = fnAjaxAction('selectChekLstFileList.hdwp', data);

	if(!fnIsEmpty(json)) {
		for(var i in json) {
			var seq = json[i].itmSeq;
			var chekProgsSeq = json[i].chekProgsSeq;
			$('#img'+seq+'Form').find('#chekImgExplnDesc'+seq).html(json[i].chekImgExplnDesc);
			$('#img'+seq+'Form').find('#fileNm').html(json[i].chekImgOgnFileNm);

			if(json[i].chekImgOgnFileNm != undefined)
				fnImgFileView(seq, chekProgsSeq);
		}
	}
}
function fnImgFileView (seq, chekProgsSeq) {
	var data = $("#addImgPopForm").serializeFormJSON();
	data.itmSeq = seq;
	if(fnIsEmpty(chekProgsSeq)) {
		if(seq == 1 || seq == 2 || seq == 3)
			data.chekProgsSeq = 1;
		else
			data.chekProgsSeq = 2;
	} else
		data.chekProgsSeq = chekProgsSeq;

	data.random = Math.random();
	var str = $.param(data);

	$('#img'+seq+'Form').find('#imgView').attr('src', 'chekLstImgView.hdwp?' + str);
	$('#img'+seq+'Form').find('.btnDiv').show();
}
//***********************************************************************
function initFileChange () {
	$('#img1Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 1, this.files[0].size);
	});
	$('#img2Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 2, this.files[0].size);
	});
	$('#img3Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 3, this.files[0].size);
	});
	$('#img4Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 4, this.files[0].size);
	});
	$('#img5Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 5, this.files[0].size);
	});
	$('#img6Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 6, this.files[0].size);
	});
}
function fnImgFileUpload(name, seq, fileSize) {
	if (!fnIsEmpty(name)) {
		name = name.substring(name.lastIndexOf('\\') + 1);
		var preFileNm = $('#img'+seq+'Form').find('#fileNm').html();
		var filePoint = name.substring(name.lastIndexOf('.')+1, name.length).toLowerCase();
		if($.inArray(filePoint, ["gif", "png", "jpg", "jpeg"]) == -1) {
			alert("이미지 파일만 업로드 가능합니다.");
			$('#img'+seq+'Form').find('#imgFile').val(null);
		} else {
			//이미지 사이즈 체크
			if(parseInt(fileSize) > 7000000) {
				alert("이미지 크기가 초과되었습니다. 7,000KB이하로 등록해주세요.");
				$('#img'+seq+'Form').find('#imgFile').val(null);
				return;
			}
			if(preFileNm != "첨부파일이 없습니다.") {
				alert("이미 등록된 이미지가 있습니다. 기존 이미지 삭제 후 저장할 수 있습니다.")
					return;
			}
			$('#img'+seq+'Form').find('#fileNm').html(name);
			var returnVal = fileUpload(seq);
			console.log(returnVal);
			if(!fnIsEmpty(returnVal) && !fnIsEmpty(returnVal.itmSeq))
				fnImgFileView(returnVal.itmSeq, returnVal.chekProgsSeq);
		}
	}
}
function fileUpload (seq) {
	var formData = new FormData($('#img'+seq+'Form')[0]);
	formData.append("chekTyCd", $('#chekTyCd').val());
	formData.append("chekRegSeq", $('#chekRegSeq').val());
	formData.append("chekDt", $('#chekDt').val());
	formData.append("chekObjCd", $('#chekObjCd').val());
	formData.append("chekObjSeq", $('#chekObjSeq').val());
	formData.append("chekProgsSeq", $('#chekProgsSeq').val());
	formData.append("chekItmJ1LvlCd", $('#chekItmJ1LvlCd').val());
	formData.append("chekItmJ2LvlCd", $('#chekItmJ2LvlCd').val());
	formData.append("chekItmJ3LvlCd", $('#chekItmJ3LvlCd').val());
	formData.append("chekItmJ4LvlCd", $('#chekItmJ4LvlCd').val());
	formData.append("chekItmJ5LvlCd", $('#chekItmJ5LvlCd').val());

	var returnVal = fnFileAjaxAction('chekLstFileUpload.hdwp', formData);
	return returnVal;
}
function fnDownloadImg (seq) {
	var textValue = $('#img'+seq+'Form').find('#fileNm').html();
	if(textValue == "첨부파일이 없습니다.")
		return;
	var data = $("#addImgPopForm").serializeFormJSON();
	data.itmSeq = seq;
	var str = $.param(data);
	data.random = Math.random();
	//$('#img'+seq+'Form').find('#downImg').prop('href', "chekLstDownLoadFile.hdwp?"+str);
	location.href="chekLstDownLoadFile.hdwp?"+str;
}
function fnDelImg (seq) {
	if(!confirm("이미지를 삭제하시겠습니까?"))
		return;

	//alert(seq)
	var data = $("#addImgPopForm").serializeFormJSON();
	data.itmSeq = seq;

	//var returnVal = fnFileAjaxAction('chekLstDeleteFile.hdwp', formData);
	var json = fnAjaxAction('chekLstDeleteFile.hdwp', data);
	$('#img'+seq+'Form').find('#imgView').attr('src', '');
	$('#img'+seq+'Form').find('#fileNm').html("첨부파일이 없습니다.");
	$('#img'+seq+'Form').find('.btnDiv').hide();

	$('#img'+seq+'Form').find('#imgFile').replaceWith(
			$('#img'+seq+'Form').find('#imgFile').val("").clone(true)
	);
}
function initBtnEvent() {
	$('#img1Form').find('#downImg').click(function(){
		fnDownloadImg(1);
	});
	$('#img2Form').find('#downImg').click(function(){
		fnDownloadImg(2);
	});
	$('#img3Form').find('#downImg').click(function(){
		fnDownloadImg(3);
	});
	$('#img4Form').find('#downImg').click(function(){
		fnDownloadImg(4);
	});
	$('#img5Form').find('#downImg').click(function(){
		fnDownloadImg(5);
	});
	$('#img6Form').find('#downImg').click(function(){
		fnDownloadImg(6);
	});
	$('#img1Form').find('#delImg').click(function(){
		fnDelImg(1);
	});
	$('#img2Form').find('#delImg').click(function(){
		fnDelImg(2);
	});
	$('#img3Form').find('#delImg').click(function(){
		fnDelImg(3);
	});
	$('#img4Form').find('#delImg').click(function(){
		fnDelImg(4);
	});
	$('#img5Form').find('#delImg').click(function(){
		fnDelImg(5);
	});
	$('#img6Form').find('#delImg').click(function(){
		fnDelImg(6);
	});
	//닫기버튼
	$('#sc0101Pbtn02').click(function(){
		var returnVal = ' ';
		$('.ajax-file-upload-filename').each(function(){
			if($(this).html() != '첨부파일이 없습니다.')
				returnVal = 'Y';
		});
		window.opener.fnRetunValueAddImgCnt(returnVal, '${sc01ImgVO.rowIndex}');
		window.close();
	});

	//저장버튼
	$('#sc0101Pbtn01').click(function(){
		//이미지 DESC 저장
		var list = [];
		$('textarea[name="chekImgExplnDesc"]').each(function() {
			var id = $(this).prop("id");
			var sVal = $('#' + id).val();
			if(!fnIsEmpty(sVal)) {
				var data = {};
				data.chekImgExplnDesc = sVal;
				data.itmSeq = id.replaceAll("chekImgExplnDesc", "");
				list.push(data);
			}
		});
		var descSave = $("#addImgPopForm").serializeFormJSON();
		if(list.length > 0) {
			descSave.saveSc01VOLst = list;
			//alert(JSON.stringify(descSave));
			//DB 전송
			var returnVal = fnAjaxAction2('saveChekImgExplnDesc.hdwp', JSON.stringify(descSave), 'POST');
			if(Math.abs(returnVal) > 0) {
				alert("저장되었습니다.");
				$('#sc0101Pbtn02').click();
			}
		} else {
			alert("저장되었습니다.");
			$('#sc0101Pbtn02').click();
		}
	});
}
//area엔터키 replace
String.prototype.replaceAll = function(target, replacement) {
	var reg = new RegExp(target, 'g');
	return this.replace(reg, replacement);
}
</script>
</head>
<body>
<div class="subPopInner subPopInner01">
	<form id="addImgPopForm" name="addImgPopForm" onsubmit="return false;">
		<input type="hidden" id="chekTyCd" name="chekTyCd" value="${sc01ImgVO.chekTyCd}"/>
		<input type="hidden" id="chekRegSeq" name="chekRegSeq" value="${sc01ImgVO.chekRegSeq}"/>
		<input type="hidden" id="chekDt" name="chekDt" value="${sc01ImgVO.chekDt}"/>
		<input type="hidden" id="chekObjSeq" name="chekObjSeq" value="${sc01ImgVO.chekObjSeq}"/>
		<input type="hidden" id="chekProgsSeq" name="chekProgsSeq" value="${sc01ImgVO.chekProgsSeq}"/>
		<input type="hidden" id="chekObjCd" name="chekObjCd" value="${sc01ImgVO.chekObjCd}"/>
		<input type="hidden" id="chekItmJ1LvlCd" name="chekItmJ1LvlCd" value="${sc01ImgVO.chekItmJ1LvlCd}"/>
		<input type="hidden" id="chekItmJ2LvlCd" name="chekItmJ2LvlCd" value="${sc01ImgVO.chekItmJ2LvlCd}"/>
		<input type="hidden" id="chekItmJ3LvlCd" name="chekItmJ3LvlCd" value="${sc01ImgVO.chekItmJ3LvlCd}"/>
		<input type="hidden" id="chekItmJ4LvlCd" name="chekItmJ4LvlCd" value="${sc01ImgVO.chekItmJ4LvlCd}"/>
		<input type="hidden" id="chekItmJ5LvlCd" name="chekItmJ5LvlCd" value="${sc01ImgVO.chekItmJ5LvlCd}"/>
		<input type="hidden" id="chekImgPathNm" name="chekImgPathNm" value="${sc01ImgVO.chekImgPathNm}"/>
		<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
		<input type="hidden" id="chekImgPathNm" name="chekImgPathNm" value="${sc01ImgVO.chekImgPathNm}"/>
	</form>

	<article class="subConStit psR psL8">
	<h6>지적사항 이미지</h6>
	<div class="tbBtnBox mgR17">
		<button id="sc0101Pbtn01" class="tbBtn">저장</button>
		<button id="sc0101Pbtn02" class="tbBtn">닫기</button>
	</div>
	</article>
	<div class="w100p" style="background: red; border: 5px">


		<form id="img1Form" name="img1Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="1"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc1" name="chekImgExplnDesc"></textarea>
			</div>
		</form>

		<form id="img2Form" name="img2Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="2"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc2" name="chekImgExplnDesc"></textarea>
			</div>
		</form>

		<form id="img3Form" name="img3Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="3"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc3" name="chekImgExplnDesc"></textarea>
			</div>
		</form>

	</div>

	<div class="w100p psR psT10">

		<article class="subConStit psR psL8">
		<h6>개선사항 이미지</h6>
		</article>

		<form id="img4Form" name="img4Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;" class="mgT35">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="4"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc4" name="chekImgExplnDesc"></textarea>
			</div>
		</form>

		<form id="img5Form" name="img5Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;" class="mgT35">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="5"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc5" name="chekImgExplnDesc"></textarea>
			</div>
		</form>

		<form id="img6Form" name="img6Form" onsubmit="return false;">
			<div id="img" style="width: 32%; float: left; margin-left: 1%;" class="mgT35">
				<img id="imgView" width="100%" height="200px" class="conLine"/>
		    	<input type="hidden" id="itmSeq" name="itmSeq" value="6"/>
		    	<div class="mgB3" style="float: left">
			    	<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
				</div>
		    	<div class="btnDiv mgT5" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    	<div class="file_input_div mgT5" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
		    	<textarea class="mgT5" style="min-height: 20px" id="chekImgExplnDesc6" name="chekImgExplnDesc"></textarea>
			</div>
		</form>
	</div>
</div>
</body>