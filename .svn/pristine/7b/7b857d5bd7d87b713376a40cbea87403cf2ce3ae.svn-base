<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDateCombo();
});

function fnDateCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", "sa01SearchForm", useDtLst);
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
						{ dataField : "codeName",      headerText : "점명",cellMerge : true } ,
						{ dataField : "totalCount2",      headerText : "구분" } ,
						{ dataField : "ar01",      headerText : "1월" , dataType : "numeric"} ,
						{ dataField : "ar02",      headerText : "2월" , dataType : "numeric"} ,
						{ dataField : "ar03",      headerText : "3월" , dataType : "numeric"} ,
						{ dataField : "ar04",      headerText : "4월" , dataType : "numeric"} ,
						{ dataField : "ar05",      headerText : "5월" , dataType : "numeric"} ,
						{ dataField : "ar06",      headerText : "6월" , dataType : "numeric"} ,
						{ dataField : "ar07",      headerText : "7월" , dataType : "numeric"} ,
						{ dataField : "ar08",      headerText : "8월" , dataType : "numeric"} ,
						{ dataField : "ar09",      headerText : "9월" , dataType : "numeric"} ,
						{ dataField : "ar10",      headerText : "10월" , dataType : "numeric"} ,
						{ dataField : "ar11",      headerText : "11월" , dataType : "numeric"} ,
						{ dataField : "ar12",      headerText : "12월" , dataType : "numeric"} ,
						{ dataField : "arSum",      headerText : "계" , dataType : "numeric",formatString : "#,##0.##",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								if(item.totalCount2 !="부적합율"){
									return Number( item.ar01 + item.ar02 + item.ar03 + item.ar04 + item.ar05
											 + item.ar06 + item.ar07 + item.ar08 + item.ar09 + item.ar10 + item.ar11 + item.ar12);
								}else{
									return Number( (item.ar01 + item.ar02 + item.ar03 + item.ar04 + item.ar05
											 + item.ar06 + item.ar07 + item.ar08 + item.ar09 + item.ar10 + item.ar11 + item.ar12)/12);
								}

							}
						}
	                   ];
	myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		noDataMessage:"조회 목록이 없습니다.",
		showRowNumColumn:false,
		height:gridHeight("grid_wrap01"),
	//	showFooter : true,
		enableCellMerge : true,
		footerHeight : 60, // 푸터 높이
    });

	// 푸터 설정
	var footerObject = [ {labelText : "",positionField : "#base"},
	                     {positionField : "codeName",
								labelFunction : function(value, columnValues, footerValues) {
									return "<br>계<br>";
								}
						 },
	                     {positionField : "totalCount2",
	                    		labelFunction : function(value, columnValues, footerValues) {
	                    			return "부적합 :<br>부적합율 :<br>총건수 :";
	                    		}
	                     },
	                     {dataField : "ar01",positionField : "ar01",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar02",positionField : "ar02",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar03",positionField : "ar03",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar04",positionField : "ar04",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar05",positionField : "ar05",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar06",positionField : "ar06",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar07",positionField : "ar07",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar08",positionField : "ar08",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar09",positionField : "ar09",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar10",positionField : "ar10",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar11",positionField : "ar11",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "ar12",positionField : "ar12",operation : "SUM",formatString : "#,##0",
	                    			},
	                     {dataField : "arSum",positionField : "arSum",operation : "SUM",formatString : "#,##0",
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
function footerLabelFunction(value, columnValues, footerValues) {

	min = "1";
	max = "2";
	sum = "3";

	// footer labelFunction 에서 반환하는 값이 바로 푸터에 출력됨.
	return min + "<br>" + max + "<br>"  + sum;
}
function btnEvent(){
	//조회
	$('#sa01Btn01').click(function() {
		fn_search_grid("/sa/complainCount.lims","sa01SearchForm", "#grid_wrap01");
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap01", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_wrap01", false, {});
	});
}
</script>

<article class="subConStit">
<h6>클레임 현황</h6>
	<div class="tbBtnBox">
		<button id="sa01Btn01" class="tbBtn">조회</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
</article>

<form id="sa01SearchForm">
	<table class="tb02 mgT10 mgB20">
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
