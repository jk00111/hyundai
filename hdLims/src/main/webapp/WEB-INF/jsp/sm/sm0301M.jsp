<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
<!--
.conBox01 {width:100%; height:755px; position:relative;}
.gd_w45p { width:25%; float:left; }
.gd_w60p { float:right; width:70%;}
.gd_w45p table { width:100%; }
.w10p {height:100%; position: absolute; left:26.5%; top:50%; margin-top:-50px; z-index:9999; }
-->
</style>
<script type="text/javascript">

$(document).ready(function() {
	initGrid01();
	initGrid02();
	initGrid03();
	initEvent();
	initSearch();
});

function initGrid01(){
	var columnLayout = [{
		dataField : "rowNo",
		headerText : "상위메뉴코드",
		width : 20,
		visible : false
	},{
		dataField : "deptCode",
		headerText : "부서코드",
		width : 200,
		visible : false
	},{
		dataField : "lv",
		headerText : "레벨",
		width : 20,
		visible : false
	},{
		dataField : "deptName",
		headerText : "부서명",
		style : "left"
	},{
		dataField : "parentCode",
		headerText : "상위부서코드",
		width : 140,
		visible : false
	},{
		dataField : "depth",
		headerText : "DEPTH",
		width : 200,
		visible : false
	},{
		dataField : "isBranch",
		headerText : "isBranch",
		width : 60,
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		displayTreeOpen : true,
		flat2tree : true,
		treeColumnIndex : 3,
		showRowCheckColumn : true,
		rowIdField : "rowNo",
		treeIdField : "deptCode",
		softRemoveRowMode : false,
		treeIdRefField : "parentCode"
	};
	AUIGrid.create("#grid_wrap01", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_wrap01", "cellClick", function (event){
		fn_search_grid_data("sm/selectDrmUserList.lims", "#grid_wrap02", {deptCd:event.item.deptCode});
	});
}
function initGrid02(){
	//사용자 목록 컬럼 레이아웃
	var columnLayout = [{ dataField : "userCd",        headerText : "사용자코드", dataType:"numeric", visible : false} ,
	                    { dataField : "userKey",       headerText : "사용자PK", visible : false} ,
	                    { dataField : "hdOrgchtJobYn", headerText : "겸직여부", visible : false} , //현대백화점업무YN_N겸직
	                    { dataField : "labSeYn",       headerText : "연구소여부", visible : false} , //연구소구분YN_Y연구소
	                    { dataField : "labDeptCd",     headerText : "연구소", visible : false, style : "tbLft"} , //연구소부서코드
	                    { dataField : "deptNm",        headerText : "부서", style : "tbLft"} , //부서명
	                    { dataField : "userNm",        headerText : "사용자명"} ,
	                    { dataField : "userId",        headerText : "사용자ID"} ,
	                    { dataField : "brofc",         headerText : "점", visible : false} , //점_P05
	                    { dataField : "deptCd",        headerText : "부서", visible : false} , //부서코드
	                    { dataField : "positonCd",     headerText : "직위", visible : false} , //직위코드
	                    { dataField : "roleCd",        headerText : "직책", visible : false} , //직책코드
	                    { dataField : "userMail",      headerText : "EMAIL", visible : false} , //사용자mail
	                    { dataField : "officeTel",     headerText : "사무실번호", visible : false} ,
	                    { dataField : "mobileTel",     headerText : "폰번호", visible : false} ,
	                    { dataField : "accTermsDate",  headerText : "이용약관확인일시", visible : false} ,
	                    { dataField : "useYn",         headerText : "사용여부", visible : false}, //사용여부
	                    { dataField : "sortkey",       headerText : "sortkey", dataType:"numeric", visible : false}
	];

	// 메뉴 그리드 생성
    AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		showRowCheckColumn : true,
		noDataMessage : "출력할 데이터가 없습니다."
    });
}

