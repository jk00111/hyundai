<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initGrid01();
	initGrid02();
	btnEvent();

	jsonComboForm("check", "NULL", null, "FarmSeachForm",
			[
			 {code:"FARM_PLANT_NM",codeName:"농장명"},
		     {code:"ADDRS",codeName:"주소"}
			])
	$('#po02Btn01').click();
});

// 그리드 초기세팅
function initGrid01(){

	//칼럼 레이아웃 작성
	var columnLayout01 = [
		{ dataField : "farmPlantNm", headerText : "농장명", style : "tbLft", width : "20%" },
		{ dataField : "addrs", headerText : "주소", style : "tbLft" },
		{ dataField : "useAt", headerText : "거래여부", width : 140,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "Y") {
    				return "사용";
    			} else if(value == "N") {
    				return "사용안함";
    			}
    			return value;
    		}
		},
		{ dataField : "createDate", headerText : "등록일", width : 140},
		{ dataField : "userNm", headerText : "작성자", width : 140},
		{ dataField : "createId", headerText : "작성자id", width : 10, visible : false},
		{ dataField : "fileId", headerText : "fileId", width : 10, visible : false},
		{ dataField : "farmPlantCd", headerText : "farmPlantCd", width : 140, visible : false}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap01", "cellDoubleClick", function( event ) {
    	var item = event.item;
		item.viewMode = 'view';
		fnViewPage('po/po0201I.hdwp', 'contents',item);
	});
    AUIGrid.bind("#grid_wrap01", "selectionChange", function(event) {
		var selectedItems = event.selectedItems;
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("FarmSeachForm", rowInfo.item);
		farmPlantCd = FarmSeachForm.farmPlantCd.value
		fn_search_grid_data("po/parmPlantResult.hdwp", "#grid_wrap02",{farmPlantCd:farmPlantCd}); //분석결과
    });
}

function initGrid02(){

	//칼럼 레이아웃 작성
	var columnLayout02 = [
		{ dataField : "reqNo", headerText : "의뢰번호", width : 100},
		{ dataField : "smpNo", headerText : "시료번호", width : 100},
		{ dataField : "reqTitle", headerText : "의뢰제목", style : "tbLft"},
		{ dataField : "smpNm", headerText : "시료명", style : "tbLft"},
		{ dataField : "farmPlantCd", headerText : "농장코드", visible : false},
		{ dataField : "reqUserId", headerText : "의뢰담당자ID", width : 140, visible : false},
		{ dataField : "smpJdg", headerText : "판정", width : 100},
		{ dataField : "reqDt", headerText : "의뢰일자", width : 100},
		{ dataField : "reqUserNm", headerText : "의뢰담당자", width : 70}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
}

function btnEvent(){
    //조회
    $('#po02Btn01').click(function() {
      	searchGrid(myGridID01);
    });
    //등록
    $('#po02Btn02').click(function() {
    	fnViewPage('po/po0201I.hdwp', 'contents', null);
    });
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("po/selectFarmPlant.hdwp", "FarmSeachForm", grid);
};

</script>
<div id="in0101mDiv">
<article class="subConStit">

<h6>농장목록</h6>

<div class="tbBtnBox">
	<button id="po02Btn01" class="tbBtn">조회</button>
	<button id="po02Btn02" class="tbBtn">농장 등록</button>
</div>

</article>
<form id="FarmSeachForm" onsubmit="return false;">
	<input type="hidden" id="farmPlantCd" name="farmPlantCd" >
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td>
    	<select id="check" name="check" class="wd140"></select> &nbsp
    	<input type="text" id="checkText" name="checkText" class="wd360"/>
    </td>
    <th class="wd10p">거래여부</th>
    <td>
		<input type="radio" id="useY" name="useAt" value="Y" CHECKED>YES
	  	<input type="radio" id="useN" name="useAt" value="N">NO
    </td>
  	</tr>
</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>
</div>

<article class="subConStit">
<h6>시험 분석 결과</h6>

<div class="tbBtnBox">
	<button id="po02BtnReport" class="tbBtn">성적서 출력</button>
</div>

</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>


