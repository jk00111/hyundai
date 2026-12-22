<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/rs/rfsdGrid.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	//콤보
	var rsRfsdGrup1Lst = fnAjaxAction("rs/rsRfsdGrup1Combo.lims", {});
	jsonComboForm("rfsdGrup1Cd", "ALL", null,"rs0701MsearchForm", rsRfsdGrup1Lst);
	var rsRfsdGrup2Lst = fnAjaxAction("rs/rsRfsdGrup2Combo.lims", {});
	jsonComboForm("rfsdGrup2Cd", "ALL", null,"rs0701MsearchForm", rsRfsdGrup2Lst);

	initGrid();
	initGrid2();
	initEvent(rsRfsdGrup2Lst);

	//기본조회
	$('#rs0701Mbtn01').click();
});
function initGrid2() {
	initRfsdChckGird("#grid2_rs0701M");
	AUIGrid.bind("#grid2_rs0701M", "cellClick", function(event){
		var items = event.item;
		if(items.length <=0 || items.length > 1) {
			alert("표준품 중간점검 이력을 선택해주세요");
			return;
		}
		fnViewPage("rs/rs0801M.lims", 'contents', {rfsdChckIdx:items.rfsdChckIdx});
		//left menu
		setLeftMenu("060800");
		$('#nav02').text("표준품 중간점검");
	});
}
function initGrid() {
	initRfsdGird("#grid_rs0701M", true, false);
	AUIGrid.bind("#grid_rs0701M", "cellClick", function(event){
		AUIGrid.setGridData("#grid2_rs0701M", []);
		var items = event.item;
		if(items.length <=0 || items.length > 1) {
			alert("표준품 정보를 선택해주세요");
			return;
		}
		//grid2 select
		fn_search_grid_data("rs/selectRsRfsdChekLst.lims", "#grid2_rs0701M", {rfsdIdx:items.rfsdIdx});
	});
}
function initEvent(rsRfsdGrup2Lst) {
	//조회
	$('#rs0701Mbtn01').click(function(){
		var param = $('#rs1001MsearchForm').serializeFormJSON();
		fn_search_grid_data("rs/selectRsRfsdInfoLst.lims", "#grid_rs0701M", param);
		AUIGrid.setGridData("#grid2_rs0701M", []);
	});
	//select Change
	$('#rfsdGrup1Cd').change(function(){
		var val = $(this).val();
		var list = rsRfsdGrup2Lst;
		if(!fnIsEmpty($.trim(val)))
			list = getCodeList(rsRfsdGrup2Lst, val);
		jsonComboForm("rfsdGrup2Cd", "ALL", null,"rs0701MsearchForm", list);
	});
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>표준품 조회</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0701Mbtn01" class="tbBtn">조회</button>
		</div>
	</article>
	<form id="rs0701MsearchForm" name="rs0701MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>표준품그룹</th>
				<td>
					<select id="rfsdGrup1Cd" name="rfsdGrup1Cd" class="wd45p"></select>
					<select id="rfsdGrup2Cd" name="rfsdGrup2Cd" class="wd45p"></select>
				</td>
				<th>표준품구분</th>
				<td>
					<input type="text" id="prdtName" name="prdtName" class="wd100p"/>
				</td>
				<th>제조사</th>
				<td>
					<input type="text" id="makr" name="makr" class="wd100p"/>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_rs0701M" class="gridResize"></div>
	<article class="subConStit">
		<h6>표준품 중간점검 이력</h6>
	</article>
	<div id="grid2_rs0701M" class="gridResize"></div>
</div>