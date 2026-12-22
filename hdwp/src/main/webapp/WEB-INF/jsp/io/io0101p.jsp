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
	initForm();
	initEvent();
	detailView();

	var fileIdVal = $('#popForm').find('#fileId').val();
	initFile("fileManageDiv", fileIdVal);

});

function initForm(){
	ajaxComboCheckBoxPopTk("P09001", '${tkawyVO.tkawyIdx}', "popForm");
	ajaxComboCheckBoxPopTk2("P09002", '${tkawyVO.tkawyIdx}', "popForm");
	ajaxComboCheckBoxPopTk3("P09003", '${tkawyVO.tkawyIdx}', "popForm");
	$('#P09001').disabled(true);
	$('#P09002').disabled(true);
	$('#P09003').disabled(true);
	$('#chckCchYn').prop("disabled", true);
	$('#chckPiuYn').prop("disabled", true);
}

function detailView(){
	var tkawyIdx = '${tkawyVO.tkawyIdx}';
	if(!fnIsEmpty(tkawyIdx)){
		var data = fnAjaxAction("/io/selectkawy.hdwp", {tkawyIdx:tkawyIdx});
		data.fileId = data.tkawyFileId;
 	 	//alert(JSON.stringify(data));

 	 	//지도점검, 수거유형, 분석항목
		var checkList = data.checkList;
		delete data.checkList;
		fn_bind("popForm", data);
		//fn_form_bind("popForm", data);

		$.each(checkList, function(idx){
			var etc = checkList[idx].comCode.substr(3, 6);
//			$('#popForm').find("input:checkBox[id='"+checkList[idx].comCode+"']").prop('checked', true);
			//chckBoxSe
//			if(etc == '999'){
//				$('#popForm').find("input[type=text][chkSe='"+checkList[idx].chckBoxSe+"']").val(checkList[idx].etcNm);
//			}
		});

		//지도 체크박스
		if (data.chckCchYn == 'Y') {
			$('#chckCchYn').prop('checked', true);
		}else{
			$('#chckCchYn').prop('checked', false);
		}
		//수거 체크박스
		if (data.chckPiuYn == 'Y') {
			$('#chckPiuYn').prop('checked', true);
		}else{
			$('#chckPiuYn').prop('checked', false);
		}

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
		if(i == 'chckContent'){
			//$('#'+form).find('#'+i).append(value);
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



</script>
</head>
<body>
<div id="in0201pDiv" class="a4">
	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
		<h6>수검현황</h6>
		<div class="tbBtnBox">
			<button type="button" id="ap0901Btn01" class="tbBtn">인쇄</button>
			<button type="button" id="ap0901Btn03" class="tbBtn">닫기</button>
		</div>
		</article>

		<form id="popForm">
		<div style="display: none;">
		   <input type="hidden" id="fileId" name="fileId">
		   <input type="hidden" id="sityIssueIdx" name="tkawyIdx" vlaue="${tkawyVO.tkawyIdx}">
		</div>

		<table class="tb02 mgT20 mgB20">
			<tr>
				<th class=" wd14p">수검일</th>
				<td><div id="tkawyDt"></div></td>
				<th class=" wd10p">해당점</th>
				<td><div id="brofcNm"></div></td>
				<th class="wd12p">점검목적</th>
				<td><div id="tkawyObj"></div></td>
			</tr>
			<tr>
				<th>소속</th>
				<td colspan="3"><div><span id="tkawyInsttNm"></span> / <span id="tkawyInsttTx"></span></div></td>
				<th>점검자</th>
				<td><div id="tkawyNm"></div></td>
			</tr>
			<tr>
				<th>점검구분</th>
				<td colspan="5">
					<input type="checkbox" id="chckCchYn" name="chckCchYn"><span>지도</span>
					<input type="checkbox" id="chckPiuYn" name="chckPiuYn"><span>수거</span>
				</td>
			</tr>
			<tr>
				<th>지도점검</th>
				<td colspan="5"><div id="P09001"></div></td>
			</tr>
			<tr>
				<th>수거유형</th>
				<td colspan="5"><div id="P09002"></div></td>
			</tr>
			<tr>
				<th>분석항목</th>
				<td colspan="5"><div id="P09003"></div></td>
			</tr>
			<tr>
				<th>점검내용</th>
				<td colspan = "7" class="hei150"><div id="chckContent"></div></td>
			</tr>
			<tr>
				<th>수거증첨부</th>
				<td colspan = "5"><div id="fileManageDiv"></div></td>
			</tr>
		</table>
		</form>
	</div>
</div>
</body>