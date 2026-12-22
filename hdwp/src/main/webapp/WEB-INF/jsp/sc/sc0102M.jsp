<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	//달력
	fnDatePickerImg("chekDt1");
	fnDatePickerImg("chekDt2");
	$('#chekDt1').val(fnGetToday(0, -7));
	$('#chekDt2').val(fnGetToday(0, 0));
	//점검유형코드
	var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd:'G01'});
	jsonComboForm("chekTyCd", "G01", "ALLNAME","sc0102Mform", chekTyCdLst);

	initGridSc0102M(chekTyCdLst);
	initBtnEventSc0102M();

	//기본 조회
	searchGridSc0102M();
});
function initGridSc0102M (chekTyCdLst) {
	var columnLayout = [{
		dataField : "chekTyCd",
		headerText : "점검유형코드",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in chekTyCdLst) {
				if(chekTyCdLst[i]["code"] == value) {
					retStr = chekTyCdLst[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		}
	},{
		dataField : "chekRegSeq",
		headerText : "점검순번",
		width : "5%",
		visible : false
	},{
		dataField : "chekDt",
		headerText : "점검일자",
		width : "10%",
	},{
		dataField : "chekObjCd",
		headerText : "협력사코드",
		width : "7%"
	},{
		dataField : "chekObjNm",
		headerText : "협력사명",
		style : "tbLft"
	},{
		dataField : "chekObjSeq",
		headerText : "점검대상순번",
		visible : false
	},{
		dataField : "chekStHhmi",
		headerText : "점검시작시분",
		visible : false
	},{
		dataField : "chekEndHhmi",
		headerText : "점검종료시분",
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
		dataField : "chekTotscVal",
		headerText : "점검총점",
		width : "6%",
		style : "gRight"
	},{
		dataField : "crterId",
		headerText : "생성자",
		visible : false
	},{
		dataField : "userNm",
		headerText : "점검자명",
		width : "10%"
	},{
		dataField : "limsNm",
		headerText : "수검자명",
		width : "10%"
	},{
		dataField : "chekProgsStepCd",
		headerText : "진행단계",
		width : "6%"
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		height:gridHeight("grid_sc0102M"),
		noDataMessage:"표시할 내용이 없습니다."
	};
	AUIGrid.create("#grid_sc0102M", columnLayout, auiGridProps);
	//더블클릭
	AUIGrid.bind("#grid_sc0102M", "cellDoubleClick", function( event ) {
		var sc01VO = event.item;
		sc01VO.saveType = "detail";
		fnViewPage('sc/sc0102I.hdwp', 'sc0102MDiv', sc01VO);
	});
}
function searchGridSc0102M () {
	$('#chekTyCd').prop('disabled', false);
	fn_search_grid("sc/selectChekLstList.hdwp", "sc0102Mform", "#grid_sc0102M");
	$('#chekTyCd').prop('disabled', true);
}
function initBtnEventSc0102M () {
	$('#sc0102MBtn01').click(function(){
		searchGridSc0102M();
	});
}
</script>
<div id="sc0102MDiv">
	<article class="subConStit">
	<h6>체크리스트 목록(협력사)</h6>

	<div class="tbBtnBox">
		<button id="sc0102MBtn01" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="sc0102Mform" name="sc0102Mform" onsubmit="return false;">
		<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}">
		<input type="hidden" id="userId" name="userId" value="${session.userId}">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>점검유형</th>
				<td>
					<select id="chekTyCd" name="chekTyCd" class="wd200" disabled="disabled"></select>
				</td>
				<th>점검일자</th>
				<td colspan="5">
					<div id="dateBox" class="dateBox"><input type="text" id="chekDt1" name="chekDt1" /></div>&nbsp;~&nbsp;
					<div id="dateBox" class="dateBox"><input type="text" id="chekDt2" name="chekDt2" /></div>
				</td>
			</tr>
		</table>
	</form>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_sc0102M" class="mgT5 w100p gridResize"></div>
</div>