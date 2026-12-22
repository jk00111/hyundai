<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDateCombo();

	$('#sc01Btn01').click();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "sc01SearchForm", useDtLst);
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
						{ dataField : "codeName",      headerText : "지점", style : "tbLft" } ,
						{ dataField : "cnt1",      headerText : "1월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt2",      headerText : "2월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt3",      headerText : "3월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt4",      headerText : "4월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt5",      headerText : "5월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt6",      headerText : "6월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt7",      headerText : "7월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt8",      headerText : "8월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt9",      headerText : "9월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt10",      headerText : "10월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt11",      headerText : "11월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cnt12",      headerText : "12월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdtAvr",      headerText : "평균" , dataType : "numeric",formatString : "#,##0",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								return Number( item.cnt1 + item.cnt2 + item.cnt3 + item.cnt4 + item.cnt5
										 + item.cnt6 + item.cnt7 + item.cnt8 + item.cnt9 + item.cnt10 + item.cnt11 + item.cnt12)/12;
							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:gridHeight("grid_wrap01")

    });

}

function btnEvent(){
	//조회
	$('#sc01Btn01').click(function() {
		fn_search_grid("/sc/checkListCount.hdwp","sc01SearchForm", "#grid_wrap01");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
}


</script>

<article class="subConStit">
	<article class="subConStit">
	<h6>매장점검결과</h6>
	<div class="tbBtnBox">
		<button id="sc01Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
	</article>
</article>
<form id="sc01SearchForm">
	<table class="tb02 mgT5 mgB20">
		<tr>
			<th class="wd150">연도</th>
			<td colspan="5"><select id="year" name="year"></select></td>
		</tr>
	</table>
</form>
<section class="mgT10 tb01_2">
    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>
</section>

