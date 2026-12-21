<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	fnDatePickerImg("chngDate1");
	fnDatePickerImg("chngDate2");
	$('#chngDate1').val(fnGetToday(12, 0));
	$('#chngDate2').val(fnGetToday(0, 0));

	//콤보 상태 L33
	var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L33'});
	jsonComboForm("state", "NON", '',"rs0601MsearchForm", stateLst);
	//기술책임자
	var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skil", "${session.userId}", "ALLNAME","rs0601MsearchForm", skilIdLst);

	initGrid(stateLst);
	initBtnEvent();

	//기본조회
	$('#rs0601Mbtn01').click();
});
function searchGridRs0601M () {
	if(fnIsEmpty($('#userId').val()))
		AUIGrid.setGridData("#grid_rs0601M", []);
	else {
		var data = $("#rs0601MsearchForm").serializeFormJSON();
		var gData = fn_search_grid_add("rs/selectRsMdumDiarCnfmList.lims", "#grid_rs0601M", data);
		AUIGrid.setGridData("#grid_rs0601M", gData);
		/* if(gData.length > 0) {
			if(fnIsEmpty($('#skil').val()))
				$('#skil').val(gData[0].skilId);
		} */
	}
}
function initGrid (stateLst) {
	var columnLayout = [{
		dataField : "mdumDiarIdx",
		headerText : "배지분석일지IDX",
		visible : false
	},{
		dataField : "mdumMakeIdx",
		headerText : "배지제조IDX",
		visible : false
	},{
		dataField : "mdumCd",
		headerText : "배지코드",
		visible : false
	},{
		dataField : "mdumNm",
		headerText : "배지명",
		style : "tbLft",
		width : "13%"
	},{
		dataField : "mdumBrandNm",
		headerText : "브랜드명",
		style : "tbLft",
		width : "10%"
	},{
		dataField : "makeDt",
		headerText : "제조일자",
		width : "10%"
	},{
		dataField : "lotNo",
		headerText : "LOT번호",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "pasgCd",
		headerText : "계대코드",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "chngId",
		headerText : "작성자아이디",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "작성자",
		width : "8%"
	},{
		dataField : "chngDate",
		headerText : "승인요청일",
		width : "10%"
	},{
		dataField : "veriDt",
		headerText : "검증일",
		width : "10%"
	},{
		dataField : "cmplDt",
		headerText : "완료일",
		width : "10%"
	},{
		dataField : "rstVal",
		headerText : "결과/기준",
		width : "10%"
	},{
		dataField : "skilId",
		headerText : "기술책임자아이디",
		visible : false
	},{
		dataField : "skilNm",
		headerText : "기술책임자",
		width : "8%"
	},{
		dataField : "substId",
		headerText : "대결자아이디",
		visible : false
	},{
		dataField : "substNm",
		headerText : "대결자",
		width : "8%"
	},{
		dataField : "skilCnfmDate",
		headerText : "결재확인일",
		width : "10%"
	},{
		dataField : "state",
		headerText : "진행상태",
		width : "8%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(stateLst, value)
		}
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		showRowCheckColumn : true,
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"결재 목록이 없습니다.",
		height:gridHeight("grid_rs0601M")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0601M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0601M", "cellDoubleClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		new LayerPop('subWrap', 'rs/rs0502P.lims?mdumMakeIdx='+event.item.mdumMakeIdx+'&mdumDiarIdx='+event.item.mdumDiarIdx).open();
	});
}
function initBtnEvent () {
	//조회
	$('#rs0601Mbtn01').click(function(){
		searchGridRs0601M();
	});
	//승인
	$('#rs0601Mbtn02').click(function(){
		//체크된 list조회
		var chckLst = AUIGrid.getCheckedRowItems("#grid_rs0601M");
		if(chckLst.length == 0) {
			alert("선택된 배지검증일지가 없습니다.\n체크박스를 체크해 주세요");
			return;
		}
		var param = {};
		var dataLst = [];
		for(var i in chckLst) {
			var data = {};
			if('${session.userId}' != chckLst[i].item.skilId)
				data.substId = '${session.userId}';
			data.mdumDiarIdx = chckLst[i].item.mdumDiarIdx;

			dataLst.push(data);
		}
		param.uptDiarDtlList=dataLst;
		//저장
		if(!confirm(chckLst.length + "건의 배지검증일지를 승인하시겠습니까?"))
			return;

		//alert(JSON.stringify(param));
		var saveType = fnAjaxAction2("rs/updateRs0601McnfmLst.lims", JSON.stringify(param), 'POST');

		if(saveType > 0) {
			alert(chckLst.length + "건의 승인이 완료되었습니다.");
			//조회
			searchGridRs0601M();
		}
	});
}
</script>
<div id="subWrap">
<div id="rs0601Mdiv">
	<article class="subConStit">
		<h6>배지검증일지결재목록</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0601Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="rs0601Mbtn02" class="tbBtn">승인</button>
		</div>
	</article>
	<form id="rs0601MsearchForm" name="rs0601MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>승인요청일</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="chngDate1" name="chngDate1" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="chngDate2" name="chngDate2" /></div>
				</td>
				<th>LOT번호</th>
				<td>
					<input type="text" id="lotNo" name="lotNo" class="wd100p"></input>
				</td>
				<th>진행상태</th>
				<td>
					<select id="state" name="state" class="wd100p"></select>
				</td>
			</tr>
			<tr>
				<th class="wd10p">배지명</th>
				<td>
					<input type="text" id="mdumNm" name="mdumNm" class="wd100p">
				</td>
				<th class="wd10p">브랜드명</th>
				<td>
					<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd100p">
				</td>
				<th class="wd11p">제조LOT번호</th>
				<td>
					<input type="text" id="makeLotNo" name="makeLotNo" class="wd100p"></input>
				</td>
				<th class="wd10p">기술책임자</th>
				<td>
					<input type="hidden" id="userId" name="userId" value="${session.userId}">
					<select id="skil" name="skil" class="wd100p" disabled="disabled"></select>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_rs0601M" class="mgT5 w100p gridResize"></div>
	</form>
</div>
<div id="popDiv"></div>
</div>