<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	initGrid();
    btnEvent();

    searchGrid("#grid_wrap");

});

// 그리드 초기세팅
function initGrid(){
	var gridId = "#grid_wrap";

	var regEngNum = /^[A-Za-z0-9+]*$/;

	var col = [
			    { dataField : "rowId", headerText : "rowId", visible : false },
				{ dataField : "korNm", headerText : "유형명", style : "tbLft"},
				{ dataField : "prdlstCd", headerText : "유형코드", width : 120,
				  editRenderer : {
						type : "InputEditRenderer",

						// ID는 고유값만 가능하도록 에디팅 유효성 검사
						validator : function(oldValue, newValue, rowItem, dataField) {
							if(oldValue != newValue) {
								// dataField 에서 newValue 값이 유일한 값인지 조사
								var isValid = AUIGrid.isUniqueValue(gridId, dataField, newValue);
								var message = newValue + " 값은 고유값이 아닙니다.(이미 존재함) 다른 값을 입력해 주십시오.";
								if(isValid){
									isValid = regEngNum.test(newValue);
									if(!isValid){
										message = "숫자 또는 영문만 입력하실 수 있습니다.";
									} else {
										isValid = newValue.length==10?true:false;
										message = "10자리로 입력해주세요.";
									}
								}

								// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
								return { "validate" : isValid, "message"  :  message};
							}
						}
					}
				},
	            { dataField : "hrnkPrdlstCd", headerText : "상위유형코드", width : 120, editable : false},
	           	{ dataField : "useYn", headerText : "사용여부", width : 70, renderer : checkBoxEditRenderer}
	          ];

	 // 실제로 #grid_wrap 에 그리드 생성
    AUIGrid.create(gridId, col, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		rowIdField : "rowId",
		displayTreeOpen : false,
		treeColumnIndex : 1,
		flat2tree : true, // 일반 데이터를 트리로 표현할지 여부(treeIdField, treeIdRefField 설정 필수)
		treeIdField : "prdlstCd",// 트리의 고유 필드명
		softRemoveRowMode : false,
		treeIdRefField : "hrnkPrdlstCd",// 계층 구조에서 내 부모 행의 treeIdField 참고 필드명
		editable : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_wrap")
    });

 	// 에디팅 시작 이벤트 바인딩
	AUIGrid.bind(gridId, "cellEditBegin", function(event) {

		if(event.dataField == "prdlstCd") {
			// 추가된 행 아이템인지 조사하여 추가된 행인 경우만 에디팅 진입 허용
			if(AUIGrid.isAddedById(gridId, event.item.rowId)) {
				return true;
			} else {
				return false; // false 반환하면 기본 행위 안함(즉, cellEditBegin 의 기본행위는 에디팅 진입임)
			}
		}
		return true; // 다른 필드들은 편집 허용
	});

}

//동급 레벨로 트리 그리드 행 추가
function addNewTreeRow(gridId) {
	var selectedItems = AUIGrid.getSelectedItems(gridId);

	if(selectedItems.length <= 0){
		alert('자사유형을 선택하세요.');
		return;
	}

	var selItem = selectedItems[0].item;

	var rowIdField = AUIGrid.getProperty(gridId, "rowIdField");
	var rowIdValue = selItem[rowIdField];

	// 선택 행의 동급 레벨로 추가하기 위해 선택행의 부모 가져오기
	var parentItem = AUIGrid.getParentItemByRowId(gridId, selItem.rowId);
	var parentRowId;
	var hrnkPrdlstCd;

	if(parentItem) {
		parentRowId  = parentItem.rowId;
		hrnkPrdlstCd = parentItem.prdlstCd;
	} else {
		parentRowId = null; // parentRowId 를 null 로 하면 최상위 행이 생깁니다.
		hrnkPrdlstCd = null;
	}

	var newItem = {hrnkPrdlstCd:hrnkPrdlstCd, useYn:'Y'};

	// parameter
	// item : 삽입하고자 하는 아이템 Object 또는 배열(배열인 경우 다수가 삽입됨)
	// rowId : 삽입되는 행의 부모 rowId 값 (null 인 경우 root 에 해당됨)
	// rowPos : first : 상단, last : 하단, selectionUp : 선택된 곳 위, selectionDown : 선택된 곳 아래
	AUIGrid.addTreeRow(gridId, newItem, parentRowId, 'last');

}

// 선택한 행의 자식으로 추가
function addTreeRow(gridId) {
	var selectedItems = AUIGrid.getSelectedItems(gridId);
	if(selectedItems.length <= 0){
		alert('자사유형을 선택하세요.');
		return;
	}

	var selItem = selectedItems[0].item;
	var parentRowId = selItem.rowId; //현재 선택한 행의 rowId를 부모RowId로 지정

	var isAdded = AUIGrid.isAddedById(gridId, selItem.rowId ); // 추가된 행인지 여부 검사.
	//alert(isAdded);
	if(fnIsEmpty(selItem.prdlstCd) || isAdded){
		alert('저장되지 않은 추가된 유형으로 추가할 수 없습니다.');
		return;
	}

	var newItem = {hrnkPrdlstCd:selItem.prdlstCd, useYn:'Y'};

	// parameter
	// item : 삽입하고자 하는 아이템 Object 또는 배열(배열인 경우 다수가 삽입됨)
	// rowId : 삽입되는 행의 부모 rowId 값
	// rowPos : first : 상단, last : 하단, selectionUp : 선택된 곳 위, selectionDown : 선택된 곳 아래
	AUIGrid.addTreeRow(gridId, newItem, parentRowId, 'last');

}

function btnEvent(){

	var gridId = "#grid_wrap";

    //신규
    $('#sl01Btn01').click(function() {
    	addNewTreeRow(gridId);
    });

    //추가
    $('#sl01Btn02').click(function() {
    	addTreeRow(gridId);
    });

    //저장
    $('#sl01Btn03').click(function() {
    	var chckCol = ["prdlstCd", "korNm"];
		if(gridValidationCheck(gridId, chckCol))
			return;

		var addList  = AUIGrid.getAddedRowItems(gridId);
		var editList = AUIGrid.getEditedRowItems(gridId);

		if(addList.length == 0 && editList.length == 0){
			alert('추가되거나 수정된 자사유형이 없습니다.');
			return;
		}

		var data = {
				addList:addList ,
				editList:editList
		};
		var result = fnAjaxAction2("sl/savePrdlst.lims", JSON.stringify(data), 'POST');
		if(result.message == 'success'){
			AUIGrid.resetUpdatedItems(gridId, "all");
			alert('저장되었습니다.');
		}

    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid_data("sl/selectListKdPrdlstCl.lims", grid, null);
};

</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>자사유형 조회</h6>
		<div class="tbBtnBox">
			<button id="sl01Btn01" class="tbBtn">신규</button>
			<button id="sl01Btn02" class="tbBtn">추가</button>
			<button id="sl01Btn03" class="tbBtn">저장</button>
		</div>
	</article>

	<div id="grid_wrap" class="gridResize w100p"></div>


</div>
