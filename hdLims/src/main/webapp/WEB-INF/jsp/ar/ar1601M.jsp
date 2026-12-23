<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

	<article class="subConStit">
		<h6>세부조회</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar16MBtn02" class="tbBtn">조회</button>
			<button type="button" id="ar16MBtn98" class="tbBtn">엑셀</button>
		</div>
	</article>

	<form id="searchForm" name="searchForm" onsubmit="return false;">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th class="wd8p">의뢰구분</th>
			<td colspan="3">
				<select id="reqSe1" name="reqSe1" class="wd30p"></select>
				<select id="reqSe2" name="reqSe2" class="wd30p"></select>
				<select id="reqSe3" name="reqSe3" class="wd30p"></select>
			</td>
			<th class="wd8p">의뢰번호</th>
			<td>
				<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
				<span class="mgL5 mgR5"> ~ </span>
				<div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
			</td>
			<th class="wd8p">시료번호</th>
			<td>
				<input type="text" id="smpNo" name="smpNo" class="wd100p"/>
			</td>
			<th class="wd8p">의뢰제목</th>
			<td>
				<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">시료유형</th>
			<td>
				<input type="text" id="prdlstNm" name="prdlstNm" class="wd100p"/>
			</td>
			<th class="wd8p">시료명</th>
			<td>
				<input type="text" id="smpNm" name="smpNm" class="wd100p"/>
			</td>
			<th class="wd8p">항목명</th>
			<td>
				<input type="text" id="repsItmNm" name="repsItmNm" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">세부항목</th>
			<td>
				<input type="text" id="itmNm" name="itmNm" class="wd100p"/>
			</td>
			<th class="wd8p">담당자</th>
			<td>
				<input type="text" id="rstNm" name="rstNm" class="wd100p"/>
			</td>
			<th class="wd8p">비고</th>
			<td>
				<input type="text" id="smpRm" name="smpRm" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">WIS코드</th>
			<td>
				<input type="text" id="wisCd" name="wisCd" class="wd100p"/>
			</td>
			<th class="wd8p">제조원</th>
			<td>
				<input type="text" id="mnfct" name="mnfct" class="wd100p"/>
			</td>
			<th class="wd8p">시료업체명</th>
			<td>
				<input type="text" id="smpEntpNm" name="smpEntpNm" class="wd100p"/>
			</td>
		</tr>
	</table>
	</form>
<section class="mgT10 tb01_2">
	<div id="grid_wrap" class="gridResize"></div>
</section>

</div>
<script type="text/javascript">
$(document).ready(function() {

	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#reqDtStr').val(fnGetToday(1,0));
	$('#reqDtEnd').val(fnGetToday(0,0));

	// 의뢰구분(대/중/소분류) 콤보 - 통합조회와 같은 공통코드 L01, L02, L03
	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify({"list":[{"preCode":"L01"},{"preCode":"L02"},{"preCode":"L03"}]}), 'POST');
	jsonComboForm("reqSe1", "null", "ALLNAME", "searchForm", getCodeList(codeList, "L01"));
	jsonComboForm("reqSe2", "null", "ALLNAME", "searchForm", getCodeList(codeList, "L02"));
	jsonComboForm("reqSe3", "null", "ALLNAME", "searchForm", getCodeList(codeList, "L03"));

	initGrid();
	initEvent();
	$('#ar16MBtn02').click();
	$('#smpNo').focus();
});
function initGrid(){

	var columnLayout = [
					{ dataField : "rdmsId",         headerText : "rdms", editable: false, width : 40,
					labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		            	return "";
		        	},
					renderer : {
						type : "IconRenderer",
						iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
						iconHeight : 16,
						iconPosition : "right",
						iconFunction : function(rowIndex, columnIndex, value, item) {
						   return iconSearch;
						},
						onclick : function(rowIndex, columnIndex, value, item) {
							fn_RDMS_Viewer({reqNo:item.reqNo});
						}
					  }
					} ,
					{ dataField : "reqNo", headerText : "의뢰번호", width : 100 },
					{ dataField : "reqTitle", headerText : "의뢰제목", width : 180, style : "tbLft" },
					{ dataField : "reqDt", headerText : "의뢰일자", width : 100},
					{ dataField : "reqSe1Nm", headerText : "대분류", width : 100, style : "tbLft"},
					{ dataField : "reqSe2Nm", headerText : "중분류", width : 100, style : "tbLft"},
					{ dataField : "reqSe3Nm", headerText : "소분류", width : 100, style : "tbLft"},
					{ dataField : "smpNo", headerText : "시료번호", width : 100},
					{ dataField : "storeNm", headerText : "점", width : 100},
					{ dataField : "brandNm", headerText : "브랜드", width : 100},
					{ dataField : "smpNm", headerText : "시료명", width : 180, style : "tbLft"},
					{ dataField : "prdlstNm", headerText : "시료유형", width : 140, style : "tbLft"},
					{ dataField : "reqState", headerText : "진행상태", width : 80, style : "tbLft"},
					{ dataField : "smpJdg", headerText : "시료판정", width : 80},
					{ dataField : "repsItmNm", headerText : "항목명", width : 140, style : "tbLft"},
					{ dataField : "itmNm", headerText : "세부항목", width : 140, style : "tbLft"},
					{ dataField : "specVal", headerText : "기준", width : 140, style : "tbLft"},
					{ dataField : "labCd", headerText : "시험분야", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "A") {
	            				return "미생물";
	            			} else if(value == "B") {
	            				return "이화학";
	            			} else if(value == "C") {
	            				return "잔류물질";
	            			} else if(value == "D") {
	            				return "유전자";
	            			}
	            			return value;
	            		}
					},
					{ dataField : "rstNm", headerText : "담당자", width : 140},
					{ dataField : "rstVal", headerText : "결과값", width : 140},
					{ dataField : "markVal", headerText : "표기값", width : 140},
					{ dataField : "itmJdg", headerText : "항목판정", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "L11001") {
	            				return "적합";
	            			} else if(value == "L11002") {
	            				return "부적합";
	            			}else if(value == "L11004") {
	            				return "합격";
	            			}else if(value == "L11005") {
	            				return "불합격";
	            			}
	            			return value;
	            		}
					},
				    { dataField : "entpNm",        headerText : "의뢰업체명",		width : "7%",	style:"tbLft"} ,
				    { dataField : "reqUserNm",     headerText : "의뢰자", width : 60},
				    { dataField : "wisCd",     headerText : "WIS코드", width : 60},
				    { dataField : "mnfct",     headerText : "제조원", width : 60},
				    { dataField : "smpEntpNm", headerText : "시료업체명", width : 100, style : "tbLft"},
				    { dataField : "smpRm",     headerText : "비고", width : 60}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

	fn_Enter_Search("searchForm", "ar16MBtn02");
}

function initEvent(){
	//조회
	$('#ar16MBtn02').click(function() {
		fn_search_grid("ar/totalSelect.lims", "searchForm", "#grid_wrap");
	});
}
$("#ar16MBtn98").click(function(){
	AUIGrid.setProperty("#grid_wrap", "exportURL", "export.lims");
	AUIGrid.exportToXlsx("#grid_wrap", false, {});
});

$('input#smpNo').bind("change keyup input", function(){
	var value = $(this).val();
	if(value.length == 7) {
		fn_search_grid_data("/ar/ar16SmpBarcode.lims", "#grid_wrap", {smpNo:value});
	}
});

</script>