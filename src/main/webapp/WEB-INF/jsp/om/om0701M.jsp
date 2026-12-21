<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L35'});
	jsonComboForm("state", "ALL", null,"om0701MsearchForm", stateLst);
	fnOrdrYrCombo("om0701MsearchForm");

	initEvent();
	initGrid(stateLst);
	initGrid2();

	//기본조회
	$('#om0701Mbtn01').click();
});
function initGrid2() {
	var columnLayout = [{
		dataField : "mtlrseqCd",
		headerText : "단품일련코드",
		width : "12%",
		editable : false
	},{
		dataField : "ordrIdx",
		headerText : "발주Idx",
		visible : false
	},{
		dataField : "ordrNo",
		headerText : "차수",
		visible : false
	},{
		dataField : "mtlrCd",
		headerText : "실험단품코드",
		visible : false
	},{
		dataField : "ivtrDio",
		headerText : "구분",
		width : "5%",
		editable : false
	},{
		dataField : "mtlrClNm",
		headerText : "단품구분",
		style : "tbLft",
		width : "13%",
		editable : false
	},{
		dataField : "prdtName",
		headerText : "단품명",
		style : "tbLft",
		width : "18%",
		editable : false
	},{
		dataField : "mtlrChrgId",
		headerText : "담당자아이디",
		visible : false
	},{
		dataField : "mtlrChrgNm",
		headerText : "담당자",
		width : "10%",
		editable : false
	},{
		dataField : "inUserId",
		headerText : "입고자아이디",
		visible : false
	},{
		dataField : "inUserNm",
		headerText : "입고자",
		width : "10%",
		editable : false
	},{
		dataField : "inDt",
		headerText : "입고일",
		width : "13%",
		dataType : "date",
		editRenderer : calendarRenderer
	},{
		dataField : "shlifeDt",
		headerText : "유통기한",
		width : "13%",
		dataType : "date",
		editRenderer : calendarRenderer
	},{
		dataField : "etc",
		headerText : "비고",
		style : "tbLft",
		width : "20%"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showRowCheckColumn : true,
		editable:true,
		showStateColumn : true,
		noDataMessage:"발주 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid2_om0701M", columnLayout, auiGridProps);
	//날짜입력 유효성검사
	AUIGrid.bind("#grid2_om0701M", "cellEditEndBefore", function(event){
		if(event.dataField == 'inDt' || event.dataField == 'shlifeDt'){
			return calendarValidator(event);
		}else{
			return event.value;
		}
	});
}
function fnSearchInUser(idx){
	new LayerPop('subWrap', '/rs/rs0102P.lims?saveType='+idx).open();
}
function getUserReturnValue(returnValue) {
	var gridId = "#grid2_om0701M";
	var data = {};
	data.inUserId = returnValue.userId;
	data.inUserNm = returnValue.userNm;

	if(returnValue.saveType == 'ALL') {
		var chklst = AUIGrid.getCheckedRowItems(gridId);
		for(var i in chklst)
			AUIGrid.updateRow(gridId, data, chklst[i].rowIndex);

		//checkbox clear
		AUIGrid.setAllCheckedRows(gridId, false);
	} else
		AUIGrid.updateRow(gridId, data, "selectedIndex");
}
function initGrid(stateLst){
	initOmOrdrInfoGird("#grid_om0701M", stateLst);
	AUIGrid.bind("#grid_om0701M", "cellClick", function(event){
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1) {
			//아래 그리드 reset
			fnSubGridReset();
			return;
		}
		fnMtlrIvtrGridSearch(items);
	});
}
//발주목록 조회
function fnMtlrIvtrGridSearch (items) {
	fn_search_grid_data("om/selectOmMtlrIvtrList.lims", "#grid2_om0701M", {ordrIdx:items.ordrIdx, ordrNo:items.ordrNo});
}
function fnSubGridReset() {
	AUIGrid.setGridData("#grid2_om0701M", []);
}
function initEvent() {
	$('#om0701Mbtn01').click(function(){
		fnSearchOmOrdr("om0701MsearchForm", "#grid_om0701M");
		fnSubGridReset();
	});
	//저장
	$('#om0701Mbtn03').click(function(){
		//수정된 grid data확인
		var editItms = AUIGrid.getEditedRowItems("#grid2_om0701M");
		if(editItms.length <= 0) {
			alert("수정된 데이터가 없습니다.");
			return;
		}
		//validation 입고자가 수정되었을 경우, 입고일, 유통기한도 입력되었는지??
		var mUserId = '${session.userId}';
		var mUserNm = '${session.userNm}';

		var data = {};
		data.saveMtlrIvtr = editItms;
		data.inUserId = mUserId;

		var saver = fnAjaxAction2("om/updateOmMtlrIvtrInLst.lims",JSON.stringify(data),'POST');
		if(saver > 0) {
			alert("저장되었습니다.");
			var sel = AUIGrid.getSelectedItems("#grid_om0701M");
			if(sel.length <= 0 || sel.length > 1) {
				//아래 그리드 reset
				fnSubGridReset();
				return;
			}
			var items = [];
			for(var i in editItms) {
				items.push({
				  _$uid : editItms[i]._$uid
				, inUserId  : mUserId
				, inUserNm  : mUserNm
				});
			}
			AUIGrid.updateRowsById("#grid2_om0701M", uniqueArray(items, "_$uid"), false);
			//리셋전에 바코드 출력
			//fnPrintRd(editItms);
			AUIGrid.resetUpdatedItems("#grid2_om0701M", 'all');
		}
	});
	//바코드 출력
	$('#om0701Mbtn02').click(function(){
		var chkLst = AUIGrid.getCheckedRowItems("#grid2_om0701M");
		if(chkLst.length <= 0) {
			alert("체크된 단품이 없습니다.");
			return;
		}
		var chkItems = [];
		for(var i in chkLst)
			chkItems.push(chkLst[i].item);

		fnPrintRd(chkItems);
		//checkbox clear
		AUIGrid.setAllCheckedRows("#grid2_om0701M", false);
	});
}
function fnPrintRd(items) {

	for(var i in items) {
		var width = "420px";
		var height = "200px";
		var data = "?mtlrseqCd=" + items[i].mtlrseqCd;
		var pop = window.open("cm/rdOmView.lims" +data , "omRd"+i, "width="+width+", height="+height+", toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
	//    var pop = window.open("/cm/rdArView.lims" +data , "omRd"+i, "width="+width+", height="+height+", toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");

	}
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>구매정보목록</h6>
		<div class="tbBtnBox">
			<button type="button" id="om0701Mbtn01" class="tbBtn">조회</button>
		</div>
	</article>
	<form id="om0701MsearchForm" name="om0701MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">구매년도</th>
				<td>
					<select id="ordrYr" name="ordrYr" class="wd100p"></select>
				</td>
				<th class="wd10p">구매월</th>
				<td>
					<select id="ordrMt" name="ordrMt" class="wd100p">
						<option value="">전체</option>

						<c:forEach begin="1" end="12" varStatus="sc">
							<option value="${sc.count}">${sc.count}</option>
						</c:forEach>
					</select>
				</td>
				<th class="wd10p">구매명칭</th>
				<td>
					<input type="text" id="title" name="title" class="wd100p"/>
				</td>
				<th class="wd10p">진행상태</th>
				<td>
					<select id="state" name="state" class="wd100p"></select>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_om0701M" class="gridResize"></div>
	<div id="subWrap2">
		<article class="subConStit">
			<h6>발주목록</h6>
			<div class="tbBtnBox">
				<button type="button" id="om0701Mbtn02" class="tbBtn">선택바코드출력</button>
				<button type="button" id="om0701Mbtn03" class="tbBtn">저장</button>
			</div>
		</article>
		<div id="grid2_om0701M" class="gridResize"></div>
	</div>
</div>