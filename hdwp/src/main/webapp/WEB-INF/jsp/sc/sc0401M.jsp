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
	initGridSc04M();
	btnEventSc04M();

	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(1,0));
	$('#searchDate2').val(fnGetToday(0,0));

	//영업신고
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});
	jsonComboForm("banKnd", "ALL", null,"sc0401MSeachForm", banKndLst);

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0401MSeachForm');
	//해당점 콤보 셋팅
	jsonComboForm("brofc", "${session.brofc}", "NON", "sc0401MSeachForm", returnValue.nbrofcLst); //점

	//최초 조회
	searchGridSc04M();
});
function initGridSc04M() {
	var jdgValList =  fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P24"});
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "brofc",
		headerText : "해당점",
		visible : false
	},{
		dataField : "brofcNm",
		headerText : "점명",
		width : "10%"
	},{
		dataField : "diaryChckDt",
		headerText : "점검일자",
		width : 100
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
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
		width : "5%",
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
		headerText : "냉장기준",
		children:[{
			dataField : "rfgaMinSpec",
			headerText : "MIN",
			width : "4%",
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfgaMaxSpec",
			headerText : "MAX",
			width : "4%",
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉장고",
		children:[{
			dataField : "rfga01",
			headerText : "01",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga02",
			headerText : "02",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga03",
			headerText : "03",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga04",
			headerText : "04",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga05",
			headerText : "05",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga06",
			headerText : "06",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga07",
			headerText : "07",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga08",
			headerText : "08",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga09",
			headerText : "09",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga10",
			headerText : "10",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉동기준",
		children:[{
			dataField : "frezMinSpec",
			headerText : "MIN",
			width : "4%",
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frezMaxSpec",
			headerText : "MAX",
			width : "4%",
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉동고",
		children:[{
			dataField : "frez01",
			headerText : "01",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez02",
			headerText : "02",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez03",
			headerText : "03",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez04",
			headerText : "04",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez05",
			headerText : "05",
			width : "4%",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez06",
			headerText : "06",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez07",
			headerText : "07",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez08",
			headerText : "08",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez09",
			headerText : "09",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez10",
			headerText : "10",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "etc",
			headerText : "비고",
			width : 100
		}]
	}];

	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		height:gridHeight("grid_sc0401M"),
		noDataMessage:"표시할 내용이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0401M", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_sc0401M", "cellDoubleClick", function( event ) {
		var sc04VO = event.item;
		sc04VO.saveType = "detail";
		fnViewPage('sc/sc0401I.hdwp', 'sc0401MDiv', sc04VO);
	});
}
function fnLabel(value) {
	if(fnIsEmpty($.trim(value)))
		return value;
	else
		return parseInt(value).toFixed(1);
}
//냉장실 부적합 style
function styleRfgaVal(item, value) {
	var min = parseFloat(item.rfgaMinSpec);
	var max = parseFloat(item.rfgaMaxSpec);
	var val = parseFloat(value);
	if(!isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val >= min && val <= max)
			return "my-cell-style2";
	}
	return "my-cell-style1";
}
//냉동실 부적합 style
function styleFrezVal(item, value) {
	var min = parseFloat(item.frezMinSpec);
	var max = parseFloat(item.frezMaxSpec);
	var val = parseFloat(value);
	if(!isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val <= min && val >= max)
			return "my-cell-style2";
	} else if (!isNaN(min) && isNaN(max) && !isNaN(val)) {
		if(val <= min)
			return "my-cell-style2";
	} else if (isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val >= max)
			return "my-cell-style2";
	}
	return "my-cell-style1";
}
function btnEventSc04M () {
	//조회
	$('#sc04Btn01').click(function () {
		searchGridSc04M();
	});
	//등록
	$('#sc04Btn02').click(function () {
		fnViewPage('sc/sc0401I.hdwp', 'sc0401MDiv', {saveType:"newPage", brofc:$('#sc0401MSeachForm').find('#brofc').val()});
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_sc0401M", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_sc0401M", false, {});
	});
}
//Ajax 요청을 합니다.
function searchGridSc04M () {
	var type = $('#sc0401MSeachForm').find('#brofc').prop('disabled');
	if(type)
		$('#sc0401MSeachForm').find('#brofc').prop('disabled', false);
	fn_search_grid("sc/selectTprtMsrList.hdwp", "sc0401MSeachForm", "#grid_sc0401M");
	$('#sc0401MSeachForm').find('#brofc').prop('disabled', type);
}
//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#sc0401MSeachForm').find('#brandNm').val(returnValue.brandNm);
}
</script>
<div id="sc0401MDiv">
	<article class="subConStit">

	<h6>온도측정 조회</h6>

	<div class="tbBtnBox">
		<button id="sc04Btn01" class="tbBtn">조회</button>
		<button id="sc04Btn02" class="tbBtn">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>

	</article>
	<form id="sc0401MSeachForm">
		<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
		<input type="hidden" id="viewRole" name="viewRole"/>
		<table class="tb02 mgT5 mgB5">
			<tr>
		    <th class="wd10p">점명</th>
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
	<div id="grid_sc0401M" class="w100p gridResize"></div>
</div>