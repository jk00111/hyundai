<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
<!--
.conBox01 {width:100%; height:700px; position:relative;}
.gd_w45p { width:45%; float:left; }
.gd_w45p:last-child { float:right; }
.gd_w45p table { width:100%; }
.w10p { width:10%; float:left; text-align:center; margin-top:140px; }
-->
</style>
<script type="text/javascript">
var myGridID01;
$(document).ready(function() {

	var gridLftLst = fnAjaxAction("sm/selectMenuList.hdwp", {});

	initGrid01(gridLftLst);
	initGrid02();
	initGrid03();
    btnEvent(myGridID01, myGridID02, myGridID03, gridLftLst);

    $('#sm02Btn01').click()
});

// 그리드 초기세팅
function initGrid01(gridLftLst){

	//권한 그룹 컬럼레이아웃
	var columnLayout01 = [
		{ dataField : "roleNo",        headerText : "권한그룹번호", width : 80, editable: false} ,
	    { dataField : "roleGroupNm",   headerText : "권한그룹명",  style:"tbLft",
			  editRenderer : {
				  	type : "InputEditRenderer",
				  	// 에디팅 유효성 검사
					validator : function(oldValue, newValue, rowItem) {
							var isValid = false;

							if(newValue != null && newValue != '') {
								isValid = true;
							}
							// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
							return { "validate" : isValid, "message"  : "권한그룹명을 입력해주세요." };
						}

	    	}
		} ,
	    { dataField : "roleDesc",      headerText : "권한설명",  style:"tbLft"} ,
	    { dataField : "dispOrder",     headerText : "정렬순서", width : 60, dataType : "numeric",
	    	editRenderer : {
				type : "NumberStepRenderer",
				min : -1000000,
				max : 1000000
			}
	    },
	    { dataField : "useFlag",       headerText : "사용여부", width : 60, renderer : checkBoxEditRenderer}
	];

	// 권한그룹 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		editable : true,
		showStateColumn : true,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.bind(myGridID01, "selectionChange", function(event) {
		var selectedItems = event.selectedItems;
		var rowInfo = selectedItems[0];
		fn_search_grid_data("sm/selectRoleMenuList.hdwp", "#grid_wrap03", rowInfo.item);

		settingLeftGrid(gridLftLst);
	});

	return myGridID01;
}
function settingLeftGrid(gridLftLst) {
	//오른쪽에 list 가져오기
	var itemsR = AUIGrid.getGridData("#grid_wrap03");

	AUIGrid.setGridData("#grid_wrap02", uniqueAdd(gridLftLst, itemsR, "menuCd"));
}

function initGrid02(){
	//메뉴 목록
	//var myGridID02 = null;

	//메뉴 목록 컬럼 레이아웃
	var columnLayout02 = [
		{ dataField : "upperMenuNm", headerText : "상위메뉴", width : 140,  style:"tbLft" },
		{ dataField : "menuCd", headerText : "메뉴코드", width : "30%", visible : false },
		{ dataField : "menuNm", headerText : "메뉴명",  style:"tbLft"},
		{ dataField : "menuDesc", headerText : "레벨", width : 80}
	];

	// 메뉴 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
		selectionMode : "singleRow",
		editable : true,
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
	return myGridID02;
}

