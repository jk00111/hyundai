<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDateCombo();

	$('#cp01Btn01').click();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "cp01SearchForm", useDtLst);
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
						{ dataField : "codeName",   headerText : "지점" } ,
						{ dataField : "cdt01",      headerText : "1월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt02",      headerText : "2월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt03",      headerText : "3월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt04",      headerText : "4월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt05",      headerText : "5월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt06",      headerText : "6월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt07",      headerText : "7월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt08",      headerText : "8월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt09",      headerText : "9월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt10",      headerText : "10월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt11",      headerText : "11월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdt12",      headerText : "12월" , dataType : "numeric",formatString : "#,##0"} ,
						{ dataField : "cdtSum",      headerText : "계" , dataType : "numeric",formatString : "#,##0",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								return Number( item.cdt01 + item.cdt02 + item.cdt03 + item.cdt04 + item.cdt05
										 + item.cdt06 + item.cdt07 + item.cdt08 + item.cdt09 + item.cdt10 + item.cdt11 + item.cdt12);
							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:gridHeight("grid_wrap01"),
		showFooter : true
    });
	// 푸터 설정
	var footerObject = [ {labelText : "",     positionField : "#base"},
	                     {labelText : "계 : ", positionField : "codeName"},
	                     {dataField : "cdt01",positionField : "cdt01",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt02",positionField : "cdt02",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt03",positionField : "cdt03",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt04",positionField : "cdt04",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt05",positionField : "cdt05",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt06",positionField : "cdt06",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt07",positionField : "cdt07",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt08",positionField : "cdt08",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt09",positionField : "cdt09",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt10",positionField : "cdt10",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt11",positionField : "cdt11",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdt12",positionField : "cdt12",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "cdtSum",positionField : "cdtSum",operation : "SUM",formatString : "#,##0",
							labelFunction:function(value, columnValues, footerValues){

							var newValue = footerValues[2] + footerValues[3] + footerValues[4] + footerValues[5] +
										   footerValues[6] + footerValues[7] + footerValues[8] + footerValues[9] + footerValues[10] +
										   footerValues[11] + footerValues[12] + footerValues[13]
								return newValue;
							 }
						}
	];
	 AUIGrid.setFooter(myGridID01, footerObject);
}

function btnEvent(){
	//조회
	$('#cp01Btn01').click(function() {
		fn_search_grid("/cp/complainCount.hdwp","cp01SearchForm", "#grid_wrap01");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
}


</script>

<article class="subConStit">
	<article class="subConStit">
	<h6>클레임 현황</h6>
	<div class="tbBtnBox">
		<button id="cp01Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
	</article>
</article>

<form id="cp01SearchForm">
	<table class="tb02 mgT5 mgB5">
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

