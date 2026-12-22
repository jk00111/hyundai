<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>상세보기</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.jqeury.plugin.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/printThis.js'/>"></script>
<script type="text/javascript" src="<c:url value='/smartEditor2/js/HuskyEZCreator.js'/>"></script>
<script type="text/javascript">
var delta = 300;
var timer = null;
$(document).ready(function() {

	var qnaIdx = '${qnaVO.qnaIdx}';
	//alert("qnaIdx: "+'${qnaVO.qnaIdx}');

	initEvent();
	detailView();
	//questFileId  fileManageDiv
	//answerFileId fileManageDiv2
	var questFileId = $('#popForm').find('#questFileId').val();
	//alert("questFileId"+questFileId);
	initFile("fileManageDiv", questFileId);

	var answerFileId = $('#popForm').find('#answerFileId').val();
	//alert("answerFileId"+answerFileId);
	initFile("fileManageDiv2", answerFileId);
	//initFile("fileManageDiv", fileIdVal);

});

function detailView(){
	var qnaIdx = '${qnaVO.qnaIdx}';
	if(!fnIsEmpty(qnaIdx)){
		var data = fnAjaxAction("/qa/selectQna.hdwp", {qnaIdx:qnaIdx});
		//alert(JSON.stringify(data));
		//data.fileId = data.fileId;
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
		if(i == 'questContent' || i == 'answerContent'){
			$('#'+form).find('#'+i).append('<pre style="white-space:pre-wrap;">'+value+'</pre>');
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
		<h6>질의답변</h6>
		<div class="tbBtnBox">
			<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
			<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
		</div>
		</article>

		<form id="popForm">
		<div style="display: none;">
			<input type="hidden" id="questFileId"  name="questFileId"   value="${qnaVO.questFileId}" />
			<input type="hidden" id="answerFileId" name="answerFileId"  value="${qnaVO.answerFileId}" />
		   	<input type="hidden" id="sityIssueIdx" name="qnaIdx" vlaue="${qnaVO.qnaIdx}">
		</div>



		<table class="tb02 mgT20 mgB20">
			<tr>
				<th class="wd15p">의뢰부서</th>
				<td class="wd30p"><div id="reqDeptNm"></div></td>
				<th class="wd10p">의뢰자</th>
				<td><div id="reqUserNm"></div></td>
				<th class="wd14p">답변담당자</th>
				<td><div id="answerUserNm"></div></td>
			</tr>
			<tr>
				<th class="wd15p">영업의 종류</th>
				<td class="wd30p"><div id="banKndNm"></div></td>
				<th class="wd10p">브랜드</th>
				<td><div id="brandNm"></div></td>	
				<th class="wd10p">답변일</th>
				<td><div id="answerDt"></div></td>			
			</tr>
			<tr>
				<th class="wd15p">질의 제목</th>
				<td colspan = "5"><div id="questSubject"></div></td>
			    
			</tr>
			<tr>
				<th class="wd15p">질의</th>
				<td colspan = "5"><div id="questContent"></div></td>
			</tr>
			<tr>
				<th class="wd15p">질의파일</th>
				<td colspan = "5">
					<div id="fileManageDiv"></div>
			    </td>
			</tr>
			<tr class="step1">
				<th class="wd15p">답변</th>
				<td colspan = "5" ><div id="answerContent"></div></td>
			</tr>
			<tr class="step1">
				<th class="wd15p">답변첨부</th>
				<td colspan = "5"><div id="fileManageDiv2"></div></td>
			</tr>
		</table>


		</form>
	</div>
</div>
</body>