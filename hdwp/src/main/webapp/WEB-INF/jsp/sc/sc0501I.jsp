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
	var data = {"list":[{"preCode":"P05"},{"preCode":"P22"},{"preCode":"P21"},{"preCode":"P20"},{"preCode":"P24"},{"preCode":"P23"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.hdwp", JSON.stringify(data), 'POST');

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', null);
	$("#saveForm").find("#viewRole").val(returnValue.viewRole);

	jsonComboForm("brofcSel", "${sc05VO.brofc}", "NON", "saveForm", returnValue.nbrofcLst); //점

	initGridSc0501IL();
	initGridSc0501IR(codeList);
	initBtnSc0501I();

	if(!fnIsEmpty('${sc05VO.brofc}'))
		$('#saveForm').find('#brofc').val('${sc05VO.brofc}');

	//달력
	fnDatePickerImg("diaryChckDt");
	//점검일자 풀어줌
	if(!fnIsEmpty('${sc05VO.diaryChckDt}'))
		$('#diaryChckDt').datepicker("option", "disabled", true);

	//권한이 10이하인 사람들
	if(!fnIsEmpty(returnValue.viewRole) && parseInt(returnValue.viewRole) < 10)
		$('#saveForm').find('#brofcSel').prop('disabled',false);

	//오른쪽 그리드 조회
	if(!fnIsEmpty($('#atpMsrIdx').val()))
		searchGridSc0501IR("#grid_sc0501IR");

	//왼쪽 그리드 조회
	if(!fnIsEmpty($('#brofc').val()))
		searchGridSc0501IL("#grid_sc0501IL");

	//해당점 change 이벤트
	$('#saveForm').find('#brofcSel').change(function(e) {
		$('#saveForm').find('#brofc').val($('#saveForm').find('#brofcSel option:selected').val());
		searchGridSc0501IL("#grid_sc0501IL");
	});

	//버튼 재사용, 수정
	if(fnIsEmpty($('#atpMsrIdx').val())) {
		$('#sc0501IBtn01').hide();
		$('#sc0501IBtn06').hide();
		//edit
		AUIGrid.setProperty("#grid_sc0501IR", "editable" , true);
	} else {
		var auth = false;
		if('${sc05VO.createId}' == '${session.userId}' || '${session.labSeYn}' == 'Y')
			auth = true;
		//디테일 버전
		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:auth 		//수정버튼 권한
		});
	}
});
function searchGridSc0501IR (grid) {
	fn_search_grid("sc/selectSc0501IDetailList.hdwp", "saveForm", grid);
}
function searchGridSc0501IL (grid) {
	var param = $('#saveForm').serializeFormJSON();
	param.brandNm = $("#searchForm").find("#brandNm").val();
	fn_search_grid_data("sc/selectSc0301IBrandList.hdwp", grid, param);
}
function initGridSc0501IL() {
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
		headerText : "브랜드팀구분",
		width : '30%'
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
		style : "tbLft",
		visible : false
	}];

	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : true,
		showRowNumColumn : false,
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0501IL")-110,
	}
	AUIGrid.create("#grid_sc0501IL", columnLayout, auiGridProps);
}
function initGridSc0501IR (codeList) {
	var mrrqltSeList	= getCodeList(codeList, "P22");
	var kndSeList   	= getCodeList(codeList, "P21");
	var teamSeList   	= getCodeList(codeList, "P20");
	var jdgValList   	= getCodeList(codeList, "P24");
	var mimmValSeList   = getCodeList(codeList, "P23");

	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		editable: false,
		width : "5%",
		visible : false
	},{
		dataField : "atpMsrSeq",
		headerText : "ATP DETAIL SEQ",
		visible : false
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		editable: false,
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		editable: false,
		style : "tbLft",
		visible : false
	},{
		dataField : "jdgSe",
		headerText : "적/부",
		width : 50,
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
		dataField : "resultVal",
		headerText : "결과",
		width : "8%",
		style : "tbRgt",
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
		dataField : "prdNm",
		headerText : "품목명",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "teamSe",
		headerText : "팀분류",
		width : "13%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(teamSeList, value);
		},
		editRenderer : {
			type : "ComboBoxRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			autoCompleteMode : true, // 자동완성 모드 설정
			easyMode : false,
			list : teamSeList, //key-value Object 로 구성된 리스트
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName", // value 에 해당되는 필드명
			descendants : [ "kndSe" ], // 자손 필드들
			descendantDefaultValues : [""] // 변경 시 자손들에게 기본값 지정
		}
	},{
		dataField : "kndSe",
		headerText : "종류",
		width : "13%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(kndSeList, value);
		},
		editRenderer : {
			type : "ComboBoxRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			autoCompleteMode : true, // 자동완성 모드 설정
			easyMode : false,
			list : kndSeList, //key-value Object 로 구성된 리스트
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName", // value 에 해당되는 필드명
			descendants : [ "mrrqltSe" ], // 자손 필드들
			descendantDefaultValues : [""] // 변경 시 자손들에게 기본값 지정
		}
	},{
		dataField : "mrrqltSe",
		headerText : "재질",
		width : "13%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mrrqltSeList, value);
		},
		editRenderer : {
			type : "ComboBoxRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			autoCompleteMode : true, // 자동완성 모드 설정
			easyMode : false,
			listFunction : function(rowIndex, columnIndex, item, dataField) {
				return mrrqltSeList;
			},
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
		}
	},{
		dataField : "specVal",
		headerText : "기준",
		width : "8%",
		style : "tbRgt",
		editRenderer : {
			type : "InputEditRenderer",
			// 에디팅 유효성 검사
			validator : function(oldValue, newValue, rowItem) {
				return validationNum(oldValue, newValue, rowItem);
			}
		}
	},{
		dataField : "mimmValSe",
		headerText : "구분",
		width : 45,
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(mimmValSeList, value);
		},
		editRenderer : ddlLstRenderer(mimmValSeList)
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
		fixedColumnCount : 5,
		height:gridHeight("grid_sc0501IL")-65,
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0501IR", columnLayout, auiGridProps);

	// 에디팅 정상 종료 이벤트 바인딩
	AUIGrid.bind("#grid_sc0501IR", "cellEditEnd", function (event){
		auiCellEditingHandler(event, mrrqltSeList, kndSeList, teamSeList);
	});

	if(fnIsEmpty('${sc05VO.atpMsrIdx}')) {
		//추가, 삭제
		AUIGrid.bind("#grid_sc0501IR", "addRow", auiAddRowHandler);
		AUIGrid.bind("#grid_sc0501IR", "removeRow", auiRemoveRowHandler);
	}
}
function fnComboCopySetting (event, comboList, itm) {
	var boo = false;
	for(var i in comboList){
		if(comboList[i].code == eval("event.item."+itm)) {
			boo = true;
			break;
		}
	}
	if(!boo) {
		switch (itm) {
		case "teamSe":
			event.item.teamSe = "";
			break;
		case "kndSe":
			event.item.kndSe = "";
			break;
		case "mrrqltSe":
			event.item.mrrqltSe = "";
			break;
		}
		AUIGrid.updateRow("#grid_sc0501IR", event.item, event.rowIndex);
	}
}
//에디팅 종료 이벤트
function auiCellEditingHandler(event, mrrqltSeList, kndSeList, teamSeList) {
	if(event.type == "cellEditEnd") {
		//팀분류, 종류, 재질, 기준이 맞춰지면 자동 기준과 구분 값 가져오기
		//alert(event.headerText + ","  +event.columnIndex);
		if(event.dataField == "teamSe" || event.dataField == "kndSe" || event.dataField == "mrrqltSe") {

			switch (event.dataField) {
			case "teamSe":
				fnComboCopySetting(event, teamSeList, "teamSe");
				break;
			case "kndSe":
				fnComboCopySetting(event, kndSeList, "kndSe");
				break;
			case "mrrqltSe":
				fnComboCopySetting(event, mrrqltSeList, "mrrqltSe");
				break;
			}

			if(!fnIsEmpty(event.item.teamSe) && !fnIsEmpty(event.item.kndSe) && !fnIsEmpty(event.item.mrrqltSe)) {
				var specVal = fnAjaxAction("sc/selectSpecVal.hdwp", {teamSe:event.item.teamSe, kndSe:event.item.kndSe, mrrqltSe:event.item.mrrqltSe});
				//기준과 기준구분 셋팅
				event.item.specVal = specVal.specVal;
				event.item.mimmValSe = specVal.mimmValSe;

				AUIGrid.updateRow("#grid_sc0501IR", event.item, event.rowIndex);
			}
		}
		//결과..
		if(fnIsEmpty(event.item.resultVal) || fnIsEmpty(event.item.specVal) || fnIsEmpty(event.item.mimmValSe)) {
			event.item.jdgSe = ""; //판정 없음
		} else {
			if(event.item.mimmValSe == "P23001") {
				//이하
				if(parseFloat(event.item.resultVal) <= parseFloat(event.item.specVal))
					event.item.jdgSe = "P24001"; //적합
				else
					event.item.jdgSe = "P24002"; //부적합
			} else {
				//미만
				if(parseFloat(event.item.resultVal) < parseFloat(event.item.specVal))
					event.item.jdgSe = "P24001"; //적합
				else
					event.item.jdgSe = "P24002"; //부적합
			}

			AUIGrid.updateRow("#grid_sc0501IR", event.item, event.rowIndex);
		}
		//폼목명 작성후 품목명, 브랜드 마스터 CD, 팀분류, 종류, 재질이 동일한 경우 중복처리 → 품목명 empty처리
		if(!fnIsEmpty(event.item.prdNm) && !fnIsEmpty(event.item.teamSe) && !fnIsEmpty(event.item.kndSe) && !fnIsEmpty(event.item.mrrqltSe) && !fnIsEmpty(event.item.brandMstCd)) {
			//오른쪽 데이터 모두 가져오기
			var itemsR = AUIGrid.getGridData("#grid_sc0501IR");
			for(var i in itemsR) {
				if(i == event.rowIndex)
					continue;
				if(event.item.prdNm==itemsR[i].prdNm && itemsR[i].brandMstCd==event.item.brandMstCd && itemsR[i].teamSe==event.item.teamSe && itemsR[i].kndSe==event.item.kndSe && itemsR[i].mrrqltSe==event.item.mrrqltSe) {
					alert("중복된 [" + event.item.prdNm + "]품목이 존재합니다.");
					event.item.prdNm = "";
					AUIGrid.updateRow("#grid_sc0501IR", event.item, event.rowIndex);
					AUIGrid.setSelectionByIndex("#grid_sc0501IR", event.rowIndex, 4);
					break;
				}
			}
		}
	}
}
//행 추가 이벤트 핸들러
function auiAddRowHandler(event) {
	$('#saveForm').find('#brofcSel').attr("disabled", true);
}
//행 삭제 이벤트 핸들러
function auiRemoveRowHandler(event) {
	var itemsR = AUIGrid.getGridData("#grid_sc0501IR");
	if(itemsR.length > 0)
		$('#saveForm').find('#brofcSel').attr("disabled", true);
	else
		$('#saveForm').find('#brofcSel').attr("disabled", false);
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
	return {"validate" : isValid, "message"  : "숫자를 입력하세요." };;
}
//버튼이벤트
function initBtnSc0501I() {
	$('#sc0501IBtn02').click(function(){
		searchGridSc0501IL("#grid_sc0501IL");
	});
	//저장
	$('#sc0501IBtn03').click(function(){
		//master data
		var data = $("#saveForm").serializeFormJSON();

		//DB다녀오기.
		if(fnIsEmpty($('#atpMsrIdx').val())) {
			var sc0501Check = fnAjaxAction("sc/sc0501ICheckSave.hdwp", data);
			if(!sc0501Check){
				alert("같은 일자의 ATP측정이 이미 등록되었습니다.");
				return;
			}
		}
		//validation check
		if(formValidationCheck("saveForm"))
    		return;
		var chckCol = ["prdNm", "teamSe", "kndSe", "mrrqltSe", "specVal", "mimmValSe"];
		if(gridValidationCheck("#grid_sc0501IR", chckCol))
			return;

		var itemsR = AUIGrid.getGridData("#grid_sc0501IR");
		if(itemsR.length > 0) {
			//수정, 삭제, 추가 아이템들 얻기
			var addedRowItems = AUIGrid.getAddedRowItems("#grid_sc0501IR");
			var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0501IR");
			var removedRowItems = AUIGrid.getRemovedItems("#grid_sc0501IR");

			if(addedRowItems.length > 0)
				data.addGridList = addedRowItems;
			if(editedRowItems.length > 0)
				data.updateGridList = editedRowItems;
			if(removedRowItems.length > 0)
				data.delGridList = removedRowItems;
			data.saveType = "CUD";
		} else {
			//key값조차 없으면
			if(fnIsEmpty($('#atpMsrIdx').val())) {
				alert("ATP측정된 데이터가 없습니다. 브랜드를 선택 후 ATP측정을 먼저 해주세요.");
				return;
			}
			data.saveType = "noData";
		}
		data.userId = '${session.userId}';
		if(!confirm("저장하시겠습니까?"))
			return;
		var saveType = fnAjaxAction2("sc/sc0501ISave.hdwp",JSON.stringify(data),'POST');
		if(Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
			//다시 목록으로..
			$('#sc0501IBtn04').click();
		} else if(Math.abs(saveType) == 0) {
			$('#atpMsrIdx').val("");
			alert($('#diaryChckDt').val()+"의 모든 ATP측정이 삭제되었습니다.");
			//다시 목록으로..
			$('#sc0501IBtn04').click();
		}
	});
	//다시 목록으로..
	$('#sc0501IBtn04').click(function(){
		fnViewPage('sc/sc05.hdwp', 'sc0501IDiv', {saveType:"saveSearch"});
	});
	$('#rightSc0501IBtn').click(function(){
		//오른쪽
		moveBtn('right');
	});
	$('#leftc0501IBtn').click(function(){
		//왼쪽
		moveBtn('left');
	});
	//재사용
	$('#sc0501IBtn01').click(function(){
		//오른쪽에 그리드 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0501IR");
		for(var i in itemsR) {
			itemsR[i].resultVal = "";
			itemsR[i].jdgSe = "";
			//itemsR[i].prdNm = "";

			AUIGrid.removeRow("#grid_sc0501IR", i);
			AUIGrid.addRow("#grid_sc0501IR", itemsR[i], i);
		}
		if(!fnIsEmpty($('#atpMsrIdx').val())) {
			//점검일자 풀어줌
			$('#diaryChckDt').datepicker("option", "disabled", false);

			//key값 지우기.. 재사용 할꺼니까..
			$('#atpMsrIdx').val("");
		}
	});
	//복사
 	$('#sc0501IBtn05').click(function(){
		//오른쪽에 체크된 항목들 가져옴
		var itemsR = AUIGrid.getCheckedRowItems("#grid_sc0501IR");
		if(itemsR.length == 0) {
			alert("복사할 브랜드를 체크해 주세요.");
			return;
		}
		var r_data = [];
		var cnt = 0;
		for(var i in itemsR) {
			itemsR[i].item.resultVal = "";
			itemsR[i].item.jdgSe = "";
			itemsR[i].item.prdNm = "";
			r_data[cnt++] = itemsR[i].item;
		}
		AUIGrid.addRow("#grid_sc0501IR", r_data, 'first');
		//체크해제
		AUIGrid.setAllCheckedRows("#grid_sc0501IR", false);
	});
 	//수정버튼 클릭
	$('#sc0501IBtn06').click(function(){
		//grid edit
		AUIGrid.setProperty("#grid_sc0501IR", "editable" , true);
		$('#subWrap').viewMode({
			mode:'edit', 	//edit, view
		});
	});
 	//왼쪽 조회
 	$('#sc0501IBtn07').click(function(){
 		searchGridSc0501IL("#grid_sc0501IL");
 	});
}
function moveBtn (type) {
	var lGrid = "#grid_sc0501IL";
	var rGrid = "#grid_sc0501IR";
	switch (type) {
	case 'right':
		//왼쪽 체크된 리스트들 가져옴
		var checkedItemsL = AUIGrid.getCheckedRowItems(lGrid);
		var r_data = [];
		var cnt = 0;
		if(checkedItemsL.length > 0) {
			var itemsR = AUIGrid.getGridData(rGrid);
			for(var i in checkedItemsL) {
				checkedItemsL[i].item.prdNm = ""; //품목명
				checkedItemsL[i].item.teamSe = ""; //팀분류
				checkedItemsL[i].item.kndSe = "";  //종류
				checkedItemsL[i].item.mrrqltSe = ""; //재질
				checkedItemsL[i].item.specVal = ""; //기준
				checkedItemsL[i].item.mimmValSe = ""; //구분
				r_data[cnt++] = checkedItemsL[i].item;
			}
			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rGrid, r_data, 'last');
		} else
			alert("선택된 브랜드가 없습니다.");
		AUIGrid.setAllCheckedRows(lGrid, false);
		break;
	default:
		// 추가된 행 아이템들(배열)
		//선택된 제품들 가져와서 왼쪽에 붙여넣기
		var checkedItemsR = AUIGrid.getCheckedRowItems(rGrid);
		//오른쪽 그리드에 선택된 제품들 제거
		if(checkedItemsR.length > 0)
			AUIGrid.removeCheckedRows(rGrid);
		else
			alert("선택된 브랜드가 없습니다.");
		break;
	}
}
</script>
<div id="sc0501IDiv">
	<div id="subWrap">
		<article class="subConStit">
		<h6>ATP측정 상세</h6>
		<div class="tbBtnBox">
			<button type="button" id="sc0501IBtn01" class="tbBtn">재사용</button>
			<button type="button" id="sc0501IBtn05" class="tbBtn">복사</button>
		</div>
		</article>
		<form id="saveForm">
			<!-- key -->
			<input type="hidden" id="atpMsrIdx" name="atpMsrIdx" value="${sc05VO.atpMsrIdx}"/>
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
			    	<c:if test="${sc05VO.diaryChckId == null or sc05VO.diaryChckId == ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${session.userId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${session.userNm}" readonly="readonly"/>
			    	</c:if>
			    	<c:if test="${sc05VO.diaryChckId != null and sc05VO.diaryChckId != ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${sc05VO.diaryChckId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${sc05VO.diaryChckNm}" readonly="readonly"/>
			    	</c:if>
			    </td>
			    <th class="ensTh">점검일자</th>
			    <td>
			 	   <div id="dateBox" class="dateBox"><input type="text" id="diaryChckDt" name="diaryChckDt" class="wd120 inputCheck" readonly="readonly" value="${sc05VO.diaryChckDt}" /></div>
			    </td>
			   	</tr>
			</table>
		</form>
		<article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<div id="leftAtp" class="w35p" style="width: 36% !important;">
					<table class="tb02 mgT5 mgB5">
						<tr>
					    <th>브랜드명</th>
					    <td>
					    <input type="text" id="brandNm" name="brandNm" class="wd60p"/>
					    <button type="button" id="sc0501IBtn07" class="tbBtn">찾기</button>
						</td>
					  	</tr>
					</table>
					<div id="grid_sc0501IL" class="w100p gridResize"></div>
				</div>
			</form>

			<div class="w5p" style="width: 6% !important; text-align:center; position:relative; margin-top:200px;">
				<div id="tbBtnBox">
					<div>
						<button id="rightSc0501IBtn" class="raBtn raBtn10">></button>
					</div>
					<br>
					<div>
						<button id="leftc0501IBtn" class="raBtn raBtn10" title="삭제"><</button>
					</div>
				</div>
			</div>

			<div class="w55p" style="width: 58% !important; float:right;">
				<div id="grid_sc0501IR" class="mgT5 w100p gridResize"></div>

				<article class="subConStit">
					<div class="tbBtnBox mgT10">
						<button type="button" id="sc0501IBtn06" class="tbBtn">수정</button>
						<button type="button" id="sc0501IBtn03" class="tbBtn">저장</button>
						<button type="button" id="sc0501IBtn04" class="tbBtn">목록</button>
					</div>
				</article>
			</div>
		</article>
	</div>
</div>