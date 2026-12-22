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
$(function () {
	initGridSc0301IL();
	initGridSc0301IR();
	initBtnSc0301I();

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', null);
	$("#saveForm").find("#viewRole").val(returnValue.viewRole);

	//해당점 콤보 셋팅
	jsonComboForm("brofcSel", "${sc03VO.brofc}", "NON", "saveForm", returnValue.nbrofcLst); //점

	if(!fnIsEmpty('${sc03VO.brofc}'))
		$('#saveForm').find('#brofc').val('${sc03VO.brofc}');

	fnDatePickerImg("diaryChckDt");

	//달력
	if(!fnIsEmpty('${sc03VO.diaryChckDt}'))
		$('#diaryChckDt').datepicker("option", "disabled", true);
	//권한이 10이하인 사람들
	if(!fnIsEmpty(returnValue.viewRole) && parseInt(returnValue.viewRole) < 10) {
		//alert(99);
		$('#saveForm').find('#brofcSel').prop('disabled',false);
	}

	//오른쪽 그리드 조회
	if(!fnIsEmpty($('#acitMsrIdx').val()))
		searchGridSc0301IR("#grid_sc0301IR");

	//왼쪽 그리드 조회
	if(!fnIsEmpty($('#brofc').val()))
		searchGridSc0301IL("#grid_sc0301IL");

	//해당점 change 이벤트
	$('#saveForm').find('#brofcSel').change(function(e) {
		$('#saveForm').find('#brofc').val($('#saveForm').find('#brofcSel option:selected').val());
		searchGridSc0301IL("#grid_sc0301IL");
	});

	//버튼 재사용, 수정
	if(fnIsEmpty('${sc03VO.acitMsrIdx}')) {
		$('#sc0301IBtn01').hide();
		$('#sc0301IBtn05').hide();
		//edit
		AUIGrid.setProperty("#grid_sc0301IR", "editable" , true);
	} else {
		var auth = false;
		if('${sc03VO.createId}' == '${session.userId}' || '${session.labSeYn}' == 'Y')
			auth = true;
		//디테일 버전
		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:auth 		//수정버튼 권한
		});
	}
});
function searchGridSc0301IR (grid) {
	fn_search_grid("sc/selectSc0301IDetailList.hdwp", "saveForm", grid);
}
function searchGridSc0301IL (grid) {
	var param = $('#saveForm').serializeFormJSON();
	param.brandNm = $("#searchForm").find("#brandNm").val();
	fn_search_grid_data("sc/selectSc0301IBrandList.hdwp", grid, param);

	settingLeftGrid(grid);
}
//왼쪽에 중복데이터 제외한 데이터 셋팅
function settingLeftGrid (grid) {
	//오른쪽에 list 가져오기
	var itemsR = AUIGrid.getGridData("#grid_sc0301IR");
	//왼쪽 list가져오기
	var itemsL = AUIGrid.getGridData(grid);
	AUIGrid.setGridData("#grid_sc0301IL", uniqueAdd(itemsL, itemsR, "brandMstCd"));
}
function initGridSc0301IL() {
	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		visible : false
	},{
		dataField : "brandTeamSe",
		headerText : "브랜드팀구분코드",
		visible : false
	},{
		dataField : "brandTeamNm",
		headerText : "구분",
		width : "30%"
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "40%",
		style : "tbLft",
		visible : false
	}];

	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : true,
		showRowNumColumn : false,
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0301IL")-110,
	}
	AUIGrid.create("#grid_sc0301IL", columnLayout, auiGridProps);
}
function initGridSc0301IR () {
	var jdgValList =  fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P24"});
	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		editable: false,
		width : "5%",
		visible : false
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		editable: false,
		width : "25%",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		editable: false,
		width : "25%",
		style : "tbLft",
		visible : false
	},{
		dataField : "jdgSe",
		headerText : "적/부",
		width : "10%",
		editable: false,
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(jdgValList, value);
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(value == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "specVal",
		headerText : "기준",
		width : "15%",
		editRenderer : {
			type : "InputEditRenderer",
			// 에디팅 유효성 검사
			validator : function(oldValue, newValue, rowItem) {
				return validationNum(oldValue, newValue, rowItem);
			}
		}
	},{
		dataField : "resultVal",
		headerText : "산가결과",
		width : "15%",
		editRenderer : {
			type : "InputEditRenderer",
			// 에디팅 유효성 검사
			validator : function(oldValue, newValue, rowItem) {
				return validationNum(oldValue, newValue, rowItem);
			}
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(item.jdgSe == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "chtm",
		headerText : "교체시기",
		width : "15%",
		editRenderer : {
			type : "InputEditRenderer",
			// 에디팅 유효성 검사
			validator : function(oldValue, newValue, rowItem) {
				return validationNum(oldValue, newValue, rowItem);
			}
		}
	},{
		dataField : "acitDesc",
		headerText : "비고",
		style : "tbLft"
	}];

	var auiGridProps = {
			selectionMode : "multipleCells",
			enableSorting : true,
			showRowNumColumn : true,
			rowNumHeaderText:"번호",
			showRowCheckColumn : true,
			showStateColumn : true,
			softRemoveRowMode : false,
			noDataMessage:"표시할 내용이 없습니다.",
			fixedColumnCount : 3,
			height:gridHeight("grid_sc0301IL")-65,
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0301IR", columnLayout, auiGridProps);

	// 에디팅 정상 종료 이벤트 바인딩
	AUIGrid.bind("#grid_sc0301IR", "cellEditEnd", auiCellEditingHandler);

	if(fnIsEmpty('${sc03VO.acitMsrIdx}') && '${session.labSeYn}' == 'Y') {
		//추가, 삭제
		AUIGrid.bind("#grid_sc0301IR", "addRow", auiAddRowHandler);
		AUIGrid.bind("#grid_sc0301IR", "removeRow", auiRemoveRowHandler);
	}
}
//행 추가 이벤트 핸들러
function auiAddRowHandler(event) {
	$('#saveForm').find('#brofcSel').prop("disabled", true);
}
// 행 삭제 이벤트 핸들러
function auiRemoveRowHandler(event) {
	var itemsR = AUIGrid.getGridData("#grid_sc0301IR");
	if(itemsR.length > 0)
		$('#saveForm').find('#brofcSel').prop("disabled", true);
	else
		$('#saveForm').find('#brofcSel').prop("disabled", false);
}
function validationNum(oldValue, newValue, rowItem) {
	var isValid = false;
	//엔터, 행바꿈, 왼쪽오른쪽 공백 제거
	newValue = newValue.replace(/[\r|\n|\s+|\s+$]/g,"");
	var result_matcher = /^\d+(?:[.]\d+)?$/;
	if(result_matcher.test(newValue)) {
		isValid = true;
	}
	// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
	return {"validate" : isValid, "message"  : "숫자를 입력하세요." };
}
function auiCellEditingHandler(event) {
	if(event.type == "cellEditEnd") {
		if(fnIsEmpty(event.item.resultVal) || fnIsEmpty(event.item.specVal)) {
			event.item.jdgSe = ""; //판정 없음
		} else {
			if(parseFloat(event.item.resultVal) <= parseFloat(event.item.specVal))
				event.item.jdgSe = "P24001"; //적합
			else
				event.item.jdgSe = "P24002"; //부적합
			AUIGrid.updateRow("#grid_sc0301IR", event.item, event.rowIndex);
		}
	}
}
function initBtnSc0301I() {
	$('#sc0301IBtn02').click(function(){
		searchGridSc0301IL("#grid_sc0301IL");
	});
	$('#sc0301IBtn03').click(function(){
		//master data
		var data = $("#saveForm").serializeFormJSON();
		//DB다녀오기 - 중복된 데이터가 있는지 확인.
		if(fnIsEmpty('${sc03VO.acitMsrIdx}')) {
			var sc0301Check = fnAjaxAction("sc/sc0301ICheckSave.hdwp", data);
			if(!sc0301Check){
				alert("같은 일자의 산가측정이 이미 등록되었습니다.");
				return;
			}
		}
		//validation check
		if(formValidationCheck("saveForm"))
    		return;
		var chckCol = ["brandMstCd", "specVal", "resultVal"];
		if(gridValidationCheck("#grid_sc0301IR", chckCol))
			return;

		//오른쪽 선택 품목 전체 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0301IR");
		if(itemsR.length > 0) {
			//수정, 삭제, 추가 아이템들 얻기
			var addedRowItems = AUIGrid.getAddedRowItems("#grid_sc0301IR");
			var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0301IR");
			var removedRowItems = AUIGrid.getRemovedItems("#grid_sc0301IR");

			if(addedRowItems.length > 0)
				data.addGridList = addedRowItems;
			if(editedRowItems.length > 0)
				data.updateGridList = editedRowItems;
			if(removedRowItems.length > 0)
				data.delGridList = removedRowItems;
			data.saveType = "CUD";
		} else {
			//key값조차 없으면
			if(fnIsEmpty($('#acitMsrIdx').val())) {
				alert("산가측정된 데이터가 없습니다. 브랜드를 선택 후 산가측정을 먼저 해주세요.");
				return;
			}
			data.saveType = "noData";
		}
		data.userId = '${session.userId}';
		if(!confirm("저장하시겠습니까?"))
			return;
		var saveType = fnAjaxAction2("sc/sc0301ISave.hdwp",JSON.stringify(data),'POST');
		if(Math.abs(saveType) > 0) {
   			alert('저장이 완료되었습니다.');
   			//다시 목록으로..
			$('#sc0301IBtn04').click();
		} else if(Math.abs(saveType) == 0) {
			$('#acitMsrIdx').val("");
			alert($('#diaryChckDt').val()+"의 모든 산가측정이 삭제되었습니다.");
			//다시 목록으로..
			$('#sc0301IBtn04').click();
		}
	});
	$('#rightSc0301IBtn').click(function(){
		//오른쪽
		moveBtn('right');
	});
	$('#leftc0301IBtn').click(function(){
		//왼쪽
		moveBtn('left');
	});
	//다시 목록으로..
	$('#sc0301IBtn04').click(function(){
		fnViewPage('sc/sc03.hdwp', 'sc0301IDiv', {saveType:"saveSearch"});
	});
	//재사용
	$('#sc0301IBtn01').click(function(){
		//오른쪽에 그리드 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0301IR");
		for(var i in itemsR) {
			itemsR[i].resultVal = "";
			itemsR[i].jdgSe = "";
			itemsR[i].chtm = "";
			itemsR[i].acitDesc = "";

			AUIGrid.removeRow("#grid_sc0301IR", i);
			AUIGrid.addRow("#grid_sc0301IR", itemsR[i], i);
		}
		if(!fnIsEmpty($('#acitMsrIdx').val())) {
			//점검일자 풀어줌
			$('#diaryChckDt').datepicker("option", "disabled", false);
			//key값 지우기.. 재사용 할꺼니까..
			$('#acitMsrIdx').val("");
		}
	});
	//수정버튼 클릭
	$('#sc0301IBtn05').click(function(){
		//edit
		AUIGrid.setProperty("#grid_sc0301IR", "editable" , true);
		$('#subWrap').viewMode({
			mode:'edit', 	//edit, view
		});
	});
	$('#sc0301IBtn06').click(function(){
		searchGridSc0301IL("#grid_sc0301IL");
	});
}
function moveBtn (type) {
	var lGrid = "#grid_sc0301IL";
	var rGrid = "#grid_sc0301IR";
	switch (type) {
	case 'right':
		//왼쪽 체크된 리스트들 가져옴
		var checkedItemsL = AUIGrid.getCheckedRowItems(lGrid);
		var r_data = [];
		var cnt = 0;
		if(checkedItemsL.length > 0) {
			var itemsR = AUIGrid.getGridData(rGrid);

			for(var i in checkedItemsL) {
				checkedItemsL[i].item.specVal = '2.5';
				r_data[cnt++] = checkedItemsL[i].item;
			}

			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rGrid, uniqueAdd(r_data, itemsR, "brandMstCd"), 'last');
			cnt = checkedItemsL.length - r_data.length;
			if(cnt > 0)
				alert("이미 등록된 품목은 자동 제외됩니다. 중복 [" + cnt + "]건");
		} else
			alert("선택된 브랜드가 없습니다.");
		AUIGrid.removeCheckedRows(lGrid);
		break;
	default:
		// 추가된 행 아이템들(배열)
		//선택된 제품들 가져와서 왼쪽에 붙여넣기
		var checkedItemsR = AUIGrid.getCheckedRowItems(rGrid);
		if(checkedItemsR.length > 0) {
			var r_data = [];
			var cnt = 0;

			for(var i in checkedItemsR)
				r_data[cnt++] = checkedItemsR[i].item;

			var itemsL = AUIGrid.getGridData(lGrid);
			AUIGrid.addRow(lGrid, uniqueAdd(r_data, itemsL, "brandMstCd"), 'last');
			//오른쪽 그리드에 선택된 제품들 제거
			AUIGrid.removeCheckedRows(rGrid);
		} else
			alert("선택된 브랜드가 없습니다.");
		break;
	}
}
</script>
<div id="sc0301IDiv">
	<div id="subWrap">
		<article class="subConStit">
		<h6>산가측정 상세</h6>
		<div class="tbBtnBox">
			<button type="button" id="sc0301IBtn01" class="tbBtn">재사용</button>
		</div>
		</article>
		<form id="saveForm">
			<!-- key -->
			<input type="hidden" id="acitMsrIdx" name="acitMsrIdx" value="${sc03VO.acitMsrIdx}"/>
			<!-- 권한 정보 -->
			<input type="hidden" id="viewRole" name="viewRole"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="ensTh">해당점</th>
			    <td>
			    	<select name="brofcSel" id="brofcSel" class="wd140 anAble" disabled="disabled"></select>
			    	<input type="hidden" name="brofc" id="brofc" class="inputCheck"/>
			    </td>
			    <th class="ensTh">점검자</th>
			    <td>
			    	<c:if test="${sc03VO.diaryChckId == null or sc03VO.diaryChckId == ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${session.userId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${session.userNm}" readonly="readonly"/>
			    	</c:if>
			    	<c:if test="${sc03VO.diaryChckId != null and sc03VO.diaryChckId != ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${sc03VO.diaryChckId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${sc03VO.diaryChckNm}" readonly="readonly"/>
			    	</c:if>
			    </td>
			    <th class="ensTh">점검일자</th>
			    <td>
			 	   <div class="dateBox"><input type="text" id="diaryChckDt" name="diaryChckDt" class="wd120 inputCheck" readonly="readonly" value="${sc03VO.diaryChckDt}" /></div>
			    </td>
			   	</tr>
			</table>
		</form>

		<form id="searchForm" name="searchForm" onsubmit="return false;">
			<div id="leftAcit" class="w35p" style="width: 36% !important;">
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th>브랜드명</th>
				    <td>
				    <input type="text" id="brandNm" name="brandNm" class="wd60p"/>
				    <button type="button" id="sc0301IBtn06" class="tbBtn">찾기</button>
					</td>
				  	</tr>
				</table>
				<div id="grid_sc0301IL" class="w100p gridResize"></div>
			</div>
		</form>

		<div class="w5p" style="width: 6% !important; text-align:center; position:relative; margin-top:200px;">
			<div id="tbBtnBox">
				<div>
					<button id="rightSc0301IBtn" class="raBtn raBtn10">></button>
				</div>
				<br>
				<div>
					<button id="leftc0301IBtn" class="raBtn raBtn10" title="삭제"><</button>
				</div>
			</div>
		</div>

		<div class="w55p" style="width: 58% !important; float:right;">
			<div id="grid_sc0301IR" class="mgT5 w100p gridResize"></div>
			<article class="subConStit">
				<div class="tbBtnBox mgT10">
					<button type="button" id="sc0301IBtn05" class="tbBtn">수정</button>
					<button type="button" id="sc0301IBtn03" class="tbBtn">저장</button>
					<button type="button" id="sc0301IBtn04" class="tbBtn">목록</button>
				</div>
			</article>
		</div>

	</div>
</div>

