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
	initGridSc05M();
	btnEventSc05M();

	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(1,0));
	$('#searchDate2').val(fnGetToday(0,0));

	//영업신고
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});
	jsonComboForm("banKnd", "ALL", null,"sc0501MSeachForm", banKndLst);


	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0501MSeachForm');
	//해당점 콤보 셋팅
	jsonComboForm("brofc", "${session.brofc}", "NON", "sc0501MSeachForm", returnValue.nbrofcLst); //점

	//기본 조회
	searchGridSc05M();
});
function initGridSc05M() {
	var data = {"list":[{"preCode":"P05"},{"preCode":"P22"},{"preCode":"P21"},{"preCode":"P20"},{"preCode":"P24"},{"preCode":"P23"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.hdwp", JSON.stringify(data), 'POST');

	var mrrqltSeList	= getCodeList(codeList, "P22");
	var kndSeList   	= getCodeList(codeList, "P21");
	var teamSeList   	= getCodeList(codeList, "P20");
	var jdgValList   	= getCodeList(codeList, "P24");
	var mimmValSeList   = getCodeList(codeList, "P23");
	var brofcList   	= getCodeList(codeList, "P05");

	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "brofc",
		headerText : "해당점",
		width : "7%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in brofcList) {
				if(brofcList[i]["code"] == value) {
					retStr = brofcList[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		}
	},{
		dataField : "diaryChckDt",
		headerText : "점검일자",
		width : "10%"
	},{
		dataField : "teamSe",
		headerText : "팀분류",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(teamSeList, value);
		}
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbLft"
	},{
		dataField : "jdgSe",
		headerText : "적/부",
		width : "6%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(jdgValList, value);
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(value == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "resultVal",
		headerText : "결과",
		width : "7%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(item.jdgSe == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "prdNm",
		headerText : "점검품목",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "20%",
		style : "tbLft",
		visible : false
	},{
		dataField : "kndSe",
		headerText : "종류",
		width : "10%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(kndSeList, value);
		}
	},{
		dataField : "mrrqltSe",
		headerText : "재질",
		width : "10%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mrrqltSeList, value);
		}
	},{
		dataField : "specVal",
		headerText : "기준",
		width : "7%"
	},{
		dataField : "mimmValSe",
		headerText : "구분",
		width : "7%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mimmValSeList, value);
		}
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0501M")
	};
	AUIGrid.create("#grid_sc0501M", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_sc0501M", "cellDoubleClick", function( event ) {
		var sc05VO = event.item;
		sc05VO.saveType = "detail";
		fnViewPage('sc/sc0501I.hdwp', 'sc0501MDiv', sc05VO);
	});
}
function btnEventSc05M () {
	//조회
	$('#sc05Btn01').click(function () {
		searchGridSc05M();
	});
	//등록
	$('#sc05Btn02').click(function () {
		fnViewPage('sc/sc0501I.hdwp', 'sc0501MDiv', {saveType:"newPage", brofc:$('#sc0501MSeachForm').find('#brofc').val()});
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_sc0501M", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_sc0501M", false, {});
	});
}
//Ajax 요청을 합니다.
function searchGridSc05M () {
	var type = $('#sc0501MSeachForm').find('#brofc').prop('disabled');
	if(type)
		$('#sc0501MSeachForm').find('#brofc').prop('disabled', false);
	fn_search_grid("sc/selectAtpMsrList.hdwp", "sc0501MSeachForm", "#grid_sc0501M");
	$('#sc0501MSeachForm').find('#brofc').prop('disabled', type);
}
//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#sc0501MSeachForm').find('#brandNm').val(returnValue.brandNm);
}
</script>
<div id="sc0501MDiv">
	<article class="subConStit">
	<h6>ATP측정 조회</h6>

	<div class="tbBtnBox">
		<button id="sc05Btn01" class="tbBtn">조회</button>
		<button id="sc05Btn02" class="tbBtn">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
	</article>
	<form id="sc0501MSeachForm">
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
	<div id="grid_sc0501M" class="w100p gridResize"></div>
</div>