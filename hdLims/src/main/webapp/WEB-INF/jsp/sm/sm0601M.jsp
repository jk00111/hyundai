<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
<!--
.conBox01 {width:100%; height:755px; position:relative;}
.gd_w45p { width:45%; float:left; }
.gd_w45p:last-child { float:right; }
.gd_w45p table { width:100%; }
.w10p { width:10%; float:left; text-align:center; margin-top:140px; }
-->
</style>
<script type="text/javascript">
var myGridID01;
$(document).ready(function() {

	initGrid01();
	initGrid02();
	initGrid03();
    btnEvent(myGridID01, myGridID02, myGridID03);

	$('#sm03Btn01').click();
});

// 그리드 초기세팅
function initGrid01(){

	//권한 그룹 컬럼레이아웃
	var columnLayout01 = [
		{ dataField : "roleNo",        headerText : "권한그룹번호", editable: false} ,
	    { dataField : "roleGroupNm",   headerText : "권한그룹명",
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
	    { dataField : "roleDesc",      headerText : "권한설명"} ,
	    { dataField : "dispOrder",     headerText : "정렬순서", dataType : "numeric",
	    	editRenderer : {
				type : "NumberStepRenderer",
				min : -1000000,
				max : 1000000
			}
	    },
	    { dataField : "useFlag",       headerText : "사용여부",
	    	style : "aui-grid-user-custom-left",
			renderer : {
				type : "CheckBoxEditRenderer",
				editable : true, // 체크박스 편집 활성화 여부(기본값 : false)
				checkValue : "Y", // true, false 인 경우가 기본
				unCheckValue : "N"
			}
	   }
	];

	// 권한그룹 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		editable : true,
		showStateColumn : true,
		noDataMessage : "출력할 데이터가 없습니다."
    });

	AUIGrid.bind(myGridID01, "selectionChange", function(event) {
		var selectedItems = event.selectedItems;
		var rowInfo = selectedItems[0];
		fn_search_grid_data("sm/selectRoleUserList.lims", "#grid_wrap03", rowInfo.item);
	});

	return myGridID01;
}

function initGrid02(){
	//사용자 목록
	//var myGridID02 = null;

	//사용자 목록 컬럼 레이아웃
	var columnLayout02 = [
	                      { dataField : "userCd",        headerText : "사용자코드", visible : false} ,
	                      { dataField : "deptCd",        headerText : "부서코드", visible : false},
	                      { dataField : "deptNm",        headerText : "부서명", style : "tbLft"},
	                      { dataField : "userNm",        headerText : "사용자명"},
	                      { dataField : "userId",        headerText : "사용자ID_사번"}
	];

	// 메뉴 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		editable : true,
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		noDataMessage : "출력할 데이터가 없습니다."
    });
	return myGridID02;
}

function initGrid03(){

	//권한별 사용자 목록 컬럼 레이아웃
	var columnLayout03 = [
		{ dataField : "roleNo",        headerText : "권한그룹번호", width:80} ,
		{ dataField : "roleGroupNm",   headerText : "권한그룹명"},
	    { dataField : "userCd",        headerText : "사용자코드", visible : false} ,
	    { dataField : "userNm",        headerText : "사용자명"},
        { dataField : "userId",        headerText : "사용자ID_사번"}
	];
	var element = $('.gd_w45p');
	// 권한별 메뉴 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		showStateColumn : true,
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		softRemoveRowMode : true,
		height   : element.outerHeight() - 50,
		// 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
		// 즉, 바로 삭제함.
		softRemovePolicy : "exceptNew"
    });

    return myGridID03;
}

