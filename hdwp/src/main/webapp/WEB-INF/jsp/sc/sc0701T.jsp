<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDateCombo();

	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P05"});
	jsonComboForm("brofcSel",null, "ALLNAME", "sc07SearchForm", brofcLst); //점

	//조회
	$('#sc07Btn01').click();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "sc07SearchForm", useDtLst);
}

function fnComboLst(year) {
	var lst = [];
	for(var i=year-5; i<=year+5; i++) {
		var data = {};
		data.code = i;
		data.codeName = i;
		lst.push(data);
	}
 	return lst;
}

function initGrid(){
	var columnLayout = [
						{ dataField : "highRisk",      headerText : "구분1",cellMerge : true} ,
						{ dataField : "kndSe",      headerText : "구분2",cellMerge : true } ,
						{ dataField : "codeName",      headerText : "구분3",cellMerge : true } ,
						{ dataField : "totalCount",      headerText : "구분4" } ,
						{ dataField : "sc01",      headerText : "1월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc02",      headerText : "2월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc03",      headerText : "3월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc04",      headerText : "4월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc05",      headerText : "5월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc06",      headerText : "6월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc07",      headerText : "7월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc08",      headerText : "8월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc09",      headerText : "9월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc10",      headerText : "10월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc11",      headerText : "11월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "sc12",      headerText : "12월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "scSum",      headerText : "계" , dataType : "numeric",formatString : "#,##0",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								return Number( item.sc01 + item.sc02 + item.sc03 + item.sc04 + item.sc05
										 + item.sc06 + item.sc07 + item.sc08 + item.sc09 + item.sc10 + item.sc11 + item.sc12);
							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:gridHeight("grid_wrap01"),
		enableCellMerge : true
    });

}

function btnEvent(){
	//조회
	$('#sc07Btn01').click(function() {
		fn_search_grid("/sc/scAtrCount.hdwp","sc07SearchForm", "#grid_wrap01");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
}


</script>

<article class="subConStit">
	<div class="tbBtnBox">
		<button id="sc07Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
</article>

<form id="sc07SearchForm">
	<table class="tb02 mgT20 mgB20">
		<tr>
			<th class="wd150">연도</th>
			<td><select id="year" name="year"></select></td>
			<th class="wd150">점선택</th>
			<td><select name="brofcSel" id="brofcSel" class="wd140" ></select></td>
		</tr>
	</table>
</form>

<article class="subConStit">
<h6>ATP측정결과 집계</h6>
</article>

<section class="mgT10 tb01_2">
    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>
</section>

