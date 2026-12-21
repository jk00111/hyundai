<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
<!--
.conBox01 {width:100%; height:700px; position:relative;}
.gd_w45p { width:49%; float:left; }
.gd_w45p:last-child { float:right; }
.gd_w45p table { width:100%; }
.w10p { width:10%; float:left; text-align:center; margin-top:140px; }
-->
</style>
<script type="text/javascript">

$(document).ready(function() {
	initGrid01();
	initGrid02();
    btnEvent();
    jsonComboForm("useAt", "ALL", null, "searchForm");
    $('#sm04btnSelect').click();
});

function initGrid01(){
	var useAtList = [{"code":"Y", "codeName":"사용"}	,{"code":"N", "codeName":"사용안함"}	]
	var columnLayout01 = [
		{ dataField : "id", headerText : "id", visible : false},
		{ dataField : "codeName", headerText : "그룹코드명", style : "tbLft"},
		{ dataField : "code", headerText : "그룹코드", width : 140 ,editable : true,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem, dataField) {
					var isValid = false;
					if(oldValue != newValue) {
						// dataField 에서 newValue 값이 유일한 값인지 조사
						var isValid2 = AUIGrid.isUniqueValue("#grid_wrap01", dataField, newValue);
					}
					if(newValue.length < 4 && isValid2 ==true) {
						isValid = true;
					}
					// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
					return { "validate" : isValid, "message"  : "3자리수 이상이거나 코드값이 이미 존재합니다. " };
				}
			}
		},
		{ dataField : "useAt", headerText : "사용여부", width : 140 ,
			labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				var retStr = "";
				for(var i in useAtList) {
					if(useAtList[i]["code"] == value) {
						retStr = useAtList[i]["codeName"];
						break;
					}
				}
				return retStr == "" ? value : retStr;
		},
		editRenderer : {
			type : "DropDownListRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			list : useAtList,
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
		}
	}
	];

    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	selectionMode : "multipleCells",
    	height:gridHeight("grid_wrap01"),
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		rowIdField : "id",
		editable : true

    });

    AUIGrid.bind("#grid_wrap01", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
		var code = saveForm.code.value;

		fn_search_grid_data("sm/selectComCodeDtl.lims", "#grid_wrap02",{code:code});
    });

	AUIGrid.bind("#grid_wrap01", "cellEditBegin", function(event) {

		if(event.dataField == "code") {
			// 추가된 행 아이템인지 조사하여 추가된 행인 경우만 에디팅 진입 허용
			if(AUIGrid.isAddedById("#grid_wrap01", event.item.id)) {
				return true;
			} else {
				return false; // false 반환하면 기본 행위 안함(즉, cellEditBegin 의 기본행위는 에디팅 진입임)
			}
		}
		return true; // 다른 필드들은 편집 허용
	});
}

function initGrid02(){
	var useAtList = [{"code":"Y", "codeName":"사용"}	,{"code":"N", "codeName":"사용안함"}	]
	var columnLayout02 = [
		{ dataField : "codeName", headerText : "코드명", width : 140, style : "tbLft" },
		{ dataField : "preCode", headerText : "그룹코드", width : 140 ,editable : false},
		{ dataField : "code", headerText : "상세코드", width : 140,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem, dataField) {
					var isValid = false;
					if(oldValue != newValue) {
						// dataField 에서 newValue 값이 유일한 값인지 조사
						var isValid2 = AUIGrid.isUniqueValue("#grid_wrap02", dataField, newValue);
					}
					if(newValue.length < 7 && isValid2 ==true) {
						isValid = true;
					}
					// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
					return { "validate" : isValid, "message"  : "6자리수 이상이거나 코드값이 이미 존재합니다. " };
				}
			}},
		{ dataField : "useAt", headerText : "사용여부",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in useAtList) {
				if(useAtList[i]["code"] == value) {
					retStr = useAtList[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
	},
	editRenderer : {
		type : "DropDownListRenderer",
		showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
		list : useAtList,
		keyField : "code", // key 에 해당되는 필드명
		valueField : "codeName" // value 에 해당되는 필드명
	}
		},
		{ dataField : "exCode1", headerText : "여분코드1"},
		{ dataField : "exCode2", headerText : "여분코드2"},
		{ dataField : "comDesc", headerText : "기타"},
		{ dataField : "dispOrder", headerText : "순번"}
	];


    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {

		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap02"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		editable : true

    });

}

