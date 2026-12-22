<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=9,chrome=IE9" charset="utf-8">
<title>상세보기</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/printThis.js'/>"></script>
<script type="text/javascript" src="<c:url value='/smartEditor2/js/HuskyEZCreator.js'/>"></script>
<script type="text/javascript">
var delta = 300;
var timer = null;
$(document).ready(function() {
	//alert("impisNonIdx: "+'${in07VO.impisNonIdx}');
	initEvent();
	detailView();

	var fileIdVal = $('#popForm').find('#fileId').val();
	initFile("fileManageDiv", fileIdVal);

});

function detailView(){
	var impisNonIdx = '${in07VO.impisNonIdx}';
	if(!fnIsEmpty(impisNonIdx)){
		var data = fnAjaxAction("/in/selectImpisNon.hdwp", {impisNonIdx:impisNonIdx});
		fn_bind("popForm", data);
	}
}

function initEvent() {

	//인쇄
	$('#ap0901Btn01').click(function (){

		$('#in0201pDiv').printThis({
			loadCSS:["/css/reset.css","/css/theme.css","/css/common.css", "/css/contents.css",
			         "/css/sub.css", "/css/layout.css", "/css/print.css"
			         ]
		});

	});

	//닫기
	$('#ap0901Btn03').click(function (){
		window.close();
	});


}

function fn_bind(form, json){

	for(var i in json){
		var value = (json[i] != null)?json[i]:'';
		if(i == 'content'){
			$('#'+form).find('#'+i).append(value);
		} else if(i == 'lgrfReason'){
			$('#'+form).find('#'+i).append('<pre>'+value+'</pre>');
		}else{
			$('#'+form).find('#'+i).text(value);
			$('#'+form).find("input[name='"+i+"']").val(value);
		}

	}
}

function initFile(divId, fileId){
	var json = fnAjaxAction("/selectFileList.hdwp", {fileId:fileId});
	var html = "";
	if(json != null && json.length > 0){
		for(var idx in json){
			var fileIdx = Number(idx) + 1;
			html += "<a href='/downLoadFile.hdwp?fileId="+json[idx].fileId+"&fileSeq="+json[idx].fileSeq+"' download>";
			html += fileIdx+". "+json[idx].fileNm+"<br>";
			html += "</a>";
		}
		$('#'+divId).html(html);
	}

}

function initFile(divId, fileId){
	var json = fnAjaxAction("/selectFileList.hdwp", {fileId:fileId});
	var html = "";
	if(json != null && json.length > 0){
		for(var idx in json){
			var fileIdx = Number(idx) + 1;
			html += "<a href='/downLoadFile.hdwp?fileId="+json[idx].fileId+"&fileSeq="+json[idx].fileSeq+"' download>";
			html += fileIdx+". "+json[idx].fileNm+"<br>";
			html += "</a>";
		}
		$('#'+divId).html(html);
	}

}



</script>
</head>
<body>
<div id="in0201pDiv" class="a4">
	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
		<h6>수입부적합</h6>
		<div class="tbBtnBox">
			<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
			<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
		</div>
		</article>

		<form id="popForm" name="popForm" onsubmit="return false;">
		<div style="display: none;">
		   <input type="hidden" id="fileId" name="fileId" value="${in07VO.fileId}" >
		   <input type="hidden" id="impisNonIdx" name="impisNonIdx" value="${in07VO.impisNonIdx}">
		</div>
		<table class="tb02 mgT20 mgB20">
			<tr>
		    	<th>제목</th>
		    	<td colspan = "3"><div id="subject"></div></td>
		    </tr>
			<tr>
				<th>공고일자</th>
		    	<td><div id="ntfcDate"></div></td>
		    	<th>소관부처</th>
		    	<td><div id="ministry"></div></td>
		    </tr>
		   	<tr>
		    	<th>부서명</th>
		    	<td><div id="ministryDeptNm"></div></td>
		    	<th>담당자</th>
		    	<td><div id="ministryChrg"></div></td>
		    </tr>
		   	<tr>
		    	<td colspan = "4"><div id="content"></div></td>
		    </tr>
		    <tr>
		    	<th>파일첨부</th>
		    	<td colspan = "3"><div id="fileManageDiv"></div></td>
		    </tr>
		</table>
		</form>




	</div>
</div>
</body>