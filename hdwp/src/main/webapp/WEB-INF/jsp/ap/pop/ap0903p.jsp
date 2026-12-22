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
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>

<style type="text/css">
/* 커스텀 바 렌더러 스타일 정의 */
.my-custom-bar {
	background: linear-gradient(to left, #78EAFF, #50B8CF);	
}
</style>
<script type="text/javascript">
var delta = 300;
var delta = 300;
var timer = null;
$(document).ready(function() {
	initGrid();
	initEvent();
	initGridResize(window);
	initData();

	var btnFlag = '${apprVO.btnFlag}';
	if(btnFlag == 'Y'){
		$('#ap0906Btn01').show();
		$('#ap0906Btn02').show();
	}else{
		$('#ap0906Btn01').hide();
		$('#ap0906Btn02').hide();
	}

});

$(window).load(function(){
	popResize();
});

function initGrid(){
	var columnLayout = [
						{ dataField : "apprId",        headerText : "결재ID", visible : false} ,
						{ dataField : "apprSeq",        headerText : "결재Seq", visible : false} ,
						{ dataField : "apprNo",        headerText : "결재차수", visible : false} ,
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
						{ dataField : "subject",  headerText : "제목", width:"30%",style:"tbLft", visible : false} ,//질의제목
						{ dataField : "apprDate",        headerText : "기안일자"} ,
						{ dataField : "rafterNm",        headerText : "기안자"} ,
						{ dataField : "etc",  headerText : "코멘트", width:"20%",style:"tbLft"} ,
						{ dataField : "apprDt",        headerText : "결재일자"} ,
						{ dataField : "apprUserId",        headerText : "결재자"} ,	
						{ dataField : "rafter",        headerText : "기안자", visible : false} ,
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

function initGridSc0101I (chekItmScoreLst) {
	var columnLayout = [{
		dataField : "chekTyCd",
		headerText : "점검유형코드",
		visible : false
	},{
		dataField : "chekRegSeq",
		headerText : "점검등록순번",
		visible : false
	},{
		dataField : "chekItmJ1LvlCd",
		headerText : "점검항목제1레벨코드",
		visible : false
	},{
		dataField : "chekItmJ2LvlCd",
		headerText : "점검항목제2레벨코드",
		visible : false
	},{
		dataField : "chekItmJ3LvlCd",
		headerText : "점검항목제3레벨코드",
		visible : false
	},{
		dataField : "chekItmJ4LvlCd",
		headerText : "점검항목제4레벨코드",
		visible : false
	},{
		dataField : "chekItmJ5LvlCd",
		headerText : "점검항목제5레벨코드",
		visible : false
	},{
		dataField : "chekEvalFgCd",
		headerText : "점검평가구분코드",
		visible : false
	},{
		dataField : "depth",
		headerText : "구분",
		width : "23%",
		style : "tbLft",
		editable: function () {

		}
		//cellMerge : true
	},{
		dataField : "chekItmNm",
		headerText : "항목",
		style : "tbLft",
		editable: false
	},{
		dataField : "chekItmDmarkVal",
		headerText : "배점",
		width : "5%",
		//editable: false
	},{
		dataField : "chekEvalFgDtlCd",
		headerText : "현장평가",
		width : 80,
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(Math.abs(item.chekResultScore) > 0) {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		},
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			var keyValue = item.chekTyCd + item.chekRegSeq + item.chekItmJ1LvlCd
            + item.chekItmJ2LvlCd + item.chekItmJ3LvlCd + item.chekItmJ4LvlCd
            + item.chekItmJ5LvlCd + item.chekEvalFgCd;
			for(var i in chekItmScoreLst) {
				if(chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["code"] == value) {
					retStr = chekItmScoreLst[i]["codeName"];
					item.chekResultScore = chekItmScoreLst[i]["chekItmScore"];
					break;
				} else if(chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["chekItmScore"] == '0') {
					retStr = chekItmScoreLst[i]["codeName"];
				}
			}
			return retStr == "" ? value : retStr;
		}
	},{
		dataField : "chekResultScore",
		headerText : "항목총점",
		width : "4%",
		visible : false
	},{
		dataField : "imgId",
		headerText : "이미지",
		visible : false
	},{
		dataField : "addImg",
		headerText : "이미지",
		width : 50,
		editable: false,
		renderer : {
			type : "IconRenderer",
			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
			iconHeight : 16,
			iconPosition : "right",
			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
				"default" : "../../../images/add_file.png" // default
			},
			onclick : function(rowIndex, columnIndex, value, item) {
				//alert("( " + rowIndex + ", " + columnIndex + " ) " + '${sc01VO.saveType}' + " 이미지 클릭");
				addImgFile(rowIndex, columnIndex, item);
			}
		}
	},{
		dataField : "chekPointDesc",
		headerText : "지적사항",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "chekImproDesc",
		headerText : "개선사항",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "chekRmkDesc",
		headerText : "행정처분",
		width : "10%",
		editable: false
	}];
	// 푸터 설정
	var footerObject = [ {
		labelText : "",
		positionField : "#base"
	}, {
		labelText : "총 점",
		positionField : "chekItmNm"
	}, {
		dataField : "chekItmDmarkVal",
		positionField : "chekItmDmarkVal",
		operation : "SUM",
		formatString : "#,##0"
	}, {
		dataField : "chekResultScore",
		positionField : "chekEvalFgDtlCd",
		operation : "SUM",
		formatString : "#,##0",
		labelFunction:function(value, columnValues, footerValues){
			var newValue = footerValues[2] - footerValues[3]
			$('#sc0101Iform').find('#chekTotscVal').val(newValue)
			return newValue;
		}
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowNumColumn : true,
		showFooter : true,
		height:(gridHeight("grid_ap0903P") - 50),
		fixedColumnCount : 16,
		editableOnFixedCell : true
	}
	AUIGrid.create("#grid_ap0903P", columnLayout, auiGridProps);
	AUIGrid.setFooter("#grid_ap0903P", footerObject);
}
//img File popup add
function addImgFile (rowIndex, columnIndex, item) {
	var sBrandMstCd = $('#infoForm').find('#chekObjCd').val();
	if(fnIsEmpty(sBrandMstCd)) {
		alert("브랜드를 먼저 선택해주세요.");
		return;
	}
	item.chekObjCd = sBrandMstCd;
	item.chekObjSeq = '1';
	item.chekProgsSeq = $('#infoForm').find('#chekProgsSeq').val();//입력, 확정 등등
	item.chekDt = $('#infoForm').find('#chekDt').html();//$('#infoForm').find('#chekDt').val();
	item.editable = 'false';
	var option = "toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=no";
	gfncShowWindow("/sc/sc0101P.hdwp?" + $.param(item),"이미지첨부관리",950,730,option,"infoForm");
}
function initEvent() {

	//결재
	$('#ap0906Btn01').click(function (){
		var data = getApprStatData(1);
		if(!confirm('승인하시겠습니까.')){
    		return;
    	}
		var retVal = fnAjaxAction2("saveApprState.hdwp", JSON.stringify(data), 'POST');
		if(retVal == 1){
			alert('승인되었습니다.');
			window.close();
			if(typeof window.opener.popRuturn === 'function'){
				window.opener.popRuturn();
			};
		}else{
			alert('실패');
		}

	});

	//반려
	$('#ap0906Btn02').click(function (){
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
	$('#ap0906Btn03').click(function (){
		window.close();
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
	var json = fnAjaxAction("/sc/selectTbHschkAppr.hdwp", {apprId:keyId});

	fn_search_grid_data("apprInfo.hdwp", "#grid_wrap", json);

	fn_bind("infoForm", json);
	fn_bind("infoFormSubject", json);
	json.apprSeq= apprSeq;
	json.apprNo = apprNo;
	fn_form_bind("apprStateForm", json);
	var smsId = json.smsId;
	if(!fnIsEmpty(smsId)) {
		var smsStr = fnAjaxAction("/ap/smsInfo.hdwp", 'smsId='+smsId);
		$('#smsInfo').html(smsStr.apprVO.smsInfo);
	}
	var chekItmScoreLst = fnAjaxAction("/sc/selectChekItmScoreCombo.hdwp", json);
	var gridList = fn_add_list("/sc/selectTbHschk004HList.hdwp", json);
	initGridSc0101I (chekItmScoreLst);
	AUIGrid.setGridData("#grid_ap0903P", gridList);
}
function fn_bind(form, json){
	for(var i in json){
		var value = (json[i] != null)?json[i]:'';
		if(i == 'exmntVal'){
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

</script>
</head>
<body>

<div id="popWrap" class="subPopInner subPopInner01">
	<article class="subConStit">
		<form id="infoFormSubject"><center><div id="subject"></div></center></form>
		<div class="tbBtnBox">
			<button type="button" id="ap0906Btn01" class="tbBtn">결재</button>
			<button type="button" id="ap0906Btn02" class="tbBtn">반려</button>
			<button type="button" id="ap0906Btn03" class="tbBtn">닫기</button>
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
		    </tr>
		    <tr>
		    <th>SMS대상</th>
		    <td><div id="smsInfo"></div></td>
		    </tr>
		</table>
	</form>
	<div id="grid_wrap" class="gridResize w100p"></div>

	<article class="subConStit">
		<h6>체크리스트</h6>
	</article>
	<form id="infoForm">
		<input type="hidden" id="chekObjCd" name="chekObjCd"/>
		<input type="hidden" id="chekProgsSeq" name="chekProgsSeq"/>
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="ensTh wd10p">점검유형</th>
				<td>
					<div id="chekTyNm"></div>
				</td>
				<th class="ensTh wd10p">점명</th>
				<td>
					<div id="brofcNm"></div>
				</td>
				<th class="ensTh wd10p">브랜드</th>
				<td>
					<div id="brandNm"></div>
				</td>
			</tr>
			<tr>
				<th class="ensTh wd10p">점검일자</th>
				<td>
					<div id="chekDt"></div>
				</td>
				<th class="ensTh wd10p">점검자</th>
				<td>
					<div id="checkNm"></div>
				</td>
				<th class="wd10p ensTh">수검자</th>
				<td>
					<div id="limsNm"></div>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_ap0903P" class="mgT5 w100p gridResize"></div>
	</form>
</div>

</body>