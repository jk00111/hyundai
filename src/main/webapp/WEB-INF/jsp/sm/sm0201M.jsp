<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	$("#detailDiv").hide();

	jsonComboForm("useAt", "ALL", null, "menuSeachForm");
    ajaxComboForm("upperMenuCd", null, "ROOT", null, "menuDetailForm");
    jsonComboForm("useAt", "NON", null, "menuDetailForm");
	jsonComboForm("auditYn", "NON", null, "menuDetailForm");
	initGrid();
    btnEvent();

	$('#sm02Btn01').click();

});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
	            	{ dataField : "upperMenuCd", headerText : "상위메뉴코드", width : 140 },
	            	{ dataField : "menuCd", headerText : "메뉴코드", width : 140 },
	            	{ dataField : "menuNm", headerText : "메뉴명"},
	            	{ dataField : "menuDesc", headerText : "레벨", width : 80 },
	            	{ dataField : "dispOrder", headerText : "순서", width : 80 },
	            	{ dataField : "menuUrl", headerText : "메뉴Url"},
	            	{ dataField : "auditYn", headerText : "감사여부", width : 80,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "사용";
	            			} else if(value == "N") {
	            				return "사용안함";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "useAt", headerText : "사용여부", width : 80,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "사용";
	            			} else if(value == "N") {
	            				return "사용안함";
	            			}
	            			return value;
	            		}
	            	}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap")
    });
	AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {

		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("menuDetailForm", rowInfo.item);
		$("#detailDiv").show();
		$('#menuDetailForm').find('#upperMenuCd').not(':selected').prop('disabled','disabled');
	});

}

function btnEvent(){
    //검색
    $('#sm02Btn01').click(function() {
    	searchGrid(myGridID);
    });

    //신규
    $('#sm02Btn02').click(function() {
    	$("#detailDiv").show();
    	$('#menuDetailForm')[0].reset();
    	$('#menuDetailForm').find('#menuCd').val('');
    	$('#menuDetailForm').find('#upperMenuCd').not(':selected').prop('disabled','');

    });

    //저장
    $('#sm02Btn03').click(function() {
    	if(formValidationCheck("menuDetailForm")){
    		return;
    	}else{
    		var data = $("#menuDetailForm").serializeFormJSON();
        	//alert(JSON.stringify(data));
        	var saveType = fnAjaxAction("sm/menuSave.lims", data);
    		if(saveType == 1){
    			searchGrid(myGridID);
    			alert('저장되었습니다.');
    		}else if(saveType == 2){
    			// 현재 선택행에 수정 적용
    			// 지정한 item 을 현재행(selectedIndex)에 업데이트함.
    			var item = data;
    			searchGrid(myGridID);
    			alert('저장되었습니다.');
//     			AUIGrid.updateRow("#grid_wrap", item, "selectedIndex");
    		}


    	}
    });

  	//팝업 테스트
    $('#noticeBtn').click(function() {
    	var param = $("#menuDetailForm").serializeFormJSON();
		fnViewPage('cm/Cm0701.lims', 'cm0701Detail', param);
		setDivHeight('mainSm02Div');
    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("sm/selectMenuList.lims", "menuSeachForm", grid);
};

</script>
<div id="mainSm02Div">
	<article class="subConStit">

	<h6>메뉴목록</h6>

	<div class="tbBtnBox">
		<button id="sm02Btn01" class="tbBtn">조회</button>
		<button id="sm02Btn02" class="tbBtn">신규</button>
	</div>

	</article>
	<form id="menuSeachForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>메뉴명</th>
	    <td>
	    <input type="text" id="menuNm" name="menuNm" class="wd300"/>
	    </td>
	    <th>사용여부</th>
	    <td>
			<select id="useAt" name="useAt" class="wd140"></select>
	    </td>
	  	</tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize w100p"></div>

	<div class="sub_blue_01 w100p" id="detailDiv">

		<article class="subConStit">
		<h6>메뉴정보</h6>
		</article>

		<form id="menuDetailForm" onsubmit="return false;">
		<input type="hidden" id="menuCd" name="menuCd" />
		<input type="hidden" id="fileId" name="fileId" />
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>상위메뉴</th>
	    <td>
	    	<select id="upperMenuCd" name="upperMenuCd" class="wd140"></select>
	    </td>
	    <th class="ensTh">메뉴명</th>
	    <td  colspan="3">
	    	<input type="text" id="menuNm" name="menuNm" class="inputCheck wd300"/>
	    </td>
	    <th class="ensTh">사용여부</th>
	    <td>
			<select id="useAt" name="useAt" class="inputCheck wd140"></select>
		</td>
	    </tr>
	    <tr>
	    <th>표시순서</th>
	    <td>
	    	<input type="text" id="dispOrder" name="dispOrder" class="wd100"/>
	    </td>
	    <th>메뉴Url</th>
	    <td colspan="3">
	    	<input type="text" id="menuUrl" name="menuUrl" class="wd300"/>
	    </td>
   	    <th>감사여부</th>
	    <td>
	    	<select id="auditYn" name="auditYn" class="inputCheck wd140"></select>
	    </td>
	    </tr>
		</table>
		</form>
		<article class="subConStit">
		<div class="tbBtnBox">
			<button type="submit" id="sm02Btn03" class="tbBtn">저장</button>
		</div>
		</article>
	</div>
</div>
