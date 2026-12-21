<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	var useYnLst = [{code:"Y", codeName:"사용"},{code:"N", codeName:"사용안함"}];
	jsonComboForm("rfsdYn", "ALL", null,"om1001Pform", useYnLst);
	jsonComboForm("useYn", "ALL", null,"om1001Pform", useYnLst);

	initGrid("#grid_om1001P", useYnLst);
	initEvent();

	//기본조회
	$('#om1001Pbtn01').click();
});
function validationOne (oldValue, newValue, rowItem) {
	var isValid = true;
	//엔터, 행바꿈, 왼쪽오른쪽 공백 제거
	newValue = newValue.replace(/[\r|\n|\s+|\s+$]/g,"");
	if(newValue.length > 1)
		isValid = false;

	// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
	return {"validate" : isValid, "message"  : "단품구분코드는 한 자리수로 입력해주세요." };
}
function initGrid(gridId, useYnLst) {
	var columnLayout = [{
		dataField : "mtlrClCd",
		headerText : "단품구분코드",
		width : "13%",
		editRenderer : {
			type : "InputEditRenderer",
			// 에디팅 유효성 검사
			validator : function(oldValue, newValue, rowItem) {
				return validationOne(oldValue, newValue, rowItem);
			}
		}
	},{
		dataField : "mtlrClNm",
		headerText : "단품구분코드명",
		style : "tbLft"
	},{
		dataField : "rfsdYn",
		headerText : "표준품사용여부",
		width : "13%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(useYnLst, value)
		},
		editRenderer : ddlLstRenderer(useYnLst)
	},{
		dataField : "useYn",
		headerText : "사용여부",
		width : "13%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(useYnLst, value)
		},
		editRenderer : ddlLstRenderer(useYnLst)
	}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		editable : true,
		showStateColumn : true,
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"조회 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create(gridId, columnLayout, auiGridProps);
	AUIGrid.resize(gridId, $('.popContent').width(), 300);
	// 에디팅 시작 이벤트 바인딩
	AUIGrid.bind(gridId, "cellEditBegin", function(event) {
		if(event.dataField=="mtlrClCd") {
			var rowId = AUIGrid.getProperty(gridId, "rowIdField");
			if(!AUIGrid.isAddedById(gridId, event.item[rowId])) {
				return false;
			}
		}
	});
	AUIGrid.bind(gridId, "cellEditEndBefore", function(event) {
		if(event.dataField=="mtlrClCd") {
			//기존코드와 중복여부 확인
			var gData = AUIGrid.getGridData(gridId);
			var chk = false;
			for(var i in gData) {
				if(event.value == gData[i].mtlrClCd) {
					alert("이미 등록된 구분코드입니다.");
					chk = true;
				}
			}
			if(chk)
				return "";
		}
		return event.value;
	});
	AUIGrid.bind(gridId, "addRowFinish", function(event) {
		auiAddRowHandler(event, gridId, "mtlrClCd");
	});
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
function initEvent() {
	$('#om1001Pbtn01').click(function(){
		fn_search_grid("om/selectOmMtlrClList.lims", "om1001Pform", "#grid_om1001P");
	});
	//행추가
	$('#om1001Pbtn03').click(function(){
		AUIGrid.forceEditingComplete("#grid_om1001P", null);
		var data = {};
		data.mtlrClNm = "";
		data.rfsdYn = "Y";
		data.useYn = "Y";
		AUIGrid.addRow("#grid_om1001P", data, 'last');
	});
	//저장
	$('#om1001Pbtn04').click(function(){
		var gridId = '#grid_om1001P';
		//grid Validation
		var addedRowItems = AUIGrid.getAddedRowItems(gridId);
		var editedRowItems = AUIGrid.getEditedRowItems(gridId);

		if(addedRowItems.length<=0 && editedRowItems.length<=0) {
			alert("수정된 데이터가 없습니다.");
			return;
		}

		var chckCol = ["mtlrClCd","mtlrClNm", "rfsdYn", "useYn"];
		if(gridValidationCheck(gridId, chckCol))
			return;

		var data = {};
		if(addedRowItems.length > 0)
			data.addLst = addedRowItems;
		if(editedRowItems.length > 0)
			data.uptLst = editedRowItems;

		//DB저장
		var saveType = fnAjaxAction2("om/omMtlrClSave.lims",JSON.stringify(data),'POST');
		if(saveType > 0) {
			if(confirm("저장되었습니다. 팝업창을 닫으시겠습니까?"))
				$('#pop03Btn').click();
			else
				$('#om1001Pbtn01').click();
		}
	});
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd800 hei430">
		<article class="subConStit">
		<h6>발주분류 관리</h6>
		<div class="tbBtnBox">
			<button id="om1001Pbtn01" class="tbBtn">조회</button>
			<button id="om1001Pbtn03" class="tbBtn">추가</button>
			<button id="om1001Pbtn04" class="tbBtn">저장</button>
			<input type="reset" id="pop03Btn" value="취소">
		</div>
		</article>
		<form id="om1001Pform">
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th>구분코드명</th>
					<td>
						<input type="text" id="mtlrClNm" name="mtlrClNm" class="wd100p"/>
					</td>
					<th>표준품사용여부</th>
					<td>
						<select id="rfsdYn" name="rfsdYn" class="wd100p"></select>
					</td>
					<th>사용여부</th>
					<td>
						<select id="useYn" name="useYn" class="wd100p"></select>
					</td>
				</tr>
			</table>
		</form>
		<div id="grid_om1001P" class="w100p"></div>
	</div>
</section>