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
	//alert("sityIssueIdx: "+'${in01VO.sityIssueIdx}');
	initEvent();
	detailView();

	var fileIdVal = $('#popForm').find('#fileId').val();
	initFile("fileManageDiv", fileIdVal);

});

function detailView(){
	var sityIssueIdx = '${in01VO.sityIssueIdx}';
	if(!fnIsEmpty(sityIssueIdx)){
		var data = fnAjaxAction("/in/selectIssue.hdwp", {sityIssueIdx:sityIssueIdx});
		fn_bind("popForm", data);
	}
}


$(window).load(function(){
//	popResize();
});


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
		<h6>위생이슈</h6>
		<div class="tbBtnBox">
			<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
			<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
		</div>
		</article>

		<form id="popForm" name="popForm" onsubmit="return false;">
		<div style="display: none;">
		   <input type="hidden" id="fileId" name="fileId" value="${in01VO.fileId}" >
		   <input type="hidden" id="sityIssueIdx" name="sityIssueIdx" vlaue="${in01VO.sityIssueIdx}">
		</div>
		<table class="tb02 mgT20 mgB20">
			<tr>
		    <th>작성자</th>
		    <td><div id="userNm"></div></td>
		   	</tr>
			<tr>
		    <th>제목</th>
		    <td><div id="subject"></div></td>
			</tr>
		   	<tr>
		    <td colspan = "2"><div id="content"></div></td>
		    <tr>
		    </tr>
			<tr>
			<th>첨부파일</th>
		    <td><div id="fileManageDiv"></div></td>
		    </tr>
		</table>

		</form>
	</div>
</div>
</body>