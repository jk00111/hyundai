<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

	<article class="subConStit">
		<h6>식약처 기준 로그</h6>
		<div class="tbBtnBox">
			<button type="button"  id="sa05Btn01" class="tbBtn">조회</button>
		</div>
	</article>

	<form id="searchForm">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th>기준</th>
			<td><select id="specSe" name="specSe"></select>
			</td>
			<th class="wd8p">수정일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="lastUpdtDtm" name="lastUpdtDtm" /></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox dateBox2"><input type="text" id="lastUpdtDtm2" name="lastUpdtDtm2" /></div>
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

	jsonComboForm("specSe", "IN", null, "searchForm",
			[
			 {code:"IN",codeName:"개별기준"},{code:"CM",codeName:"공통기준"}
			])

	fnDatePickerImg("lastUpdtDtm");
	fnDatePickerImg("lastUpdtDtm2");
	$('#lastUpdtDtm').val(fnGetToday(1,0));
	$('#lastUpdtDtm2').val(fnGetToday(0,0));

	initGrid();
	initEvent();
	$('#sa05Btn01').click();
});
function initGrid(){

	var columnLayout = [
					{ dataField : "specSe", headerText : "기준구분", width : 100,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "IN") {
	            				return "개별기준규격";
	            			} else if(value == "CM") {
	            				return "공통기준규격";
	            			}
	            			return value;
	            		}
					},
					{ dataField : "specSeq", headerText : "일련번호", width : 100, style : "tbLft" },
					{ dataField : "lastUpdtDtm", headerText : "업데이트일시", width : 100},
					{ dataField : "prdlstCdNm", headerText : "식품유형", width : 100},
					{ dataField : "testitmNm", headerText : "시험항목", width : 180},
					{ dataField : "piamKorNm", headerText : "단서조항", width : 140},
					{ dataField : "specVal", headerText : "기준규격", width : 80},
					{ dataField : "specValSumup", headerText : "기준규격요약", width : 140},
					{ dataField : "updtPrvns", headerText : "수정사유", width : 140},
					{ dataField : "valdBegnDt", headerText : "유효 시작일", width : 140},
					{ dataField : "valdEndDt", headerText : "유효 종료일", width : 140}

	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });


}

function initEvent(){
	//조회
	$('#sa05Btn01').click(function() {
		fn_search_grid("sa/specLogSelect.lims", "searchForm", "#grid_wrap");
	});
}

</script>