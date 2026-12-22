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
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<style type="text/css">
/* 커스텀 바 렌더러 스타일 정의 */
.my-custom-bar {
	background: linear-gradient(to left, #78EAFF, #50B8CF);
}
</style>
<script type="text/javascript">
var delta = 300;
var timer = null;
$(document).ready(function() { //ready

	initGrid();
	initEvent();
	initGridResize(window);
	initData();

	var btnFlag = '${apprVO.btnFlag}';
	if(btnFlag == 'Y'){
		$('#ap0905Btn01').show();
		$('#ap0905Btn02').show();
	}else{
		$('#ap0905Btn01').hide();
		$('#ap0905Btn02').hide();
	}

});

$(window).load(function(){
//	popResize();
});

function initGrid(){
	var columnLayout = [
						{ dataField : "apprId",        headerText : "결재ID", visible : false} ,
						{ dataField : "keyId",        headerText : "업무KeyIdx", visible : false} ,
						{ dataField : "apprSe",        headerText : "구분", visible : false} ,
						{ dataField : "apprSeNm",        headerText : "구분"} ,
						{ dataField : "apprStep",        headerText : "결재단계",
							renderer : {
								type : "BarRenderer",
								min : 0,
								max : 100,
								style : "my-custom-bar",
								showLabel: false
							},
							expFunction : function(rowIndex, columnIndex, item, dataField) {
								return Number(item.apprDegree/item.maxApprNo * 100);
							},
							showLabel: false
						},
						{ dataField : "degree",        headerText : "차수",
							labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
								var apprNo = (item.apprDegree == null)?0:item.apprNo;
								var maxApprNo = (item.maxApprNo == null)?0:item.maxApprNo;
								return apprNo+' / '+maxApprNo
							}
						},
						{ dataField : "apprUserNm",  headerText : "결재자"} ,//질의제목
						{ dataField : "subject",  headerText : "제목", width:"30%",style:"tbLft", visible : false} ,//질의제목
						{ dataField : "apprDate",        headerText : "기안일자"} ,
						{ dataField : "rafterNm",        headerText : "기안자"} ,
						{ dataField : "rtnReas",  headerText : "코멘트", width:"20%",style:"tbLft"} ,
						{ dataField : "rafter",        headerText : "기안자", visible : false} ,
						{ dataField : "apprDt",        headerText : "결재일자"} ,
						{ dataField : "apprUserId",        headerText : "결재자"} ,
						{ dataField : "codeName",        headerText : "진행상황"} ,
						{ dataField : "apprDegree",        headerText : "현재진행차수", visible : false},
						{ dataField : "maxApprNo",        headerText : "총단계", visible : false}
	                   ];
	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호",
		height:130
    });


}

function initEvent() {

	//결재
	$('#ap0905Btn01').click(function (){
		var data = getApprStatData(1);
		if(!confirm('승인하시겠습니까.')){
    		return;
    	}
		var retVal = fnAjaxAction2("saveApprState.hdwp", JSON.stringify(data), 'POST');
		if(retVal == 1){
			alert('승인되었습니다.');
			if(typeof window.opener.popRuturn === 'function'){
				window.opener.popRuturn();
			};
			window.close();
		}else{
			alert('실패');
		}

	});

	//반려
	$('#ap0905Btn02').click(function (){
		var data = getApprStatData(2);
		if(fnIsEmpty($("#rtnReas").val())) {
    		alert("반려사유을 입력하세요.");
    		$("#rtnReas").focus();
    		return;
    	}
		if(!confirm('반려하시겠습니까.')){
    		return;
    	}
		var retVal = fnAjaxAction2("saveApprState.hdwp", JSON.stringify(data), 'POST');
		if(retVal == 1){
			alert('반려되었습니다.');
			if(typeof window.opener.popRuturn === 'function'){
				window.opener.popRuturn();
			};
			window.close();
		}
	});

	//닫기
	$('#ap0905Btn03').click(function (){
		window.close();
	});


	//선택
	$('#cm1301Btn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_labUser");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {userId:selectedItems[0].item.userId,userNm:selectedItems[0].item.userNm};
			window.opener.getReturnAnswerValue(returnValue);
			window.close();
		}
	});
}

/**
 * num : 1(결재),2(반려)
 */
function getApprStatData(num){
	var data = {list:null};
	var appr = $("#apprStateForm").serializeFormJSON();
	switch(num){
		case 1://결재
			appr.prosState = 'P04001'; //승인
			appr.etc	   = appr.comment;
			break;
		case 2://반려
			appr.prosState = 'P04002'; //반려
			appr.rtnReas   = appr.rtnReas;
			break;
		default: break;
	}
	var array = [];
	array.push(appr);
	data.list = array;
	return data;
}



function initGridResize(obj){
	$(obj).on('resize', function (){
		//AUIGrid.resize("#grid_wrap");
		clearTimeout(timer);
		timer = setTimeout(gridResize, delta);
	});

	obj.addEventListener('resize', function(){
		clearTimeout(timer);
		timer = setTimeout(gridResize, delta);
	}, false);
}

function gridResize(){
	$('.gridResize').each(function(){
		var domId = $(this).attr('id');
		AUIGrid.resize("#"+domId);
	});
}

