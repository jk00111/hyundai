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
	var complainIdx = '${cpVO.complainIdx}';
	//alert("complainIdx: "+'${cpVO.complainIdx}');
	initForm();
	initEvent();
	detailView();

	var fileIdVal = $('#popForm').find('#fileId').val();
	//alert("fileIdVal"+fileIdVal);
	initFile("fileManageDiv", fileIdVal);

});

function initForm(){
	ajaxComboCheckBoxPop("P14001", '${cpVO.complainIdx}', "popForm");
	ajaxComboCheckBoxPop2("P14002", '${cpVO.complainIdx}', "popForm");
	$('#P14001').disabled(true);
	$('#P14002').disabled(true);
}

function detailView(){
	var complainIdx = '${cpVO.complainIdx}';
	if(!fnIsEmpty(complainIdx)){
		var data = fnAjaxAction("/cp/selectComplain.hdwp", {complainIdx:complainIdx});
		data.fileId = data.fileId;
		//검체구분, Claim 사항
		var checkList = data.checkList;
		delete data.checkList;
		//fn_form_bind("popForm", data);
		fn_bind("popForm", data);
		$.each(checkList, function(idx){
			var etc = checkList[idx].comCode.substr(3, 6);
//			$('#popForm').find("input:checkBox[id='"+checkList[idx].comCode+"']").prop('checked', true);
//			if(etc == '999'){
//			$('#popForm').find("input[type=text][chkSe='"+checkList[idx].chckBoxSe+"']").val(checkList[idx].etcNm);
//			}
		});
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
			$('#'+form).find('#'+i).append('<pre style="white-space:pre-wrap;">'+value+'</pre>');
			//$('#'+form).find('#'+i).append(value);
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
		<h6>클레임</h6>
		<div class="tbBtnBox">
			<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
			<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
		</div>
		</article>

		<form id="popForm">
		<div style="display: none;">
		   <input type="hidden" id="fileId" name="fileId" value="${cpVO.fileId}" >
		   <input type="hidden" id="sityIssueIdx" name="sityIssueIdx" vlaue="${cpVO.complainIdx}">
		</div>

		<table class="tb02 mgT20 mgB20">
			<tr>
				<th class="wd19p">해당점</th>
				<td><div id="brofcNm"></div></td>
				<th class="wd12p">의뢰부서</th>
				<td><div id="reqDeptNm"></div></td>
				<th class="wd10p">의뢰자</th>
				<td><div id="reqUserNm"></div></td>
			</tr>
			<tr>
				<th>접수일자</th>
				<td><div id="complainDt"></div></td>
				<th class="wd12p">브랜드명</th>
				<td><div id="brandNm"></div></td>
				<th class="wd10p">품목명</th>
				<td><div id="prdlstNm"></div></td>
			</tr>
			<tr>
				<th>검체구분</th>
				<td colspan="5"><div id="P14001"></div></td>
			</tr>
			<tr>
				<th>Claim 사항</th>
				<td colspan="5"><div id="P14002"></div></td>
			</tr>
			<tr>
				<th>Claim 내용</th>
				<td colspan = "7"><div id="content"></div></td>
			</tr>
			<tr>
				<th>파일첨부</th>
				<td colspan = "7"><div id="fileManageDiv"></div></td>
			</tr>
		</table>
		</form>
	</div>
</div>
</body>