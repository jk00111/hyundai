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
	initGridSc08M();
	btnEventSc08M();

	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(1,0));
	$('#searchDate2').val(fnGetToday(0,0));

	//영업신고
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});
	jsonComboForm("banKnd", "ALL", null,"sc0801MSeachForm", banKndLst);


	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0801MSeachForm');
	//해당점 콤보 셋팅
	jsonComboForm("brofc", "${session.brofc}", "NON", "sc0801MSeachForm", returnValue.nbrofcLst); //점

	//기본 조회
	searchGridSc08M();
});
function initGridSc08M() {
	var data = {"list":[{"preCode":"P05"},{"preCode":"P22"},{"preCode":"P21"},{"preCode":"P06"},{"preCode":"P24"},{"preCode":"P23"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.hdwp", JSON.stringify(data), 'POST');

	var mrrqltSeList	= getCodeList(codeList, "P22");
	var kndSeList   	= getCodeList(codeList, "P21");
	var teamSeList   	= getCodeList(codeList, "P06");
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
		dataField : "brandTeamSe",
		headerText : "팀구분",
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
        labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
            const results = [
                {code: 'less', codeName: '10.0 이하'},
                {code: 'exceed', codeName: '10.0 초과'}
            ];
            return gridComboLabel(results, value);
        },

        editRenderer : ddlLstRenderer([
            {code: 'less', codeName: '10.0 이하'},
            {code: 'exceed', codeName: '10.0 초과'}
        ]),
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
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "20%",
		style : "tbLft",
		visible : false
	},{
		dataField : "location",
		headerText : "위치",
		width : "10%",
		style : "tbLft",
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
	},{
        dataField : "rmk",
        headerText : "비고(사후조치)",
        width : "15%",
    }];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0801M")
	};
	AUIGrid.create("#grid_sc0801M", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_sc0801M", "cellDoubleClick", function( event ) {
		var sc08VO = event.item;
		sc08VO.saveType = "detail";
		fnViewPage('sc/sc0801I.hdwp', 'sc0801MDiv', sc08VO);
	});
}
function btnEventSc08M () {
	//조회
	$('#sc08Btn01').click(function () {
		searchGridSc08M();
	});
	//등록
	$('#sc08Btn02').click(function () {
		fnViewPage('sc/sc0801I.hdwp', 'sc0801MDiv', {saveType:"newPage", brofc:$('#sc0801MSeachForm').find('#brofc').val()});
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_sc0801M", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_sc0801M", false, {});
	});
}
//Ajax 요청을 합니다.
function searchGridSc08M () {
	var type = $('#sc0801MSeachForm').find('#brofc').prop('disabled');
	if(type)
		$('#sc0801MSeachForm').find('#brofc').prop('disabled', false);
	fn_search_grid("sc/selectPpmMsrList.hdwp", "sc0801MSeachForm", "#grid_sc0801M");
	$('#sc0801MSeachForm').find('#brofc').prop('disabled', type);
}
//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#sc0801MSeachForm').find('#brandNm').val(returnValue.brandNm);
}
</script>
<div id="sc0801MDiv">
	<article class="subConStit">
	<h6>과망간산칼륨 소비량 측정 조회</h6>

	<div class="tbBtnBox">
		<button id="sc08Btn01" class="tbBtn">조회</button>
		<button id="sc08Btn02" class="tbBtn">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
	</article>
	<form id="sc0801MSeachForm">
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
	<div id="grid_sc0801M" class="w100p gridResize"></div>
</div>