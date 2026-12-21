/**
 * grid를 조회한다.
 * */
function fn_search_grid(url, form, grid, obj){
	// ajax 요청 전 그리드에 로더 표시
	var str = $('#' + form).serializeFormJSON();
	$.ajax({
		url : url,
		dataType : 'json',
		type : 'POST',
		async : true,
		data : str,
		beforeSend:function(){
			$(obj).prop('disabled',true);
			AUIGrid.showAjaxLoader(grid); // 로더 시작
		},
		success : function(data) {
			fnSessionCheck(data);
			// 그리드 데이터
	      	var gridData = data;
	      	// 그리드에 데이터 세팅
	    	AUIGrid.setGridData(grid, gridData);
		},
		complete:function(){
			$(obj).prop('disabled',false);
			AUIGrid.removeAjaxLoader(grid); // 로더 끝
		},
		onError : function(status, e) {
            alert("데이터 요청에 실패하였습니다.\r status : " + status);
 		}
	});
}
/**
 * grid를 조회한다.
 * */
function fn_search_grid_data(url, grid, data){
	//alert(JSON.stringify(data));
	$.ajax({
		url : url,
		dataType : 'json',
		type : 'POST',
		async : true,
		data : JSON.stringify(data),
		contentType : "application/json; charset=UTF-8",
		beforeSend:function(){
			AUIGrid.showAjaxLoader(grid); // 로더 시작
		},
		success : function(data) {
			fnSessionCheck(data);
			//alert(JSON.stringify(data));
	      	// 그리드 데이터
	      	var gridData = data;
		    // 그리드에 데이터 세팅
	    	AUIGrid.setGridData(grid, gridData);
		},
		complete:function(){
			AUIGrid.removeAjaxLoader(grid); // 로더 끝
		},
		onError : function(status, e) {
            alert("데이터 요청에 실패하였습니다.\r status : " + status);
 		}
	});
}
/**
 * grid를 조회한다.
 * */
function fn_search_grid_add(url, grid, data){
	var gridData = "";
	$.ajax({
		url : url,
		dataType : 'json',
		type : 'POST',
		async : false,
		data : JSON.stringify(data),
		contentType : "application/json; charset=UTF-8",
		beforeSend:function(){
			AUIGrid.showAjaxLoader(grid); // 로더 시작
		},
		success : function(data) {
			fnSessionCheck(data);
	      	// 그리드 데이터
	      	gridData = data;
		},
		complete:function(){
			AUIGrid.removeAjaxLoader(grid); // 로더 끝
		},
		onError : function(status, e) {
            alert("데이터 요청에 실패하였습니다.\r status : " + status);
 		}
	});
	return gridData;
}
/**
 * grid column combo label
 */
function gridComboLabel(keyValueList, value){
	var retStr = "";
	for(var i=0,len=keyValueList.length; i<len; i++) {
		if(keyValueList[i]["code"] == value) {
			retStr = keyValueList[i]["codeName"];
			break;
		}
	}
	return retStr;
}
/**
 * grid를 조회한다.
 * */
function fn_add_list(url, data){
	var gridData = "";
	$.ajax({
		url : url,
		dataType : 'json',
		type : 'POST',
		async : true,
		data : JSON.stringify(data),
		contentType : "application/json; charset=UTF-8",
		beforeSend:function(){
			AUIGrid.showAjaxLoader(grid); // 로더 시작
		},
		success : function(data) {
			// 그리드 데이터
	      	gridData = data;
		},
		complete:function(){
			AUIGrid.removeAjaxLoader(grid); // 로더 끝
		},
		onError : function(status, e) {
            alert("데이터 요청에 실패하였습니다.\r status : " + status);
 		}
	});
	return gridData;
}

/**
 * grid에서 수정된 row를 반환한다.
 * 추가, 수정, 삭제 로우
 * grid : dom Id
 */
function getGridEditRow(grid){
	// 추가된 행 아이템들(배열)
	var addedRowItems = AUIGrid.getAddedRowItems(grid);
	// 수정된 행 아이템들(배열)
	var editedRowItems = AUIGrid.getEditedRowItems(grid);
	// 삭제된 행 아이템들(배열)
	var removeRowItems = AUIGrid.getRemovedItems("#grid_wrap03");
	var data = new Object();
	data.list = addedRowItems.concat(editedRowItems);
	data.delList = removeRowItems;
	return  data;
}


