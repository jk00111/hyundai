<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	var mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {code:"'E','F'"});
	jsonComboForm("mtlrClCd", "ALL", null,"rs1001MsearchForm", mtlrClCdLst);
	var useYnLst = [{code:"Y", codeName:"사용"},{code:"N", codeName:"사용안함"}];

	initGrid(useYnLst);
	initGtid2(useYnLst);
	initGrid3();
	initGrid4();
	initEvent();

	fnSearchRsRfsdGrup1Lst("#grid_rs1001M", 1);
});
function initGrid4() {
	var columnLayout = [{
		dataField : "mtlrCd",
		headerText : "실험단품코드",
		visible : false
	},{
		dataField : "prdtCode",
		headerText : "OMS단품코드",
		visible : false
	},{
		dataField : "prdtName",
		headerText : "단품명",
		style : "tbLft"
	},{
		dataField : "mtlrClCd",
		headerText : "단품구분코드",
		visible : false
	},{
		dataField : "mtlrClNm",
		headerText : "분류",
		style : "tbLft"
	}];
	var auiGridProps = fnAuiGridProps2(550, false);
	AUIGrid.create("#grid4_rs1001M", columnLayout, auiGridProps);
}
function initGrid3() {
	var columnLayout = [{
		dataField : "rfsdGrup1Cd",
		headerText : "표준품그룹1IDX",
		visible : false
	},{
		dataField : "rfsdGrup2Cd",
		headerText : "표준품그룹2IDX",
		visible : false
	},{
		dataField : "rfsdIdx",
		headerText : "표준단품IDX",
		visible : false
	},{
		dataField : "mtlrCd",
		headerText : "실험단품코드",
		visible : false
	},{
		dataField : "prdtName",
		headerText : "표준품단품",
		style : "tbLft",
		editable: false
	},{
		dataField : "shlfeDt",
		headerText : "유통기한",
		width : "20%",
		dataType : "date",
		editRenderer : calendarRenderer
	},{
		dataField : "makr",
		headerText : "제조사",
		style : "tbLft"
	},{
		dataField : "dsusDt",
		headerText : "폐기일",
		width : "20%",
		dataType : "date",
		editRenderer : calendarRenderer
	}];
	var auiGridProps = fnAuiGridProps2(200, true);
	AUIGrid.create("#grid3_rs1001M", columnLayout, auiGridProps);
}
function initGtid2(useYnLst) {
	var columnLayout = [{
		dataField : "rfsdGrup1Cd",
		headerText : "표준품그룹1IDX",
		visible : false
	},{
		dataField : "rfsdGrup2Cd",
		headerText : "표준품그룹2IDX",
		visible : false
	},{
		dataField : "rfsdGrup2Nm",
		headerText : "표준품구분",
		style : "tbLft"
	},{
		dataField : "useYn",
		headerText : "사용여부",
		width : "15%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(useYnLst, value)
		},
		editRenderer : ddlLstRenderer(useYnLst)
	}];
	var auiGridProps = fnAuiGridProps();
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid2_rs1001M", columnLayout, auiGridProps);
	//click
	AUIGrid.bind("#grid2_rs1001M", "cellClick", function(event){
		var items = event.item;
		if(items.length <= 0 || items.length > 1) {
			alert("표준품그룹명2를 선택해 주세요.");
			fnSearchRsRfsdGrup2Lst("", 2);
		} else if(fnIsEmpty($.trim(items.rfsdGrup2Cd))) {
			fnSearchRsRfsdGrup2Lst("", 2);
		} else
			fnSearchRsRfsdLst(items);
	});
	// 행추가 이벤트 바인딩
	AUIGrid.bind("#grid2_rs1001M", "addRowFinish", function(event) {
		auiAddRowHandler(event, "#grid2_rs1001M", "rfsdGrup2Nm");
	});
	AUIGrid.bind("#grid2_rs1001M", "cellEditCancel", function(event){
		cellEditCancelHandler(event, "#grid2_rs1001M", "rfsdGrup2Nm");
	});
}
function initGrid(useYnLst) {
	var columnLayout = [{
		dataField : "rfsdGrup1Cd",
		headerText : "표준품그룹1IDX",
		visible : false
	},{
		dataField : "rfsdGrup1Nm",
		headerText : "표준품그룹",
		style : "tbLft"
	},{
		dataField : "useYn",
		headerText : "사용여부",
		width : "15%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(useYnLst, value)
		},
		editRenderer : ddlLstRenderer(useYnLst)
	}];
	var auiGridProps = fnAuiGridProps();
	AUIGrid.create("#grid_rs1001M", columnLayout, auiGridProps);
	//click
	AUIGrid.bind("#grid_rs1001M", "cellClick", function(event){
		var items = event.item;
		if(items.length <= 0 || items.length > 1) {
			alert("표준품그룹을 선택해 주세요.");
			fnSearchRsRfsdGrup1Lst("#grid_rs1001M", 2);
		} else if(fnIsEmpty($.trim(items.rfsdGrup1Cd))) {
			fnSearchRsRfsdGrup1Lst("#grid_rs1001M", 2);
		} else
			fnSearchRsRfsdGrup2Lst({rfsdGrup1Cd:items.rfsdGrup1Cd}, 1);
	});
	// 행추가 이벤트 바인딩
	AUIGrid.bind("#grid_rs1001M", "addRowFinish", function(event) {
		auiAddRowHandler(event, "#grid_rs1001M", "rfsdGrup1Nm");
	});
	AUIGrid.bind("#grid_rs1001M", "cellEditCancel", function(event){
		cellEditCancelHandler(event, "#grid_rs1001M", "rfsdGrup1Nm");
	});
}
function fnAuiGridProps() {
	return {
	selectionMode : "multipleCells",
	enableSorting : true,
	showRowNumColumn : true,
	rowNumHeaderText:"번호",
	editable : true,
	softRemovePolicy : "exceptNew",
	noDataMessage:"표준품 그룹이 없습니다.",
	height:150
	};
}
function fnAuiGridProps2(height, type) {
	return {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showRowCheckColumn : true,
		noDataMessage:"표준품이 없습니다.",
		softRemoveRowMode : false,
		editable: type,
		height:height
	};
}
//표준품 단품명 조회
function fnSearchRsRfsdLst(items) {
	$('#rs1001MsearchForm').find('#rfsdGrup1Cd').val(items.rfsdGrup1Cd);
	$('#rs1001MsearchForm').find('#rfsdGrup2Cd').val(items.rfsdGrup2Cd);
	AUIGrid.setGridData("#grid3_rs1001M", fn_search_grid_add("rs/selectRsRfsdLst.lims", "#grid3_rs1001M", $('#rs1001MsearchForm').serializeFormJSON()));
	//오른쪽 grid search
	$('#rs1001Mbtn03').click();
}
//표준품 그룹2 조회 → 단품명 reset
function fnSearchRsRfsdGrup2Lst(data, type) {
	if(type == 1)
		fn_search_grid_data("rs/selectRsRfsdGrup2Lst.lims", "#grid2_rs1001M", data);
	AUIGrid.setGridData("#grid3_rs1001M", []);
	AUIGrid.setGridData("#grid4_rs1001M", []);
	/*
	$('#rs1001Mbtn03').click(); //오른쪽 grid search
	*/
	//form reset
	fnRsRfsdFormReset();
}
function fnRsRfsdFormReset() {
	//$('#'+formId)[0].reset();
	$('#rs1001MsearchForm input').each(function(){
		$('#'+$(this).prop('id')).val("");
	});
}
//표준품 그룹1 조회 → 표준품명, 표준품 단품명 reset
function fnSearchRsRfsdGrup1Lst(gId, type) {
	if(type == 1)
		fn_search_grid("rs/selectRsRfsdGrup1Lst.lims", "", gId);
	AUIGrid.setGridData("#grid2_rs1001M", []);
	AUIGrid.setGridData("#grid3_rs1001M", []);
}
function cellEditCancelHandler(event, myGridID, columnName) {
	if(event.dataField == columnName) {
		//이름 입력 안하면 삭제.
		if(fnIsEmpty($.trim(event.item[columnName]))) {
			AUIGrid.removeRow(myGridID, event.rowIndex);
		}
	}
}
//addRowFinish 이벤트 핸들링
function auiAddRowHandler(event, myGridID, columnName) {
	// 행 추가 시 추가된 행에 선택자가 이동합니다.
	// 이 때 칼럼은 기존 칼럼 그래도 유지한채 이동함.
	// 원하는 칼럼으로 선택자를 보내 강제로 편집기(inputer) 를 열기 위한 코드
	var selected = AUIGrid.getSelectedIndex(myGridID);
	if(selected.length <= 0) {
		return;
	}

	var rowIndex = selected[0];
	var colIndex = AUIGrid.getColumnIndexByDataField(myGridID, columnName);
	AUIGrid.setSelectionByIndex(myGridID, rowIndex, colIndex); // name 으로 선택자 이동

	// 빈행 추가 후 isbn 에 인푸터 열기
	AUIGrid.openInputer(myGridID);
};
function fnAddGrid(gId, param) {
	AUIGrid.forceEditingComplete(gId, null);

	var data = {};
	if(gId == 'grid_rs1001M') {
		data.rfsdGrup1Cd = "";
		data.rfsdGrup1Nm = "";
	} else {
		data.rfsdGrup1Cd = param;
		data.rfsdGrup2Cd = "";
		data.rfsdGrup2Nm = "";
	}
	data.useYn = "Y";
	AUIGrid.addRow('#'+gId, data, 'last');

	if(gId == 'grid_rs1001M')
		fnSearchRsRfsdGrup1Lst(gId, 2);
	else
		fnSearchRsRfsdGrup2Lst("", 2);
}
function fnGrupSave(gId, type) {
	//add
	var addG = AUIGrid.getAddedRowItems(gId);
	//edit
	var uptG = AUIGrid.getEditedRowItems(gId);
	if(uptG.length <= 0  && addG <= 0 ) {
		alert("수정된 표준품그룹"+type+"이 없습니다.");
		return;
	}

	//grid validation check
	var chckCol = [];
	if(type === 1)
		chckCol = ["rfsdGrup1Nm"];
	else
		chckCol = ["rfsdGrup2Nm"];

	if(gridValidationCheck(gId, chckCol))
		return;

	var data = {};
	if(addG.length > 0)
		data.addLst = addG;
	if(uptG.length > 0)
		data.uptLst = uptG;
	data.chngId = '${session.userId}';
	var rSave = fnAjaxAction2("rs/saveRsRfsdGrup"+type+"Lst.lims", JSON.stringify(data),"POST");
	if(rSave > 0) {
		alert("저장되었습니다.");
		if(type==1)
			fnSearchRsRfsdGrup1Lst(gId, 1);
		else {
			var selItm = AUIGrid.getSelectedItems("#grid_rs1001M");
			if(selItm.length <= 0 || selItm.length > 1) {
				fnSearchRsRfsdGrup1Lst(gId, 2);
				return;
			}
			fnSearchRsRfsdGrup2Lst({rfsdGrup1Cd:selItm[0].item.rfsdGrup1Cd}, 1);
		}
	}
}
function rsRfsdKeyCheck(msg) {
	//key가 empty면 return
	var key1 = $('#rs1001MsearchForm').find('#rfsdGrup1Cd').val();
	var key2 = $('#rs1001MsearchForm').find('#rfsdGrup2Cd').val();
	if(fnIsEmpty($.trim(key1)) || fnIsEmpty($.trim(key2))) {
		alert("저장된 표준품구분을 선택 후 발주단품목록을 " + msg);
		return false;
	}
	return true;
}
function moveItem(type) {
	if(!rsRfsdKeyCheck("이동해주세요."))
		return;
	var lGrid = "#grid3_rs1001M";
	var rGrid = "#grid4_rs1001M";

	switch (type) {
	case 1:
		//오른쪽 grid
		var lChckItm = AUIGrid.getCheckedRowItems(lGrid);
	    var rItm = AUIGrid.getGridData(rGrid);
		if(lChckItm.length > 0) {
			var items = [];
			for(var i in lChckItm) {
				lChckItm[i].item.shlfeDt = "";
				lChckItm[i].item.dsusDt = "";
				lChckItm[i].item.makr = "";
				items.push(lChckItm[i].item);
			}
			AUIGrid.addRow(rGrid, uniqueAdd(items, rItm, "mtlrCd"), 'last');
			AUIGrid.removeCheckedRows(lGrid);
		} else
			alert("선택된 발주단품목록이 없습니다.");
		break;
	default:
		//오른쪽 grid
		var rChckItm = AUIGrid.getCheckedRowItems(rGrid);
	    var lItm = AUIGrid.getGridData(lGrid);
		if(rChckItm.length > 0) {
			var items = [];
			for(var i in rChckItm)
				items.push(rChckItm[i].item);

			AUIGrid.addRow(lGrid, uniqueAdd(items, lItm, "mtlrCd"), 'last');
			AUIGrid.removeCheckedRows(rGrid);
		} else
			alert("선택된 발주단품목록이 없습니다.");
		break;
	}
}
function initEvent() {
	//그룹1추가
	$('#rs1001Mbtn01').click(function(){
		fnAddGrid('grid_rs1001M', null);
	});
	//그룹2추가
	$('#rs1001Mbtn04').click(function(){
		var selItem = AUIGrid.getSelectedItems("#grid_rs1001M");
		if(selItem.length <= 0 || selItem.length > 1) {
			alert("표준품그룹1을 선택해주세요.");
		} else if(fnIsEmpty($.trim(selItem[0].item.rfsdGrup1Cd))) {
			alert("표준품그룹1을 저장 후 추가해주세요.");
		} else
			fnAddGrid('grid2_rs1001M', selItem[0].item.rfsdGrup1Cd);
	});
	//그룹1저장
	$('#rs1001Mbtn02').click(function(){
		fnGrupSave("#grid_rs1001M", 1);
	});
	//그룹2저장
	$('#rs1001Mbtn05').click(function(){
		fnGrupSave("#grid2_rs1001M", 2);
	});
	//발주단품목록
	$('#rs1001Mbtn03').click(function(){
		var param = $('#rs1001MsearchForm').serializeFormJSON();
		var data = fn_search_grid_add("rs/selectOmMtlrMstLst.lims", "#grid4_rs1001M", param);

		//왼쪽 list가져오기
		var itemsL = AUIGrid.getGridData("#grid3_rs1001M");

		AUIGrid.setGridData("#grid4_rs1001M", uniqueAdd(data, itemsL, "mtlrCd"));
	});
	//왼→오
	$('#rs1001Mbtn07').click(function(){
		moveItem(1);
	});
	$('#rs1001Mbtn08').click(function(){
		moveItem(2);
	});
	//표준품 단품명 저장
	$('#rs1001Mbtn06').click(function(){
		//validation check 표준품 그룹 2가 선택되어 있는지?
		if(!rsRfsdKeyCheck("저장해주세요."))
			return;

		//grid 유통기한, 폐기일, 제조사...?
		/* var chckCol = ["shlfeDt", "dsusDt", makr];
		if(gridValidationCheck(gridId, chckCol))
			return; */

		var grid = "#grid3_rs1001M";
		// 추가된 행 아이템들(배열)
		var addItms = AUIGrid.getAddedRowItems(grid);
		// 수정된 행 아이템들(배열)
		var editItms = AUIGrid.getEditedRowItems(grid);
		// 삭제된 행 아이템들(배열)
		var delItms = AUIGrid.getRemovedItems(grid);

		if(addItms.length<=0&&editItms.length<=0&&delItms.length<=0) {
			alert("수정된 표준품 단품이 없습니다.");
			return;
		}
		data =  $('#rs1001MsearchForm').serializeFormJSON();
		data.chngId = '${session.userId}';
		var gLst = AUIGrid.getGridData(grid);
		if(gLst.length>0)
			data.addRfsdLst = gLst;

		//db저장
		var saveType = fnAjaxAction2("rs/rsRfsdLstSave.lims",JSON.stringify(data),'POST');
		if(saveType > 0) {
   			alert('저장이 완료되었습니다.');
   			//조회
   			var selItems = AUIGrid.getSelectedItems("#grid2_rs1001M");
   			if(selItems.length <= 0 || selItems.length > 1) {
   				alert("표준품그룹명2를 선택해 주세요.");
				fnSearchRsRfsdGrup2Lst("", 2);
   				return;
   			} else
   				fnSearchRsRfsdLst(selItems[0].item);
		}
	});
}
</script>
<div id="subWrap">
	<section class="subConArea mgT5">
		<div class="conLine conLineBoxWdR5">
			<article class="subConStit">
				<h6>표준품 그룹</h6>
				<div class="tbBtnBox">
					<button type="button" id="rs1001Mbtn01" class="tbBtn">추가</button>
					<button type="button" id="rs1001Mbtn02" class="tbBtn">저장</button>
				</div>
			</article>
			<div id="grid_rs1001M" class="gridResize"></div>
			<article class="subConStit">
				<h6>표준품 구분</h6>
				<div class="tbBtnBox">
					<button type="button" id="rs1001Mbtn04" class="tbBtn">추가</button>
					<button type="button" id="rs1001Mbtn05" class="tbBtn">저장</button>
				</div>
			</article>
			<div id="grid2_rs1001M" class="gridResize"></div>
			<article class="subConStit">
				<h6>표준품 단품</h6>
				<div class="tbBtnBox">
					<button type="button" id="rs1001Mbtn06" class="tbBtn">저장</button>
				</div>
			</article>
			<div id="grid3_rs1001M" class="gridResize"></div>
		</div>
		<div style="margin-right: 1%; margin-left: 1%; width:4%; float: left; margin-top: 500px; text-align: center;">
			<div id="tbBtnBox">
				<div>
					<button id="rs1001Mbtn07" class="raBtn raBtn10">></button>
				</div>
				<div class="mgT15">
					<button id="rs1001Mbtn08" class="raBtn raBtn10"><</button>
				</div>
			</div>
		</div>
		<div class="conLine conLineBoxWdR5" id="om0201MrightDiv">
	    	<article class="subConStit">
	        	<h6>발주단품목록</h6>
	        	<div class="tbBtnBox">
					<button type="button" id="rs1001Mbtn03" class="tbBtn">조회</button>
				</div>
	       	</article>
	       	<form id="rs1001MsearchForm" name="rs1001MsearchForm" onsubmit="return false;">
				<input type="hidden" id="rfsdGrup1Cd" name="rfsdGrup1Cd" />
				<input type="hidden" id="rfsdGrup2Cd" name="rfsdGrup2Cd" />
				<table class="tb02 mgT5 mgB5">
					<tr>
						<th class="wd20p">분류</th>
						<td>
							<select id="mtlrClCd" name="mtlrClCd" class="wd100p"></select>
						</td>
						<th class="wd23p">발주단품명</th>
						<td>
							<input type="text" id="prdtName" name="prdtName" class="wd100p">
						</td>
					</tr>
				</table>
			</form>
	       	<div id="grid4_rs1001M" class="gridResize"></div>
	    </div>
	</section>
</div>