<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	//콤보
	var rsRfsdGrup1Lst = fnAjaxAction("rs/rsRfsdGrup1Combo.lims", {});
	jsonComboForm("rfsdGrup1Cd", "ALL", null,"rs0801Pform", rsRfsdGrup1Lst);
	var rsRfsdGrup2Lst = fnAjaxAction("rs/rsRfsdGrup2Combo.lims", {});
	jsonComboForm("rfsdGrup2Cd", "ALL", null,"rs0801Pform", rsRfsdGrup2Lst);

	initPopGrid();
	initPopEvent(rsRfsdGrup2Lst);

	fnSearchPopGrid2();
});
function fnSearchPopGrid2() {
	var data = [];
	if(typeof $('#grid2_rs0801M div') != 'undefined')
		data = AUIGrid.getGridData("#grid2_rs0801M");

	AUIGrid.setGridData("#grid2_rs0801P", data);
	fnSearchPopGrid1(data);
}
function fnSearchPopGrid1(data2) {
	var param = $('#rs0801Pform').serializeFormJSON();
	var data = fn_search_grid_add("rs/selectRsRfsdInfoLst.lims", "#grid_rs0801P", param);
	//중복검사
	AUIGrid.setGridData("#grid_rs0801P", uniqueAdd(data, data2, "rfsdIdx"));
}
function initPopGrid() {
	initRfsdGird("#grid_rs0801P", false, true);
	initRfsdGird("#grid2_rs0801P", false, true);
}
function fnPopMove(grid1, grid2) {
	//위에 체크된 리스트들 가져옴
	var chckLst = AUIGrid.getCheckedRowItems(grid1);
	var r_data = [];
	if(chckLst.length > 0) {
		var items = AUIGrid.getGridData(grid2);
		for(var i in chckLst)
			r_data.push(chckLst[i].item);
		//아래 Grid에 붙여 넣기
		AUIGrid.addRow(grid2, uniqueAdd(r_data, items, "rfsdIdx"), 'last');
	} else
		alert("선택된 표준품이 없습니다.");
	AUIGrid.removeCheckedRows(grid1);
}
function popMoveBtn(type) {
	var grid1 = "#grid_rs0801P";
	var grid2 = "#grid2_rs0801P";
	switch (type) {
	case 1: 	//∨
		fnPopMove(grid1, grid2);
		break;
	default: 	//∧
		fnPopMove(grid2, grid1);
		break;
	}
}
function fnPopSelectItems() {
	//아래 그리드 item 들
	var items = AUIGrid.getGridData("#grid2_rs0801P");
	if(typeof getRfsdReturnValue === 'function')
		getRfsdReturnValue(items);
	$('#pop03Btn').click();
}
function initPopEvent(rsRfsdGrup2Lst) {
	//select Change
	$('#rfsdGrup1Cd').change(function(){
		var val = $(this).val();
		var list = rsRfsdGrup2Lst;
		if(!fnIsEmpty($.trim(val)))
			list = getCodeList(rsRfsdGrup2Lst, val);
		jsonComboForm("rfsdGrup2Cd", "ALL", null,"rs0801Pform", list);
	});
	//조회
	$('#rs0801Pbtn01').click(function(){
		var data2 = AUIGrid.getGridData("#grid2_rs0801P");
		fnSearchPopGrid1(data2);
	});
	//∨, ∧
	$('#rs0801Pbtn03').click(function(){
		popMoveBtn(1);
	});
	$('#rs0801Pbtn04').click(function(){
		popMoveBtn(2);
	});
	//선택
	$('#rs0801Pbtn02').click(function(){
		fnPopSelectItems();
	});
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd80p">
		<article class="subConStit">
		<h6>표준품 조회</h6>
		<div class="tbBtnBox">
			<button id="rs0801Pbtn01" class="tbBtn">조회</button>
			<button id="rs0801Pbtn02" class="tbBtn">선택</button>
			<input type="reset" id="pop03Btn" value="취소">
		</div>
		</article>
		<form id="rs0801Pform">
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd15p">표준품그룹</th>
					<td>
						<select id="rfsdGrup1Cd" name="rfsdGrup1Cd" class="wd45p"></select>
						<select id="rfsdGrup2Cd" name="rfsdGrup2Cd" class="wd45p"></select>
					</td>
					<th class="wd15p">표준품명</th>
					<td>
						<input type="text" id="prdtName" name="prdtName" class="wd100p"/>
					</td>
				</tr>
			</table>
		</form>
		<div id="grid_rs0801P" class="gridResize"></div>
		<div class="mgT15 mgB15" style="text-align: center;">
			<div id="tbBtnBox">
				<button id="rs0801Pbtn03" class="raBtn raBtn10 mgR15">∨</button>
				<button id="rs0801Pbtn04" class="raBtn raBtn10">∧</button>
			</div>
		</div>
		<div id="grid2_rs0801P" class="gridResize mgB10"></div>
	</div>
</section>