/**
 * array Object에 gridArray를 추가한다.
 * */
function arrayObjPush(array, gridArray){
	if(gridArray.length > 0){
		//alert('gridArray.length :'+gridArray.length);
		for(i in gridArray){
			//alert('i : '+i+'  '+JSON.stringify(gridArray[i]));
			if(typeof(gridArray[i].item) == undefined || gridArray[i].item == null){
				//alert(1+' : '+JSON.stringify(gridArray[i]));
				array.push(gridArray[i]);
			}else{
				//alert(2);
				array.push(gridArray[i].item);
			}
		}
	}
	return array;
}

function gridHeight(grid){
	var height = null;

	if($('#'+grid).next().length == 0){ //해당 그리드가 마지막일때
		var preHeight = 0;
		$('#'+grid).prevAll().each(function(){
			preHeight = preHeight + $(this).height();
		});
		height = $(".subRightCon").height() - preHeight - 70;
	}else{ // 다음 요소가 있을때
		height = 300;
	}

	return height;
}

/**
 * selectionMode : "multipleRows",// 선택모드 인 경우에만 해당
 * */
function getSelectedItem(selectedItems){
	if(selectedItems.length <= 0){
		 alert('선택한 행이 없습니다.')
		 return null;
	 }

	 if(selectedItems.length > 1){
		 alert('한 건만 선택하세요.')
		 return null;
	 }
	 return selectedItems[0].item;
}

/**
 * grid 벨리데이션 체크 ex) gridValidationCheck("gridId", chckCol[]);
 * chckCol[] : check할 컬럼 dataField Array
 *
 * @param formName
 *            form 객체명
 * @return bool
 */
function gridValidationCheck(gridId, chckCol) {
	var rowCount = AUIGrid.getRowCount(gridId);
	var rowIdField = AUIGrid.getProperty(gridId, "rowIdField");
	for(var i=0; i<rowCount; i++) {
		//추가 또는 수정이 아닐 경우는 제외
		//if(!(AUIGrid.isAddedById(gridId, items[i][rowIdField]) || AUIGrid.isEditedById(gridId, items[i][rowIdField])))
		//	continue;
		for(var j in chckCol) {
			AUIGrid.setSelectionByIndex(gridId, i, AUIGrid.getColumnIndexByDataField(gridId, chckCol[j]));
			var selItem = AUIGrid.getSelectedItems(gridId);
			if(fnIsEmpty(selItem[0].item[chckCol[j]])) {
				alert("[" + selItem[0].headerText  + "]이(가) 입력되지 않았습니다.");
				AUIGrid.openInputer(gridId);
				return true;
			}
		}
	}
	return false;
}

//그리드의 수정,추가,삭제 상태값 반환
function getItemState(grid, curItem) {

	var rowIdField = AUIGrid.getProperty(grid, "rowIdField");
	var rowIdValue = curItem[rowIdField];

	// 추가된 행인지 여부 검사.
	var isAdded = AUIGrid.isAddedById(grid, rowIdValue );
	if(isAdded) return "Added";

	// 수정된 행인지 여부 검사
	var isEdited = AUIGrid.isEditedById(grid, rowIdValue );
	if(isEdited) return "Edited";

	// 삭제된 행인지 여부 검사
	var isRemoved = AUIGrid.isRemovedById(grid, rowIdValue );
	if(isRemoved) return "Removed";

	return "Normal";
}

//그리드 목록의 수정,추가 행 반환
function getAddEditItemList(grid) {
	var griedList =  [];
	griedList = griedList.concat(AUIGrid.getEditedRowItems(grid), AUIGrid.getAddedRowItems(grid));
	return griedList;
}

