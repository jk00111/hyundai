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
	initGridSc03M();
	btnEventSc03M();

	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(1,0));
	$('#searchDate2').val(fnGetToday(0,0));

	//영업신고
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});
	jsonComboForm("banKnd", "ALL", null,"sc0301MSeachForm", banKndLst);

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0301MSeachForm');
	//해당점 콤보 셋팅
	jsonComboForm("brofc", "${session.brofc}", "NON","sc0301MSeachForm", returnValue.nbrofcLst); //점

	//최초 조회
	searchGridSc03M();
});
function initGridSc03M() {
	var jdgValList =  fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P24"});
	var columnLayout = [{
		dataField : "brofc",
		headerText : "해당점",
		width : "10%",
		visible : false
	},{
		dataField : "brofcNm",
		headerText : "해당점",
		width : "10%"
	},{
		dataField : "diaryChckDt",
		headerText : "점검일자",
		width : "15%"
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "20%",
		style : "tbLft",
		visible : false
	},{
		dataField : "jdgSe",
		headerText : "적/부",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in jdgValList) {
				if(jdgValList[i]["code"] == value) {
					retStr = jdgValList[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(value == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "resultVal",
		headerText : "산가결과",
		width : "10%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(item.jdgSe == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "chtm",
		headerText : "교체시기",
		width : "10%"
	},{
		dataField : "acitDesc",
		headerText : "비고"
	},{
		dataField : "createId",
		headerText : "작성자 아이디",
		visible : false
	}];

	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		height:gridHeight("grid_sc0301M"),
		noDataMessage:"표시할 내용이 없습니다."
	};
	AUIGrid.create("#grid_sc0301M", columnLayout, auiGridProps);
	//더블클릭
	AUIGrid.bind("#grid_sc0301M", "cellDoubleClick", function( event ) {
		var sc03VO = event.item;
		sc03VO.saveType = "detail";
		fnViewPage('sc/sc0301I.hdwp', 'sc0301MDiv', sc03VO);
	});
}
function btnEventSc03M () {
	//조회
	$('#sc03Btn01').click(function () {
		searchGridSc03M();
	});
	//등록
	$('#sc03Btn02').click(function () {
		fnViewPage('sc/sc0301I.hdwp', 'sc0301MDiv', {saveType:"newPage", brofc:$('#sc0301MSeachForm').find('#brofc').val()});
	});
	//엔터조회 이벤트
	fn_Enter_Search("sc0301MSeachForm", "sc03Btn01");

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_sc0301M", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_sc0301M", false, {});
	});
}
//Ajax 요청을 합니다.
function searchGridSc03M () {
	var type = $('#sc0301MSeachForm').find('#brofc').prop('disabled');
	if(type)
		$('#sc0301MSeachForm').find('#brofc').prop('disabled', false);
	fn_search_grid("sc/selectAcitMsrList.hdwp", "sc0301MSeachForm", "#grid_sc0301M");
	$('#sc0301MSeachForm').find('#brofc').prop('disabled', type);
}
//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#sc0301MSeachForm').find('#brandNm').val(returnValue.brandNm);
}
</script>
<div id="sc0301MDiv">
	<article class="subConStit">

	<h6>산가측정 조회</h6>

	<div class="tbBtnBox">
		<button id="sc03Btn01" class="tbBtn">조회</button>
		<button id="sc03Btn02" class="tbBtn">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>

	</article>
	<form id="sc0301MSeachForm" name="sc0301MSeachForm" onsubmit="return false;">
		<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
		<input type="hidden" id="viewRole" name="viewRole"/>
		<table class="tb02 mgT5 mgB5">
			<tr>
		    <th class="wd10p">해당점</th>
		    <td>
		    <select name="brofc" id="brofc" class="wd140" disabled="disabled"></select>
		    </td>
		    <th class="wd10p">브랜드</th>
		    <td>
		    <input type="text" id="brandNm" name="brandNm" class="wd140"/>
		    </td>
		    <th class="wd10p">적/부적합</th>
		    <td>
		    <input type="radio" id="jdgSe1" name="jdgSe" value="P24001" />적합
		    <input type="radio" id="jdgSe2" name="jdgSe" value="P24002"/>부적합
		    <input type="radio" id="jdgSe3" name="jdgSe" value="" checked/>전체
		    </td>
		    </tr>
		    <tr>
		    <th class="wd10p">점검일자</th>
		    <td colspan="5">
				 <div class="dateBox dateBox1"><input type="text" id="searchDate1" name="searchDate1" class="wd120"/></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox dateBox2"><input type="text" id="searchDate2" name="searchDate2" class="wd120"/></div>

		    </td>
		  	</tr>
		</table>
	</form>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_sc0301M" class="w100p gridResize"></div>
</div>