function initGrid03(){
	//메뉴 목록
	//var myGridID03 = null;

	//권한별 메뉴 목록 컬럼 레이아웃
	var columnLayout03 = [
		{ dataField : "menuCd",        headerText : "메뉴코드", visible : false} ,
		{ dataField : "roleNo",        headerText : "권한그룹번호", visible : false} ,
		{ dataField : "roleGroupNm",   headerText : "권한그룹명", style:"tbLft" },
		{ dataField : "menuNm",        headerText : "메뉴명", style:"tbLft"}
	];

	// 권한별 메뉴 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
		selectionMode : "singleRow",
		editable : true,
		showStateColumn : true,
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
		// 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
		// 즉, 바로 삭제함.
		//softRemoveRowMode : true,
		//softRemovePolicy : "exceptNew",
    });

    return myGridID03;
}
function sm02MoveBtn (type) {
	/*
	* 1:→, 2:←
	*/
	var lGrid = "#grid_wrap02";
	var rGrid = "#grid_wrap03";
	switch (type) {
	case 1:
		var checkedItemsL = AUIGrid.getCheckedRowItems(lGrid);
		var r_data = [];
		var cnt = 0;
		if(checkedItemsL.length > 0) {
			var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
	    	if(selectedItems <= 0){
	    		alert('권한 그룹을 선택하세요.');
	    		return;
	    	}

	    	var itemsR = AUIGrid.getGridData(rGrid);
			for(var i in checkedItemsL) {
				checkedItemsL[i].item.roleNo = selectedItems[0].item.roleNo;
				checkedItemsL[i].item.roleGroupNm = selectedItems[0].item.roleGroupNm;
				r_data[cnt++] = checkedItemsL[i].item;
			}

			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rGrid, uniqueAdd(r_data, itemsR, "menuCd"), 'last');
			cnt = checkedItemsL.length - r_data.length;
			if(cnt > 0)
				alert("이미 등록된 품목은 자동 제외됩니다. 중복 [" + cnt + "]건");
		} else
			alert("선택된 메뉴가 없습니다.");
		AUIGrid.removeCheckedRows(lGrid);
		break;
	default:
		var checkedItemsR = AUIGrid.getCheckedRowItems(rGrid);
		if(checkedItemsR.length > 0) {
			var r_data = [];
			var cnt = 0;
			for(var i in checkedItemsR)
				r_data[cnt++] = checkedItemsR[i].item;

			var itemsL = AUIGrid.getGridData(lGrid);
			AUIGrid.addRow(lGrid, uniqueAdd(r_data, itemsL, "menuCd"), 'last');
			AUIGrid.removeCheckedRows(rGrid);
		} else
			alert("선택된 메뉴가 없습니다.");
		break;
	}
}
function btnEvent(myGridID01, myGridID02, myGridID03, gridLftLst){
    //조회
    $('#sm02Btn01').click(function() {
    	fn_search_grid_data("sm/selectRoleGpList.hdwp", "#grid_wrap01", null);
    	AUIGrid.setGridData("#grid_wrap02", gridLftLst);
    });

 	 // 권한 그룹 행추가
    $('#sm02Btn02').click(function() {
    	// 행 추가 이벤트 바인딩
    	AUIGrid.addRow("#grid_wrap01", {useFlag:"Y"}, 'last');
    });

    // 권한 그룹 저장
    $('#sm02Btn03').click(function() {
    	// 추가된 행 아이템들(배열)
    	var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap01");
    	// 수정된 행 아이템들(배열)
    	var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap01");
    	var data = new Object();
    	data.list = addedRowItems.concat(editedRowItems);
    	if(data.list.length > 0){
    		var rows = AUIGrid.getItemsByValue("#grid_wrap01", "roleGroupNm", null);
    		if(rows > 0){
    			alert('권한그룹명을 입력해주세요.')
    		}else{
    			var result = fnAjaxAction2("sm/roleGpSave.hdwp", JSON.stringify(data), 'POST');
        		if(result == '1'){
            		alert('저장되었습니다.');
            		fn_search_grid_data("sm/selectRoleGpList.hdwp", "#grid_wrap01", null);
            	}
    		}
    	}else{
    		alert('변경된 내용이 없습니다.');
    	}
    });

    // 권한별 메뉴 목록 추가
    $('#sm02Btn04').click(function() {
    	sm02MoveBtn(1);
    });

    //권한별 메뉴 목록 삭제
	$('#sm02Btn05').click(function() {
		sm02MoveBtn(2);
	});

	//권한별 메뉴 목록 저장
	$('#sm02Btn06').click(function() {
		var data = getGridEditRow("#grid_wrap03");
		//alert(JSON.stringify(data));
		if(data.list.length > 0 || data.delList.length > 0){
			var result = fnAjaxAction2("sm/roleMenuSave.hdwp", JSON.stringify(data), 'POST');
    		if(result == '1'){
        		alert('저장되었습니다.');
        		var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
        		fn_search_grid_data("sm/selectRoleMenuList.hdwp", "#grid_wrap03", {roleNo:selectedItems[0].item.roleNo});
        	}
    	}else{
    		alert('변경된 내용이 없습니다.');
    	}
    });

}

</script>
<div id="wrap">
<section class="conBox conBox01">
	<article class="subConStit">
	<h6>권한 목록</h6>
	<div class="tbBtnBox">
		<button id="sm02Btn01" class="tbBtn">조회</button>
		<button id="sm02Btn02" class="tbBtn">행추가</button>
		<button id="sm02Btn03" class="tbBtn">저장</button>
	</div>
	</article>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>메뉴 목록</h6>
		</article>
		<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>
	</div>

	<div class="w10p" style="width: 40px !important; display:block; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; ">
		<div id="tbBtnBox" style="width: 40px !important">
			<div>
				<div id="sm02Btn04" class="raBtn">></div>
			</div>
			<br>
			<div>
				<div id="sm02Btn05" class="raBtn"><</div>
			</div>
		</div>
	</div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>권한별 메뉴 목록</h6>
		<div class="tbBtnBox">
			<button id="sm02Btn06" class="tbBtn">저장</button>
		</div>
		</article>
		<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>
	</div>
	</section>
</div>