function initGrid03(){
	var labLst = fnAjaxAction("/cm01/selectLabDept.lims", null);
	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"P05"});

	var columnLayout = [
						{ dataField : "userCd",        headerText : "사용자코드", dataType:"numeric", visible : false} ,
						{ dataField : "userKey",       headerText : "사용자PK", visible : false} ,
						{ dataField : "userId",        headerText : "사용자ID", editable: false} ,
						{ dataField : "userNm",        headerText : "사용자명", editable: false} ,
						{ dataField : "useYn",         headerText : "사용여부",
							renderer : {
								type : "CheckBoxEditRenderer",
								editable : true,
								checkValue : "Y",
								unCheckValue : "N"
							}
						},{ dataField : "endUser",         headerText : "퇴직여부",
							renderer : {
								type : "CheckBoxEditRenderer",
								editable : true,
								checkValue : "Y",
								unCheckValue : "N"
							}
						},
						{ dataField : "resetPw",       headerText : "p.w초기화", width : 140,
							renderer : {
					            type : "ButtonRenderer",
					            labelText : "초기화",
					            onclick : function(rowIndex, columnIndex, value, item) {
					            	//alert("( " + rowIndex + ", " + value + " ) " + JSON.stringify(item) + " 상세보기 클릭");
					            	var rowIdField = AUIGrid.getProperty("#grid_wrap03", "rowIdField");
					            	var rowIdValue = item[rowIdField];
									// 추가된 행인지 여부 검사.
					            	var isAdded = AUIGrid.isAddedById("#grid_wrap03", rowIdValue );
					            	if(isAdded){
					            		alert('새로 추가된 정보입니다.')
					            	}else{
					            		var result = fnAjaxAction2("sm/reSetPw.lims", JSON.stringify(item), 'POST');
					        			if(result == '1'){
					                		alert('비밀번호가 초기화 되었습니다.');
					        			}
					            	}
					            }
					     	}
						} ,
						{ dataField : "hdOrgchtJobYn", headerText : "겸직여부",
							renderer : {
								type : "CheckBoxEditRenderer",
								editable : true, // 체크박스 편집 활성화 여부(기본값 : false)
								checkValue : "Y", // true, false 인 경우가 기본
								unCheckValue : "N"
							}
						} , //현대백화점업무YN_N겸직
	                    { dataField : "labSeYn",       headerText : "연구소여부",
	                    	renderer : {
	            				type : "CheckBoxEditRenderer",
	            				editable : true, // 체크박스 편집 활성화 여부(기본값 : false)
	            				checkValue : "Y", // true, false 인 경우가 기본
	            				unCheckValue : "N"
	            			}
	                    } , //연구소구분YN_Y연구소
	                    { dataField : "labDeptCd",     headerText : "연구소",
	                    	labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		                      	return gridComboLabel(labLst, value);
		                      },
	                    	editRenderer : {
	                			type : "DropDownListRenderer",
	                			autoCompleteMode : true, // 자동완성 모드 설정
	                			list : labLst, //key-value Object 로 구성된 리스트
	                			keyField : "code", // key 에 해당되는 필드명
	                			valueField : "codeName" // value 에 해당되는 필드명
	                		}
	                    } , //연구소부서코드
	                    { dataField : "brofc",         headerText : "점",
	                    	labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		                      	return gridComboLabel(brofcLst, value);
		                      },
	                    	editRenderer : {
	                			type : "DropDownListRenderer",
	                			autoCompleteMode : true, // 자동완성 모드 설정
	                			list : brofcLst, //key-value Object 로 구성된 리스트
	                			keyField : "code", // key 에 해당되는 필드명
	                			valueField : "codeName" // value 에 해당되는 필드명
	                		}
	                    } , //점_P05
	                    { dataField : "deptCd",        headerText : "부서", visible : false} , //부서코드
	                    { dataField : "deptNm",        headerText : "부서", editable: false} , //부서코드
	                    { dataField : "positonCd",     headerText : "직위", visible : false} , //직위코드
	                    { dataField : "posiionNm",     headerText : "직위", editable: false} ,
	                    { dataField : "roleCd",        headerText : "직책", visible : false} , //직책코드
	                    { dataField : "roleNm",        headerText : "직책", editable: false} ,
	                    { dataField : "roleGroupNm",   headerText : "권한그룹", editable: false, style : "tbLft"},
	                    { dataField : "userMail",      headerText : "EMAIL"} , //사용자mail
	                    { dataField : "officeTel",     headerText : "사무실번호"} ,
	                    { dataField : "mobileTel",     headerText : "폰번호"} ,
	                    { dataField : "accTermsDate",  headerText : "이용약관확인일시", width : 140, editable: false},
	                    { dataField : "sortkey",       headerText : "sortkey", dataType:"numeric", visible : false}
	];
	var element = $('.gd_w45p');
	// 사용자정보 그리드 생성
    AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
		height   : element.outerHeight() - 90,
		editable : true,
		showStateColumn : true,
		showRowCheckColumn : true,
		softRemoveRowMode : true,
		rowHeight: 28,
		headerHeight: 34,
		fixedColumnCount : 5,
		// 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
		// 즉, 바로 삭제함.
		softRemovePolicy : "exceptNew",
		noDataMessage : "출력할 데이터가 없습니다."
    });
}