//숫자와 소수점만 입력가능한 에디터 랜더러
var demicalRenderer = {
		type : "InputEditRenderer",
		validator : function(oldValue, newValue, rowItem, dataField) {
			var isValid = false;
			var matcher = /^\d*[0-9](\.\d*[0-9])?$/; // 정규식

			if(matcher.test(newValue) || fnIsEmpty(newValue)) {
				isValid = true;
			}
			// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
			return { "validate" : isValid, "message"  : "숫자만 입력가능합니다.소숫점" };
		}
}

//숫자만 입력가능
var numberRenderer = {
		type : "InputEditRenderer",
		onlyNumeric : true,
}

var dateRegx = /[0-9]{4}-(0[1-9]|1[012])-(0[1-9]|1[0-9]|2[0-9]|3[01])/; //YYY-MM-dd
//달력 랜더러
var calendarRenderer = {
	   	type : "CalendarRenderer",
		defaultFormat : "yyyy-mm-dd",
		showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 출력 여부
		onlyCalendar : false, // 사용자 입력 불가, 즉 달력으로만 날짜입력 (기본값 : true)
		showExtraDays : true, // 지난 달, 다음 달 여분의 날짜(days) 출력
		showUncheckDateBtn : true, //달력 출력 시 날짜 선택 해제 버턴을 하단에 출력 할지 여부를 나타냅니다.
		uncheckDateValue : "",
		validator : function(oldValue, newValue, item, dataField, fromClipboard) { // 에디팅 유효성 검사
			// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
			var chk = false;
			if(fnIsEmpty($.trim(newValue)))
				chk = true;
			else
				chk = dateRegx.test(newValue);
			return { "validate" : chk, "message"  : "2016-02-01 형식으로 입력해주세요." };
		}
}

//달력 플레이스 홀더 역활
var calendarPlaceholder = function(  rowIndex, columnIndex, value, headerText, item ) {
		return (fnIsEmpty(value))?'YYYY-MM-DD':value;
	}

//체크박스 랜더러
var checkBoxEditRenderer = {
		type : "CheckBoxEditRenderer",
		editable : true, // 체크박스 편집 활성화 여부(기본값 : false)
		checkValue : "Y", // true, false 인 경우가 기본
		unCheckValue : "N"
}

//아이콘팝업 랜더러
var searchIconRenderer = function(clickFunc){
	return {
		type : "IconRenderer",
			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
			iconHeight : 16,
			iconPosition : "aisle",
			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
				"default" : iconSearch // default
			},
			onclick :clickFunc
	}
};

//드로그앤드랍 랜더러
var ddlLstRenderer = function(list){
	return {
		type : "DropDownListRenderer",
		list : list,
		keyField : "code", // key 에 해당되는 필드명
		valueField : "codeName" // value 에 해당되는 필드명
	}
}

//파일유무 label function
var fileLabel = function(  rowIndex, columnIndex, value, headerText, item ) {
  	return (fnIsEmpty(value) || value == '0')?"N":"Y";
}

var fileIcon = "../../../img/add_file.png";
var iconSearch = "../../../img/search.png";
var headerIconSearch = '<img src="../../../img/search.png" style="vertical-align:middle;margin:0 4px 0 6px;height:15px;">';
//파일 아이콘처리
var fileIconFunction = function(rowIndex, columnIndex, value, item) {
	return fileIcon;
}

//달력 ctrl+v 용 벨리데이터
/*
 •type : 이벤트 유형
 •rowIndex : 행 인덱스
 •columnIndex : 칼럼 인덱스
 •oldValue : 변경 전 셀 값(value)
 •value : 변경 된 셀 값(value)
 •headerText : 현재 칼럼의 헤더 텍스트
 •item : 해당 행에 출력되고 있는 행 아이템 객체 (Object)
 •dataField : 행 아이템에서 현재 칼럼이 출력되고 있는 데이터의 KeyField
 •isClipboard : 붙여 넣기(Ctrl+V) 로 이벤트가 발생했는지 여부 (Boolean)
 */
var calendarValidator = function(event){
	if(event.isClipboard){
		if(fnIsEmpty($.trim(event.value)))
			return "";
		else {
			if(!dateRegx.test(event.value)) {
				alert('2016-02-01 형식으로 입력해주세요.');
				return event.oldValue;
			} else {
				return event.value;
			}
		}
	} else {
		return event.value;
	}
};