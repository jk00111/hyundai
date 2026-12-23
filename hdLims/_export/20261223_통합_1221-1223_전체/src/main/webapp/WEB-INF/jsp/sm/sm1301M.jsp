<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<div id="subWrap">
	<article class="subConStit">
		<h6>의뢰 목록</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar01MBtn02" class="tbBtn">조회</button>
		</div>
	</article>

	<form id="ar0101SearchForm" onsubmit="return false;">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th class="wd8p">의뢰제목</th>
			<td >
				<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
			</td>
			<th class="wd8p">의뢰일</th>
			<td >
				<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰부서</th>
			<td >
				<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p"/>
			</td>
			<th>의뢰번호</th>
			<td>
				<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰자</th>
			<td >
				<input type="text" id="reqUserNm" name="reqUserNm" class="wd100p"/>
			</td>
			<th class="wd8p">의뢰업체명</th>
			<td >
				<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
			</td>
		</tr>
	</table>
	</form>
	<div id="gridL_wrap" class="gridResize"></div>
</div>

<script type="text/javascript">
$(document).ready(function() {
	initSearch();
	initGrid();
	initEvent();

	$('#ar01MBtn02').click();
});

function initSearch(){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#ar0101SearchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#ar0101SearchForm').find('#reqDtEnd').val(fnGetToday(-1,0));

	ajaxComboForm("reqSe1", "L01", "null", "ALLNAME", "ar0101SearchForm");
	ajaxComboForm("reqSe2", "L02", "null", "ALLNAME", "ar0101SearchForm");
	ajaxComboForm("reqSe3", "L03", "null", "ALLNAME", "ar0101SearchForm");
}

function initGrid(){
	var columnLayout = [
	                    { dataField : "reqVrtlYn",     headerText : "구분", width : 70,
	                    	labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "Y") {
		            				return "포탈의뢰";
		            			} else if(value == "N") {
		            				return "림스의뢰";
		            			}
		            			return value;
		            		}
	                    } , //구분
	                    { dataField : "reqDt",         headerText : "의뢰일자", width : 80,} ,
	                    { dataField : "reqNo",         headerText : "의뢰번호", width : 80,} ,
	                    { dataField : "reqTitle",      headerText : "의뢰제목", style:'tbLft'} ,
	                    /* { dataField : "reqStateNm",    headerText : "진행상황", width: 80}, */
	                    { dataField : "reqDeptNm",     headerText : "의뢰부서", width : 150, style : "tbLft"} ,
	                    { dataField : "reqUserNm",     headerText : "의뢰자", width : 80,} ,
	                    { dataField : "entpNm",        headerText : "의뢰업체명", width : 150, style : "tbLft"}
	                   ];

	AUIGrid.create("#gridL_wrap", columnLayout, { //의뢰 그리드
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
		showRowCheckColumn : false,// 체크박스 표시 설정
		rowNumHeaderText:"번호",
		noDataMessage:"조회 목록이 없습니다.",
		height:gridHeight("gridL_wrap")
    });

	AUIGrid.bind("#gridL_wrap", "cellDoubleClick", function(event) {

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		$('#subTab_sub1').removeClass("active").addClass("active");
		$('#subTab_menu1').click();
		fnViewPage("/sm/sm1301I.lims", "subTab_sub1", {reqNo:items.reqNo});

	});

}

function initEvent(){
	//신규의뢰
	$('#ar01MBtn01').click(function() {
		$('#subTab_sub1').removeClass("active").addClass("active");
		$('#subTab_menu1').click();
		fnViewPage("/sm/sm1301I.lims", "subTab_sub1", null);
	});

	//의뢰목록 조회
	$('#ar01MBtn02').click(function() {
		var str = $('#ar0101SearchForm').serializeFormJSON();
			str.srcMenuCd = '010100';
			fn_search_grid_data("/sm13/selectListReq.lims", "#gridL_wrap", str);
	});
}
function smpLayout(smpVal){
	var showCol = [];
	var hideCol = [];

	var a = ["prdlstNm","pBrandMstNm", "pBrandMstPop","shlifeDt","packDt","pItemMnftNo","pLabelReqYn","lmFileId"];
	var b = ["fFarmPlantNm", "fMkerNm","fEcoYn","fTrtmtCrtfcNo","fMakerCrtfcNo"];
	var c = ["mFarmFishNm"];
	var d = ["aPrcplantNm", "aSlthuNm", "shlifeDt","packDt", "aIdntfcNo","fEcoYn", "fTrtmtCrtfcNo","fMakerCrtfcNo"];

	switch(smpVal){
		case "L05001":
			showCol = a;
			hideCol = b.concat(c,d);
			break;
		case "L05002":
			showCol = b;
			hideCol = a.concat(c,d);
			break;
		case "L05003":
			showCol = c;
			hideCol = a.concat(b,d);
			break;
		case "L05004":
			showCol = d;
			hideCol = a.concat(b,c);
			break;
		default:break;
	}
	AUIGrid.hideColumnByDataField("#grid_wrap", hideCol );
	AUIGrid.showColumnByDataField("#grid_wrap", showCol );
}
</script>
