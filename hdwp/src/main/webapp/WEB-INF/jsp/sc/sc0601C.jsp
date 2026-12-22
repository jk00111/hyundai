<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initGridSc06C();
	btnEventSc06C();

	//연구소인 경우 전체 조회가능, 연구소가 아닐경우 본인의 점만 볼 수 있음
	if('${session.labSeYn}' != 'Y') {
		$('#sc06Btn02').hide();
		$('#sc06Btn03').hide();
		$('#sc06Btn05').hide();
		$('#sc06Btn06').hide();
	}

	//기본조회
	$('#sc06Btn01').click();
});
function initGridSc06C() {
	var data = {"list":[{"preCode":"P22"},{"preCode":"P21"},{"preCode":"P20"},{"preCode":"P23"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.hdwp", JSON.stringify(data), 'POST');

	var mrrqltSeList	= getCodeList(codeList, "P22");
	var kndSeList   	= getCodeList(codeList, "P21");
	var teamSeList   	= getCodeList(codeList, "P20");
	var mimmValSeList   = getCodeList(codeList, "P23");
	var useYnList = [{"code":"Y", "codeName":"사용"}, {"code":"N", "codeName":"미사용"}];

	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "teamSe",
		headerText : "팀분류",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(teamSeList, value);
		},
		editRenderer : ddlLstRenderer(teamSeList)
	},{
		dataField : "kndSe",
		headerText : "종류",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(kndSeList, value);
		},
		editRenderer : ddlLstRenderer(kndSeList)
	},{
		dataField : "mrrqltSe",
		headerText : "재질",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mrrqltSeList, value);
		},
		editRenderer : ddlLstRenderer(mrrqltSeList)
	},{
		dataField : "specVal",
		headerText : "기준",
		//width : "10%",
		editRenderer : {
			type : "InputEditRenderer",
			validator : function(oldValue, newValue, rowItem) {
				return validationNum(oldValue, newValue, rowItem);
			}
		}
	},{
		dataField : "mimmValSe",
		headerText : "미만/이상",
		//width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mimmValSeList, value);
		},
		editRenderer : ddlLstRenderer(mimmValSeList)
	},{
		dataField : "useYn",
		headerText : "사용여부",
		//width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(useYnList, value);
		},
		editRenderer : ddlLstRenderer(useYnList)
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		editable : true,
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		//showStateColumn : true,
		processValidData : true,
		softRemovePolicy : "exceptNew",
		noDataMessage:"표시할 내용이 없습니다.",
		height:(gridHeight("grid_sc0601C")-40)
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0601C", columnLayout, auiGridProps);
	// 에디팅 정상 종료 이벤트 바인딩
	AUIGrid.bind("#grid_sc0601C", "cellEditEndBefore", auiCellEditingHandler);
}
//에디팅 종료 이벤트
function auiCellEditingHandler(event) {
	if(event.dataField == "teamSe" || event.dataField == "kndSe" || event.dataField == "mrrqltSe") {

		if(fnIsEmpty($.trim(event.item.teamSe))||fnIsEmpty($.trim(event.item.kndSe))||fnIsEmpty($.trim(event.item.mrrqltSe)))
			return event.value;

		event.item[event.dataField] = event.value;
		//오른쪽 데이터 모두 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0601C");
		for(var i in itemsR) {
			if(i == event.rowIndex)
				continue;

			if(itemsR[i].teamSe==event.item.teamSe && itemsR[i].kndSe==event.item.kndSe && itemsR[i].mrrqltSe==event.item.mrrqltSe) {
				alert("동일한 " + event.headerText + "의 품목이 존재합니다.");
				return event.oldValue;
			}
		}
	}
	return event.value;
}
//기준 Validation 숫자만..
function validationNum(oldValue, newValue, rowItem) {
	var isValid = false;
	//엔터, 행바꿈, 왼쪽오른쪽 공백 제거
	newValue = newValue.replace(/[\r|\n|\s+|\s+$]/g,"");
	var result_matcher = /^\d+(?:[.]\d+)?$/;
	if(result_matcher.test(newValue)) {
		isValid = true;
	}
	// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
	return {"validate" : isValid, "message"  : "숫자를 입력하세요." };;
}
//버튼 이벤트
function btnEventSc06C () {
	//조회
	$('#sc06Btn01').click(function(){
		fn_search_grid("sc/selectAtpSpecList.hdwp", "sc0601CSeachForm", "#grid_sc0601C");
	});
	//추가
	$('#sc06Btn02').click(function(){
		var r_data = [];
		r_data.push({
			"teamSe" : "",
			"kndSe" : "",
			"mrrqltSe" : "",
			"specVal" : "",
			"mimmValSe" : "",
			"useYn" : "Y"
		});
		AUIGrid.addRow("#grid_sc0601C", r_data, 'last');
	});
	//삭제
	$('#sc06Btn03').click(function(){
		AUIGrid.removeRow("#grid_sc0601C", "selectedIndex");
	});
	//삭제취소
	$('#sc06Btn05').click(function(){
		// 선택 행 삭제 취소(선택 행이 삭제 됐다면...)
		AUIGrid.restoreSoftRows("#grid_sc0601C", "selectedIndex");
		// 전체 삭제 취소
		//AUIGrid.restoreSoftRows(myGridID, "all");
	});
	//복사
	/* $('#sc06Btn04').click(function(){

	}); */
	//저장
	$('#sc06Btn06').click(function(){
		var data = {};
		//수정, 삭제, 추가 아이템들 얻기
		var addedRowItems = AUIGrid.getAddedRowItems("#grid_sc0601C");
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0601C");
		var removedRowItems = AUIGrid.getRemovedItems("#grid_sc0601C");

		if(addedRowItems.length > 0)
			data.addGridList = addedRowItems;

		if(editedRowItems.length > 0)
			data.updateGridList = editedRowItems;

		if(removedRowItems.length > 0)
			data.delGridList = removedRowItems;

		//GridvalidationCheck
		if(!fnIsEmpty(data))  {
			var chckCol = ["teamSe", "kndSe", "mrrqltSe", "specVal", "mimmValSe", "useYn"];
			if(gridValidationCheck("#grid_sc0601C", chckCol))
				return;
		}
		//저장
		data.userId = '${session.userId}';
		var saveType = fnAjaxAction2("sc/sc0601CSave.hdwp",JSON.stringify(data),'POST');
		if(Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
			//다시 조회
			$('#sc06Btn01').click();
		}
	});

}
</script>
<div id="sc0601CDiv">
	<article class="subConStit">
	<h6>ATP기준관리 조회</h6>

	<div class="tbBtnBox">
		<button id="sc06Btn01" class="tbBtn">조회</button>
		<button id="sc06Btn02" class="tbBtn">추가</button>
<!-- 		<button id="sc06Btn04" class="tbBtn">복사</button> -->
		<button id="sc06Btn03" class="tbBtn">삭제</button>
		<button id="sc06Btn05" class="tbBtn">삭제취소</button>
	</div>
	</article>
	<form id="sc0601CSeachForm">
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_sc0601C" class="w100p gridResize"></div>
	</form>

	<article class="subConStit">
	<div class="tbBtnBox">
		<button id="sc06Btn06" class="tbBtn">저장</button>
	</div>
	</article>

</div>