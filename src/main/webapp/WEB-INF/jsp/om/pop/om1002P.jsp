<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	var mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {});
	jsonComboForm("mtlrClCd", "NON", null,"om1002SearchForm", mtlrClCdLst);

	initGrid("#grid_om1002P", true);
	initGrid("#grid2_om1002P", false);

	initBtn();
});
function fnColumn() {
	return [{
		dataField : "keyCode",
		headerText : "OMSKEY",
		visible : false
	},{
		dataField : "prdtCode",
		headerText : "단품코드",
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
		headerText : "단품구분코드명",
		style : "tbLft",
		width : "25%"
	},{
		dataField : "prdtUnitname",
		headerText : "단위",
		width : "13%"
	},{
		dataField : "prdtUnitcost",
		headerText : "단가",
		width : "20%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "prdtSpec",
		headerText : "규격",
		width : "25%"
	}];
}
function initGrid(gridId, chk) {
	var columnLayout = fnColumn();
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showRowCheckColumn : chk,
		showStateColumn : !chk,
		softRemoveRowMode : false,
		noDataMessage:"조회 목록이 없습니다."
	};
	AUIGrid.create(gridId, columnLayout, auiGridProps);
	AUIGrid.resize(gridId, $('.popContent').width()*0.45, $('.popContent').height()-150);
}
function fnMove (type) {
	var lGrid = "#grid_om1002P";
	var rGrid = "#grid2_om1002P";
	switch (type) {
	case 1:
		//왼쪽 체크된 리스트들 가져옴
		var checkedItemsL = AUIGrid.getCheckedRowItems(lGrid);
		var r_data = [];
		var cnt = 0;
		if(checkedItemsL.length > 0) {
			for(var i in checkedItemsL)
				r_data[cnt++] = checkedItemsL[i].item;

			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rGrid, r_data, 'last');
		} else
			alert("선택된 목록이 없습니다.");

		AUIGrid.removeCheckedRows(lGrid);
		break;

	default:
		break;
	}
}
function initBtn (){
	$('#om1002Pbtn01').click(function(){
		var gData = fn_search_grid_add("om/selectHomsList.lims", "#grid_om1002P", $("#om1002SearchForm").serializeFormJSON());
		var itemsR = AUIGrid.getGridData("#grid2_om1002P");
		AUIGrid.setGridData("#grid_om1002P", uniqueAdd(gData, itemsR, "keyCode"));
	});
	//→
	$('#om1002Pbtn03').click(function(){
		fnMove(1);
	});
	//저장
	$('#om1002Pbtn02').click(function(){
		var gridId = "#grid2_om1002P";
		//추가, 삭제데이터 확인
		var addedRowItems = AUIGrid.getAddedRowItems(gridId);
		var removedRowItems = AUIGrid.getRemovedItems(gridId);

		if(addedRowItems.length<=0 && removedRowItems.length<=0) {
			alert("수정된 데이터가 없습니다.");
			return;
		}
		var chckCol = ["prdtName","mtlrClNm"];
		if(gridValidationCheck(gridId, chckCol))
			return;

		var data = {};
		if(addedRowItems.length > 0)
			data.addMlst = addedRowItems;
		if(removedRowItems.length > 0)
			data.delMlst = removedRowItems;

		data.userId = '${session.userId}';

		//alert(JSON.stringify(data))
		//DB저장
		var saveType = fnAjaxAction2("om/omMtlrMstSave.lims",JSON.stringify(data),'POST');
		if(saveType > 0) {
			if(confirm("저장되었습니다. 팝업창을 닫으시겠습니까?")) {
				//부모창 다시 조회
				$('#om1001Mbtn01').click();
				$('#pop03Btn').click();
			} else
				$('#om1002Pbtn01').click();
		}
	});
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd1000 hei500">
		<article class="subConStit">
		<h6>시약마스터 등록</h6>
		<div class="tbBtnBox">
			<button id="om1002Pbtn01" class="tbBtn">조회</button>
			<input type="reset" id="pop03Btn" value="취소">
		</div>
		</article>
		<form id="om1002SearchForm" name="om1002SearchForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd20p">분류</th>
					<td>
						<select id="mtlrClCd" name="mtlrClCd" class="wd100p"></select>
					</td>
					<th class="wd20p">단품명</th>
					<td>
						<input type="text" id="prdtName" name="prdtName" class="wd100p"/>
					</td>
					<th>규격</th>
					<td>
						<input type="text" id="prdtSpec" name="prdtSpec" class="wd100p"/>
					</td>
				</tr>
			</table>
		</form>
		<div class="conLine conLineBoxWdR5">
			<article class="subConStit">
			<h6>OMS 목록</h6>
			</article>
			<div id="grid_om1002P"></div>
		</div>
		<div style="margin-right: 1%; margin-left: 1%; width:4%; float: left; margin-top: 160px;">
			<div id="tbBtnBox">
				<div>
					<button id="om1002Pbtn03" class="raBtn raBtn10">></button>
				</div>
			</div>
		</div>
		<div class="conLine conLineBoxWdR5">
			<article class="subConStit">
			<h6>저장 목록</h6>
			<div class="tbBtnBox">
				<button id="om1002Pbtn02" class="tbBtn">저장</button>
			</div>
			</article>
			<div id="grid2_om1002P"></div>
		</div>
	</div>
</section>