function initData(callback){
	var keyIdNm = '${apprVO.keyIdNm}';
	var keyId   = '${apprVO.keyId}';
	var apprId = '${apprVO.apprId}';
	var apprSeq = '${apprVO.apprSeq}';
	var apprNo  = '${apprVO.apprNo}';
	var querStr = keyIdNm+'='+keyId;

	var json = fnAjaxAction("/qa/selectQnaApproval.hdwp", querStr);

	//var smsStr = fnAjaxAction("/ap/smsInfo.hdwp", 'smsId='+json.smsId);
	//alert(JSON.stringify(json2));

	fn_search_grid_data("apprInfo.hdwp", "#grid_wrap", json);
	//$('#smsInfo').text(smsStr);

	initFile("fileManageDiv",json.questFileId);
	initFile("fileManageDiv2",json.answerFileId);


	//alert(JSON.stringify(json));
	fn_bind("infoForm", json);
	fn_bind("infoFormSubject", json);
	json.apprSeq= apprSeq;
	json.apprNo = apprNo;
	fn_form_bind("apprStateForm", json);
	var alertId = infoForm.alertId.value;
	var json2 = fnAjaxAction("/ap/alertInfo.hdwp", 'alertId='+alertId);
	$('#alertInfo').html(json2.apprVO.alertInfo);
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

function fn_bind(form, json){
	for(var i in json){
		var value = (json[i] != null)?json[i]:'';
		if(i == 'questContent' || i == 'answerContent'){
			var preHtml = "<pre>"+value+"</pre>";
			$('#'+form).find('#'+i).html(preHtml);
		}else{
			$('#'+form).find('#'+i).text(value);
			$('#'+form).find("input[name='"+i+"']").val(value);
		}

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

function msieversion(){ //익스버전체크
	var ua = window.navigator.userAgent;
	var msie = ua.indexOf("MSIE");
	if(msie > 0){
		return parseInt(ua.substring(msie+5, ua.indexOf(".", msie)));
	}else{
		return 0;
	}
}

</script>
</head>
<body>

<div id="popWrap" class="subPopInner subPopInner01">
	<article class="subConStit">
		<form id="infoFormSubject"><center><div id="questSubject"></div></center></form>
		<div class="tbBtnBox">
			<button type="button" id="ap0905Btn01" class="tbBtn">결재</button>
			<button type="button" id="ap0905Btn02" class="tbBtn">반려</button>
			<button type="button" id="ap0905Btn03" class="tbBtn">닫기</button>
			<!-- <button type="button" id="ap0905Btn02" class="tbBtn">인쇄</button> -->
		</div>
	</article>
	<form id="apprStateForm">
		<input type="hidden" id="apprId"  name="apprId">
		<input type="hidden" id="apprSeq" name="apprSeq">
		<input type="hidden" id="apprNo"  name="apprNo">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>코멘트</th>
	    <td><input type="text" id="rtnReas" name="rtnReas" class="wd100p"></td>
	    </tr>
		<tr>
	    <th>알람대상</th>
	    <td><div id="alertInfo"></div></td>
	    </tr>
	    <!-- <tr>
	    <th>SMS대상</th>
		<td><div id="smsInfo"></div></td>
	  	</tr> -->
	</table>
	</form>

	<div id="grid_wrap" class="gridResize w100p"></div>

	<article class="subConStit">
		<h6>질의답변</h6>
	</article>

	<form id="infoForm">
		<input type="hidden" id="questFileId"  name="questFileId"   />
		<input type="hidden" id="answerFileId" name="answerFileId"  />
		<input type="hidden" id="alertId"      name="alertId"       />
		<table class="tb02 mgT5 mgB5" style="table-layout:fixed;">
		<tr>
			<th>의뢰부서</th>
			<td>
				<div id="reqDeptNm"></div>
			</td>
			<th class="wd10p">의뢰자</th>
			<td>
				<div id="reqUserNm"></div>
			</td>
			<th>답변담당자</th>
			<td>
				<div id="answerUserNm"></div>
			</td>
			<th class="wd10p">답변일</th>
			<td>
				<div id="answerDt"></div>
			</td>
		</tr>
		<tr>
			<th class="ensTh">영업의 종류</th>
			<td>
				<div id="banKndNm"></div>
			</td>
			<th>브랜드</th>
			<td>
				<div id="brandNm"></div>
			</td>
			<th>공개여부</th>
			<td colspan="3">
				<div id="openYn"></div>
			</td>
		</tr>
		<tr>
			<th class="ensTh">질의 제목</th>
			<td colspan = "7" style="word-break:break-all; word-wrap:break-word;">
				<div id="questSubject"></div>
		    </td>
		</tr>
		<tr>
			<th>질의</th>
			<td colspan = "7" style="word-break:break-all; word-wrap:break-word;">
				<div id="questContent"></div>
		    </td>
		</tr>
		<tr>
			<th>질의파일</th>
			<td colspan = "7">
				<div id="fileManageDiv"></div>
		    </td>
		</tr>
		<tr>
			<th>답변</th>
			<td colspan = "7"  style="word-break:break-all; word-wrap:break-word;">
				<div id="answerContent"></div>
		    </td>
		</tr>
		<tr>
			<th>답변첨부</th>
			<td colspan = "7">
				<div id="fileManageDiv2"></div>
		    </td>
		</tr>
	</table>
	</form>
</div>

</body>