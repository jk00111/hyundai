<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid01();
	initGrid02();
	initGrid03();
	btnEvent();
	fnDateCombo();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "sa04SearchForm", useDtLst);
	jsonComboForm("month", "NULL", null, "sa04SearchForm",
			[
			 {code:"01",codeName:"01"},{code:"02",codeName:"02"},{code:"03",codeName:"03"},{code:"04",codeName:"04"},
			 {code:"05",codeName:"05"},{code:"06",codeName:"06"},{code:"07",codeName:"07"},{code:"08",codeName:"08"},
			 {code:"09",codeName:"09"},{code:"10",codeName:"10"},{code:"11",codeName:"11"},{code:"12",codeName:"12"}
			])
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

function initGrid01(){
	var columnLayout = [
						{ dataField : "codeName",      headerText : "점명",cellMerge : true } ,
						{ dataField : "korNm", headerText : "유형"} ,
						{ dataField : "smpJdg",      headerText : "부적합" , dataType : "numeric"} ,
						{ dataField : "totalCount",      headerText : "총건수" , dataType : "numeric"} ,
						{ dataField : "sum",      headerText : "부적합율" , dataType : "numeric",formatString : "#,##0.#",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								if(item.smpJdg =="0"){
									//if(item.smpJdg ="0"){
									return Number(0);
								}else{
									return Number( (item.smpJdg / item.totalCount )*100);
								}

							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:500,
		//showFooter : true,
		enableCellMerge : true
    });
}
function initGrid02(){
	var columnLayout = [
						{ dataField : "korNm",      headerText : "유형",cellMerge : true  } ,
						{ dataField : "smpJdg",      headerText : "부적합" , dataType : "numeric"} ,
						{ dataField : "totalCount",      headerText : "총건수" , dataType : "numeric"} ,
						{ dataField : "smpJdgP",      headerText : "부적합율" , dataType : "numeric",formatString : "#,##0.#"}
	                   ];
	myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		showFooter : true,
		height:500,
		enableCellMerge : true
    });

	// 푸터 설정
	var footerObject = [ {labelText : "",positionField : "#base"},
	                     {labelText : "계 : ",positionField : "korNm"},
	                     {dataField : "smpJdg",positionField : "smpJdg",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "totalCount",positionField : "totalCount",operation : "SUM",formatString : "#,##0"},

	                     {dataField : "smpJdgP",positionField : "smpJdgP",formatString : "#,##0.#",//formatString : "#,##0.##",
							labelFunction:function(value, columnValues, footerValues){

							var newValue = footerValues[2] / footerValues[3] *100
							if(footerValues[2] =="0"){
								//if(item.smpJdg ="0"){
								return Number(0);
							}else{
								return newValue;
							}

							 }
						}
	];
	 AUIGrid.setFooter(myGridID02, footerObject);
}
function initGrid03(){
	var columnLayout = [
						{ dataField : "codeName",      headerText : "점명",cellMerge : true  } ,
						{ dataField : "smpJdg",      headerText : "부적합" , dataType : "numeric"} ,
						{ dataField : "totalCount",      headerText : "총건수" , dataType : "numeric"} ,
						{ dataField : "smpJdgP",      headerText : "부적합율" , dataType : "numeric",formatString : "#,##0.#"}

	                   ];
	myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		showFooter : true,
		height:600,
		enableCellMerge : true
    });

	// 푸터 설정
	var footerObject = [ {labelText : "",positionField : "#base"},
	                     {labelText : "계 : ",positionField : "codeName"},
	                     {dataField : "smpJdg",positionField : "smpJdg",operation : "SUM",formatString : "#,##0"},
	                     {dataField : "totalCount",positionField : "totalCount",operation : "SUM",formatString : "#,##0"},

	                     {dataField : "smpJdgP",positionField : "smpJdgP",formatString : "#,##0.#",//formatString : "#,##0.##",
							labelFunction:function(value, columnValues, footerValues){

							var newValue = footerValues[2] / footerValues[3] *100
							if(footerValues[2] =="0"){
								//if(item.smpJdg ="0"){
								return Number(0);
							}else{
								return newValue;
							}

							 }
						}
	];
	 AUIGrid.setFooter(myGridID03, footerObject);
}

function btnEvent(){
	//조회
	$('#sa04Btn01').click(function() {
		fn_search_grid("/sa/jumHighRiskCount.lims","sa04SearchForm", "#grid_wrap01");
		fn_search_grid("/sa/jumHighRiskCount2.lims","sa04SearchForm", "#grid_wrap02");
		fn_search_grid("/sa/jumHighRiskCount3.lims","sa04SearchForm", "#grid_wrap03");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
	$('#BtnExcel2').click(function(){
		AUIGrid.setProperty("#grid_wrap02", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_wrap02", false, {});
	});
	$('#BtnExcel3').click(function(){
		AUIGrid.setProperty("#grid_wrap03", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_wrap03", false, {});
	});
}
</script>

<article class="subConStit">
<h6>점별고위험군 실적</h6>
	<div class="tbBtnBox">
		<button id="sa04Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
</article>

<form id="sa04SearchForm">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th>연도</th>
			<td class="wd20p"><select id="year" name="year"></select></td>
			<th>월</th>
			<td><select id="month" name="month">
			</select></td>
		</tr>
	</table>
</form>

<section class="mgT10 tb01_2">
    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>
</section>

<article class="subConStit">
<h6>점별고위험군 유형별 총계</h6>
	<div class="tbBtnBox">
		<button id="BtnExcel2" class="tbBtn">엑셀</button>
	</div>
</article>

<section class="mgT10 tb01_2">
    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>
</section>

<article class="subConStit">
<h6>고위험군 점별 총계</h6>
	<div class="tbBtnBox">
		<button id="BtnExcel3" class="tbBtn">엑셀</button>
	</div>
</article>

<section class="mgT10 tb01_2">
    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>
</section>
