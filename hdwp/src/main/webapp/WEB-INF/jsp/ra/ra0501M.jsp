<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>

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
		<th class="wd8p">의뢰일</th>
		<td>
			<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
		    <span class="mgL5 mgR5"> ~ </span>
		    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
		</td>
		<th class="wd8p">의뢰번호</th>
		<td>
			<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
		</td>
		<th class="wd8p">시료번호</th>
		<td>
			<input type="text" id="smpNo" name="smpNo" class="wd100p"/>
		</td>
	</tr>
	<tr>
		<th class="wd8p">의뢰제목</th>
		<td>
			<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
		</td>
		<th class="wd8p">시료유형</th>
		<td>
			<input type="text" id="prdlstNm" name="prdlstNm" class="wd100p"/>
		</td>
		<th class="wd8p">시료명</th>
		<td>
			<input type="text" id="smpNm" name="smpNm" class="wd100p"/>
		</td>
	</tr>
	<tr>
		<th class="wd8p">생산자</th>
		<td>
			<input type="text" id="fMkerNm" name="fMkerNm" class="wd100p"/>
		</td>
		<th class="wd8p">취급자인증</th>
		<td>
		<input type="text" id="fTrtmtCrtfcNo" name="fTrtmtCrtfcNo" class="wd100p"/>
		</td>
		<th class="wd8p">생산자인증</th>
		<td>
		<input type="text" id="fMakerCrtfcNo" name="fMakerCrtfcNo" class="wd100p"/>
		</td>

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

initGrid();
initEvent();
$('#ar16MBtn02').click();
$('#reqNo').focus();
});
function initGrid(){

var columnLayout = [

				{ dataField : "reqNo", headerText : "의뢰번호", width : 100 },
				{ dataField : "reqTitle", headerText : "의뢰제목", width : 270, style : "tbLft" },
				{ dataField : "reqDt", headerText : "의뢰일자", width : 100},
				{ dataField : "smpNo", headerText : "시료번호", width : 100},
				{ dataField : "smpNm", headerText : "시료명", width : 220, style : "tbLft"},
				{ dataField : "prdlstNm", headerText : "시료유형", width : 140, style : "tbLft"},
				{ dataField : "fMkerNm", headerText : "생산자", width : 100},
				{ dataField : "fEcoYn", headerText : "친환경여부", width : 100},
				{ dataField : "fTrtmtCrtfcNo", headerText : "취급자 인증", width : 180},
				{ dataField : "fMakerCrtfcNo", headerText : "생산자 인증", width : 180},
				//{ dataField : "reqState", headerText : "진행상태", width : 80, style : "tbLft"},
				{ dataField : "smpJdg", headerText : "시료판정", width : 80,
    		    	styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
    					if(value == "부적합") {
    						return "my-cell-style1";
    					}
    					return "my-cell-style2";
    				}
    		    }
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
	fn_search_grid("ra/totalSelect.hdwp", "searchForm", "#grid_wrap");
});
}
$("#ar16MBtn98").click(function(){
AUIGrid.setProperty("#grid_wrap", "exportURL", "export.lims");
AUIGrid.exportToXlsx("#grid_wrap", false, {});
});

</script>