function btnEvent(myGridID01, myGridID02, myGridID03){
    //검색
    $('#sm03Btn01').click(function() {
    	fn_search_grid_data("sm/selectRoleGpList.lims", "#grid_wrap01", null);
    	fn_search_grid_data("sm/selectUserList.lims", "#grid_wrap02", $('#userSearchForm').serializeFormJSON());
    });

    //연구실여부 체크
    $('#labSeYn').click(function(){
    	if($(this).prop('checked')){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
    });

 	// 권한 그룹 행추가
    $('#sm03Btn02').click(function() {
    	// 행 추가 이벤트 바인딩
    	AUIGrid.addRow("#grid_wrap01", {useFlag:"Y"}, 'last');
    });

    // 권한 그룹 저장
    $('#sm03Btn03').click(function() {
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
    			var result = fnAjaxAction2("sm/roleGpSave.lims", JSON.stringify(data), 'POST');
        		if(result == '1'){
            		alert('저장되었습니다.');
            		fn_search_grid_data("sm/selectRoleGpList.lims", "#grid_wrap01", null);
            	}
    		}
    	}else{
    		alert('변경된 내용이 없습니다.');
    	}
    });

    // 권한별 사용자 목록 조회
    $('#sm03Btn04').click(function() {
    	userSearch();
    	//fn_search_grid_data("sm/selectUserList.lims", "#grid_wrap02", $('#userSearchForm').serializeFormJSON());
    });

    //권한별 사용자 추가
	$('#sm03Btn05').click(function() {
		var checks = AUIGrid.getCheckedRowItems("#grid_wrap02");
    	var data = [];
    	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
    	if(selectedItems <= 0){
    		alert('권한 그룹을 선택하세요.');
    	}else{
    		for(i in checks){
    			var temp = checks[i].item;
    			temp.roleNo = selectedItems[0].item.roleNo;
    			temp.roleGroupNm = selectedItems[0].item.roleGroupNm;
    			data.push(temp);
        	}
    		AUIGrid.addRow("#grid_wrap03", data, 'last');
    	}
	});

	//권한별 사용자 삭제
	$('#sm03Btn06').click(function() {
		AUIGrid.removeCheckedRows("#grid_wrap03");
    });

	//권한별 사용자 저장
	$('#sm03Btn07').click(function() {
		var data = getGridEditRow("#grid_wrap03");
		//alert(JSON.stringify(data));
		if(data.list.length > 0 || data.delList.length > 0){
			var result = fnAjaxAction2("sm/roleUserSave.lims", JSON.stringify(data), 'POST');
    		if(result == '1'){
        		alert('저장되었습니다.');
        		var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
        		//alert(roleNo:selectedItems[0].item.roleNo);
        		fn_search_grid_data("sm/selectRoleUserList.lims", "#grid_wrap03", {roleNo:selectedItems[0].item.roleNo});
        		userSearch();
        	}
    	}else{
    		alert('변경된 내용이 없습니다.');
    	}
    });

}

function userSearch(){
	var param = $('#userSearchForm').serializeFormJSON();
	param.srcMenuCd = 'sm03';
	param.useYn = 'Y';
	fn_search_grid_data("sm/selectUserList.lims", "#grid_wrap02", param);
	//fn_search_grid_data("sm/selectUserList.lims", "#grid_wrap02", $('#userSearchForm').serializeFormJSON());
}

//부서 2단 콬보
/* function initDept(pDept, dept, form){
	var deptCd     = '${deptCd}';
	var rootDeptCd = '${rootDeptCd}';
	ajaxComboForm(pDept, rootDeptCd, rootDeptCd, "NON", form);
	ajaxComboForm(dept, rootDeptCd, deptCd, "NON", form);
	$('#'+pDept).change(function(e) {
		ajaxComboForm(dept, $(this).val(), null, "NON", form);
	});
}
 */
</script>
<div id="subWrap">
<section class="conBox conBox01">

	<div>
		<article class="subConStit">
		<h6>권한 목록</h6>
		<div class="tbBtnBox">
			<button id="sm03Btn01" class="tbBtn">조회</button>
			<button id="sm03Btn02" class="tbBtn">행추가</button>
			<button id="sm03Btn03" class="tbBtn">저장</button>
		</div>
		</article>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>
	</div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>사용자 목록</h6>
		<div class="tbBtnBox">
			<button id="sm03Btn04" class="tbBtn">조회</button>
		</div>
		</article>
		<form id="userSearchForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="wd15p">부서</th>
			    <td>
			   		<input type="text" id="deptNm" name="deptNm" class="wd90p"></input>
			    </td>
			    <th class="wd18p">사용자명</th>
			    <td>
					<input type="text" id="userNm" name="userNm" class="wd90p">
			    </td>
			    <th class="wd20p">연구실여부</th>
			    <td>
			    	<input type="checkbox" id="labSeYn" name="labSeYn">
			    </td>
			  	</tr>
			</table>
		</form>
		<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>
	</div>

	<div class="w10p" style="width: 40px !important; display:block; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; top:400px;">
		<div id="tbBtnBox" style="width: 40px !important">
			<div>
				<div id="sm03Btn05" class="raBtn">></div>
			</div>
			<br>
			<div>
				<div id="sm03Btn06" class="raBtn"><</div>
			</div>
		</div>
	</div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>권한별 사용자 목록</h6>
		<div class="tbBtnBox">
			<button id="sm03Btn07" class="tbBtn">저장</button>
		</div>
		</article>
		<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>
	</div>
</section>
</div>