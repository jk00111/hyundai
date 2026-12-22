<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDateCombo();

	$('#io01Btn01').click();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "io01SearchForm", useDtLst);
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
						{ dataField : "codeName",    headerText : "지점",  style : "tbLft" } ,
						{ dataField : "tkdt01",      headerText : "1월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt02",      headerText : "2월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt03",      headerText : "3월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt04",      headerText : "4월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt05",      headerText : "5월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt06",      headerText : "6월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt07",      headerText : "7월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt08",      headerText : "8월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt09",      headerText : "9월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt10",      headerText : "10월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt11",      headerText : "11월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdt12",      headerText : "12월" , dataType : "numeric",formatString : "#,##0" } ,
						{ dataField : "tkdtSum",      headerText : "계" , dataType : "numeric",formatString : "#,##0",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								return Number( item.tkdt01 + item.tkdt02 + item.tkdt03 + item.tkdt04 + item.tkdt05
										 + item.tkdt06 + item.tkdt07 + item.tkdt08 + item.tkdt09 + item.tkdt10 + item.tkdt11 + item.tkdt12);
							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:gridHeight("grid_wrap01"),
		showFooter : true
    });

	// 푸터 설정
	var footerObject = [ {labelText : "",positionField : "#base"},
	                     {labelText : "계 : ",positionField : "codeName"},
	                     {dataField : "tkdt01",positionField : "tkdt01",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt02",positionField : "tkdt02",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt03",positionField : "tkdt03",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt04",positionField : "tkdt04",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt05",positionField : "tkdt05",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt06",positionField : "tkdt06",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt07",positionField : "tkdt07",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt08",positionField : "tkdt08",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt09",positionField : "tkdt09",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt10",positionField : "tkdt10",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt11",positionField : "tkdt11",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdt12",positionField : "tkdt12",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "tkdtSum",positionField : "tkdtSum",operation : "SUM",formatString : "#,##0",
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
	$('#io01Btn01').click(function() {
		fn_search_grid("/io/tkawyCount.hdwp","io01SearchForm", "#grid_wrap01");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
}
</script>

<article class="subConStit">
	<article class="subConStit">
	<h6>대외기관 현황</h6>
	<div class="tbBtnBox">
		<button id="io01Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
	</article>
</article>

<form id="io01SearchForm">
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
