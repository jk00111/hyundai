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
	initEvent();
	detailView();
	var fileIdVal = $('#lawForm').find('#fileId').val();
	initFile("fileManageDiv", fileIdVal);
});

function detailView(){
	var lawInfoIdx = '${in02VO.lawInfoIdx}';
	if(!fnIsEmpty(lawInfoIdx)){
		var data = fnAjaxAction("/in/selectLawordDtl.hdwp", {lawInfoIdx:lawInfoIdx});
		fn_bind("lawForm", data);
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

	//오늘하루 공지 보지않음 체크박스
	$('input:checkBox').click(function(){
		var id = $(this).attr("id");
		if(id == 'popChk'){
			closeWin();
		}
	});

}


function setCookie(name, value, expiredays) {
	//alert("name:"+name+" value: "+value+" expiredays: "+expiredays);
	var todayDate = new Date();
	todayDate.setDate(todayDate.getDate() + expiredays);
	document.cookie = name + "=" + escape(value) + "; path=/; expires=" + todayDate.toGMTString() + ";"
}

function closeWin() {
	var lawInfoIdx = '${in02VO.lawInfoIdx}';
	setCookie("popup" + lawInfoIdx, "done", 1);//1은 하루동안 새창을 열지 않게 합니다.
	self.close();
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


function popResize(){
	//alert('버전 :'+msieversion());

	var strWidth;
	var strHeight;

	if(window.innerWidth && window.innerHeight && window.outerWidth && window.outerHeight){
		strWidth  =  $('#popWrap').outerWidth() + (window.outerWidth - window.innerWidth);
		strHeight =  $('#popWrap').outerHeight() + (window.outerHeight - window.innerHeight);
	}else{
		var strDocumentWidth = $(document).outerWidth();
		var strDocumentHeight = $(document).outerHeight();
		window.resizeTo(strDocumentWidth, strDocumentHeight);

		var strMenuWidth = strDocumentWidth - $(window).width();
		var strMenuHeight = strDocumentHeight - $(window).Height();

		strWidth  = $('#popWrap').outerWidth() + strMenuWidth;
		strHeight = $('#popWrap').outerHeight() + strMenuHeight;
	}
	if(strWidth < 1100){
		strWidth = 1100;
	}

	window.resizeTo(strWidth, strHeight);

}

</script>
</head>
<body>
<div id="in0201pDiv" class="a4">
	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>법령정보</h6>
			<div class="tbBtnBox">
				<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
				<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
			</div>
		</article>
		<form id="lawForm" name="lawForm" onsubmit="return false;">
			<div style="display: none;">
				<input type="hidden" id="fileId" name="fileId" class="noprint" />
			</div>
		<table class="tb02 mgT20 mgB20">
		<tr>
	    	<th class="wd12p">제목</th>
	    	<td class="wd90p" colspan = "4"><div id="subject"></div></td>
	    </tr>
	    <tr>
	    	<th>법령구분</th>
		   	<td><div id="lawNm"></div></td>
			<th class="wd17p">고시/공고번호</th>
	    	<td><div id="ntfcNo"></div></td>
	   	</tr>
	   	<tr>
	   		<th class="wd15p">고시/공고일</th>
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
		</table>
	<article class="subConStit">
		<h6><span id="lgrfNm"></span>사유</h6>
	</article>
	<table class="tb02 mgT5 mgB5" style="table-layout:fixed;">
	   	<tr>
	    <td style="word-break:break-all; word-wrap:break-word;">
	    	<div id="lgrfReason"></div>
	    </td>
	    </tr>
	</table>
	<article class="subConStit">
		<h6>요약 정리</h6>
	</article>
	<table class="tb02 mgT5 mgB5" style="table-layout:fixed;">
		<tr>
		<td>
			<div id="content"></div>
		</td>
		</tr>
	    <tr>
	    <td>
	    	<div id="fileManageDiv"></div>
	    </td>
	    </tr>
	</table>
	</form>
	</div>
	<div>
		<form name="pop" onsubmit="return false;">
			<p style="text-align: center; vertical-align: middle; padding-top: 10px;">
				<input type="checkbox" name="popChk" id="popChk" value="">
				오늘하루 공지 보지않음 <a href="javascript:history.onclick=closeWin()"></a>
			</p>
		</form>
	</div>
</div>
</body>