function initEvent(){
	//조직도 조회
	$('#sm04Btn01').click(function(e){
		fn_search_grid("sm/organizationList.lims", "orgSeachForm", "#grid_wrap01");
	});
	$("#sm04Btn07").click(function(e){
		var uNm = $("#searchUserNm").val();
		if(fnIsEmpty(uNm)) {
			alert("사원을 입력해주세요");
			return;
		}
		fn_search_grid_data("sm/selectDrmUserList.lims", "#grid_wrap02", {userNm:uNm});
	});
	//사용자정보 추가
	$('#sm04Btn02').click(function(e){
		var r_data = [];
		//조직도 체크된 리스트
		var checkDeptGp = AUIGrid.getCheckedRowItems("#grid_wrap01");

		if(checkDeptGp.length > 0) {
			var list = [];
			for(i in checkDeptGp){
				list.push({deptCd:checkDeptGp[i].item.deptCode});
			}
			r_data = fn_search_grid_add("sm/selectSelDrmUserList.lims", "#grid_wrap03", {list:list});
		}

		//사용자 목록 체크된 리스트
		var checkuser = AUIGrid.getCheckedRowItems("#grid_wrap02");
		var lv1 = arrayObjPush(r_data, checkuser);
		var ojb = AUIGrid.getGridData("#grid_wrap03");
		var result;
		if(ojb.length == 0){
			result = uniqueArray(lv1, 'userKey');
		}else{
			result = uniqueAdd(lv1, ojb, 'userKey');
		}

		AUIGrid.addRow("#grid_wrap03", result, 'last');
		if(checkuser.length > 0){
			AUIGrid.removeCheckedRows("#grid_wrap02");
		}

	});

	//사용자정보 삭제
	$('#sm04Btn03').click(function(e){
		AUIGrid.removeCheckedRows("#grid_wrap03");
	});

	//사용자정보 조회
	$('#sm04Btn04').click(function(e){
		fn_search_grid("sm/selectSelUserList.lims", "userSeachForm", "#grid_wrap03");
	});

	//사용자정보 저장
	$('#sm04Btn05').click(function(e){
    	var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap03");
    	var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap03");
    	var deleteRowItems = AUIGrid.removeCheckedRows("#grid_wrap03");

    	var data = new Object();
    	var list = [];
    	addedRowItems = (addedRowItems == null)?[]:addedRowItems;
    	editedRowItems = (editedRowItems == null)?[]:editedRowItems;
    	deleteRowItems = (deleteRowItems == null)?[]:deleteRowItems;
    	list = list.concat(addedRowItems, editedRowItems, deleteRowItems);
    	if(list.length > 0){
    		if (confirm('저장하시겠습니까.')) {
    			data.list = list;
    			var result = fnAjaxAction2("sm/saveSmUser.lims", JSON.stringify(data), 'POST');
    			if(result == '1'){
            		alert('저장되었습니다.');
            		AUIGrid.resetUpdatedItems("#grid_wrap03", "all");
            		//저장이후 drm사용자 목록을 재조회한다.
            		var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
            		fn_search_grid_data("sm/selectDrmUserList.lims", "#grid_wrap02", {deptCd:selectedItems[0].item.deptCode});
            	}
    		}
    	} else
    		alert('변경된 건이 없습니다.');

	});
}
function initSearch(){
	var rootDeptCd = '${rootDeptCd}';
	var deptLst = fnAjaxAction("cm01/selectParentDept.lims", null);
	jsonComboForm("deptCode", rootDeptCd, "NON", "orgSeachForm", deptLst);
	jsonComboForm("dpetCd", rootDeptCd, "ALLNAME", "userSeachForm", deptLst);
}

/**
 *
 1 현대백화점
 2    영업본부
 3       판교점  <- sm_user : brfoc(p05)
 4~ ..      부서 <- sm_user : depct_cd
 */
</script>
<div id="subWrap">

<section class="conBox conBox01">
	<div class="gd_w45p">
		<div>
			<article class="subConStit">
			<h6>조직도</h6>
			<div class="tbBtnBox">
				<button id="sm04Btn01" class="tbBtn">조회</button>
			</div>
			</article>

			<form id="orgSeachForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="wd30p">부서</th>
			    <td>
			    <select id="deptCode" name="deptCode" class="wd100p"></select>
			    </td>
			</table>
			</form>

			<div id="grid_wrap01" class="gridResize"></div>
		</div>
		<div>
			<article class="subConStit">
			<h6>사용자 목록</h6>
			<div class="tbBtnBox">
				<button id="sm04Btn07" class="tbBtn">조회</button>
			</div>
			</article>
			<table class="tb02 mgT5 mgB5">
			  	<tr>
			  	<th class="wd20p">사원</th>
			    <td>
			    <input type="text" id="searchUserNm" name="searchUserNm" class="wd95p"/>
			    </td>
			  	</tr>
			</table>
			<div id="grid_wrap02" class="gridResize"></div>
		</div>
	</div>

	<div class="w10p">
		<div>
			<div id="sm04Btn02" class="raBtn">></div>
		</div>
		<br>
		<div>
			<div id="sm04Btn03" class="raBtn"><</div>
		</div>
	</div>

	<div class="gd_w60p">
		<article class="subConStit">
		<h6>사용자 정보</h6>
		<div class="tbBtnBox">
			<button id="sm04Btn04" class="tbBtn">조회</button>
			<button id="sm04Btn05" class="tbBtn">저장</button>
		</div>
		</article>
		<form id="userSeachForm" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="wd12p">부서</th>
			    <td>
			    	<select id="dpetCd" name="dpetCd" class="wd45p"></select>
			    	<input type="text" id="deptNm" name="deptNm" class="wd50p"/>
			    </td>
			    <th class="wd12p">사용자ID</th>
			    <td>
			    	<input type="text" id="userId" name="userId" class="wd100p" />
			    </td>
			    <th class="wd12p">이름</th>
			    <td>
			    	<input type="text" id="userNm" name="userNm" class="wd100p" />
			    </td>
			    <tr>
			</table>
			</form>
		<div id="grid_wrap03" class="gridResize" ></div>
	</div>
</section>

</div>