function btnEvent(){
    //그룹코드 조회
    $('#sm04btnSelect').click(function() {
    	fn_search_grid("/sm/selectComCode.lims","searchForm", "#grid_wrap01");

    });
    //그룹코드 행추가
    $('#sm04btnCodeAdd').click(function(){
	 AUIGrid.addRow("#grid_wrap01", {"useAt":"Y"}, 'last');

    });

    //상세코드 행추가
    $('#sm04btnCodeDtlAdd').click(function(){
	 AUIGrid.addRow("#grid_wrap02", {"preCode":saveForm.code.value,"useAt":"Y"}, 'last');
    });

	//그룹코드 저장
	$('#sm04btnCodeSave').click(function() {
		if(!confirm("저장하시겠습니까?"))
			return;
		var addList  = AUIGrid.getAddedRowItems("#grid_wrap01");
		var editList = AUIGrid.getEditedRowItems("#grid_wrap01");

		if(addList.length == 0 && editList.length == 0){
			alert('추가되거나 수정된 코드가 없습니다.');
			return;
		}
		var data = {addList:addList, editList:editList};
		var saveType = fnAjaxAction2("sm/comCodeSave.lims", JSON.stringify(data), 'POST');
		if(saveType > 0){
			alert('저장되었습니다.');
		}
	    $('#sm04btnSelect').click();
	    AUIGrid.setGridData("#grid_wrap02",[]);
    });

	//상세코드 저장
	$('#sm04btnCodeDtlSave').click(function() {
		if(!confirm("저장하시겠습니까?"))
			return;
		var addList  = AUIGrid.getAddedRowItems("#grid_wrap02");
		var editList = AUIGrid.getEditedRowItems("#grid_wrap02");

		if(addList.length == 0 && editList.length == 0){
			alert('추가되거나 수정된 코드가 없습니다.');
			return;
		}
		var data = {addList:addList, editList:editList};
		var result = fnAjaxAction2("sm/comCodeDtlSave.lims", JSON.stringify(data), 'POST');
		if(result.message == 'success'){
			alert('저장되었습니다.');
		}
	    $('#sm04btnSelect').click();
	    AUIGrid.setGridData("#grid_wrap02",[]);
    });
}

</script>
<div id="subWrap">
<section class="conBox conBox01">

	<form id="saveForm" onsubmit="return false;">
		<input type="hidden" id="code" name="code">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
	</form>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>그룹 코드</h6>
			<div class="tbBtnBox">
			<button id="sm04btnSelect" class="tbBtn">조회</button>
			<button id="sm04btnCodeAdd" class="tbBtn">추가</button>
			<button id="sm04btnCodeSave" class="tbBtn">저장</button>
			</div>
		</article>
		<form id="searchForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th>그룹코드명</th>
			    <td>
			    <input type="text" id="codeName" name="codeName"/>
			    </td>
			    <th>사용여부</th>
			    <td>
					<select id="useAt" name="useAt"></select>
				</td>
			  	</tr>
			</table>
		</form>
		<div id="grid_wrap01" class="gridResize"></div>
	</div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>상세 코드</h6>
		<div class="tbBtnBox">
			<button id="sm04btnCodeDtlAdd" class="tbBtn">추가</button>
			<button id="sm04btnCodeDtlSave" class="tbBtn">저장</button>
		</div>
		</article>
		<form id="searchForm2" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">

			</table>
		</form>
		<div id="grid_wrap02" class="gridResize"></div>
	</div>
	</section>
</div>