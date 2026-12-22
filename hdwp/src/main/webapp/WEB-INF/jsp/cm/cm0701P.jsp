<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<style type="text/css">
.c-red {
	color:#CC3D3D;
	font-weight:bold;
}
</style>
<script type="text/javascript">
/* $(document).ready(function() {
}); */

//페이지 개시
function cm0701Init() {
	initGridO();
	initGridU();
    btnEventU();
  	//그룹 combo select
  	groupComboSetting('${session.userId}');
  	//조직도 상위 부서 부서명 콤보박스 조회
  	deptCodeCombo();
  	//페이지 별 선택사원 목록 조회
  	searchAlertInfoUser();
  	//조직도 그룹 콤보 조회
  	fnDeptGroupCombo(1);
  	comboChangeEvent();
}
function fnDeptGroupCombo(type) {
	AUIGrid.setAllCheckedRows("#grid_Organization", false);

	var deptMstLst = fnAjaxAction("cm/selectDeptMstCombo.hdwp", {userId:'${session.userId}'});
	jsonComboForm("deptMstCd", "", null, "organizationForm", deptMstLst);
	//체크박스 해제
	if(type == 2)
		if(typeof fnSmsDeptGroupCombo === 'function')
			fnSmsDeptGroupCombo(1);
}
//조직도 그룹 셋팅
function fnSerachDeptGroupDtlLst(deptMstCd) {
	var gId = "#grid_Organization";
	if(fnIsEmpty($.trim(deptMstCd))) {
		//체크박스 전체 해제
		AUIGrid.setAllCheckedRows(gId, false);
		return;
	}
	var mstCode = deptMstCd.split("ㅹ");
	var lst = fnAjaxAction("cm/selectDeptMstDtlLst.hdwp", {userId:'${session.userId}', deptMstCd:mstCode[0]});
	var deptCode = $('#organizationForm').find('#deptCode').val();
	if(deptCode != mstCode[1] || AUIGrid.getGridData(gId).length <= 0) {
		$('#organizationForm').find('#deptCode').val(mstCode[1]);
		//조직도 재조회
		searchGridO(gId);
	} else
		AUIGrid.collapseAll(gId); // 폴더 모두 닫기
	//체크박스 셋팅
	var dCode = [];
	for(var i in lst)
		dCode.push(lst[i].deptCode);

	AUIGrid.setCheckedRowsByValue(gId, "deptCode", dCode)

	var pIdx = [];
	for(var i in dCode) {
		var parentItem = AUIGrid.getParentItemByRowId(gId, dCode[i]);
		if(parentItem != null)
			pIdx.push(parentItem.deptCode);
	}
	if(pIdx.length <= 0)
		AUIGrid.showItemsOnDepth(gId, Number(2));
	else
		AUIGrid.expandItemByRowId(gId, pIdx, true);
}
function comboChangeEvent() {
	//조직도그룹
	$('#organizationForm').find('#deptMstCd').change(function(e) {
		fnSerachDeptGroupDtlLst($(this).val());
	});
	//조직도 deptCode change -> organizationForm
	$('#organizationForm').find('#deptCode').change(function(e) {
		$('#organizationForm').find('#deptMstCd').val("");
		searchGridO("#grid_Organization");
	});
	//group combo change
	$('#groupForm').find('#group').change(function(e) {
		var groupId = $('#groupForm').find('#group option:selected').val();
		if(fnIsEmpty($.trim(groupId)))
			AUIGrid.setGridData("#grid_Sel_User", []);
		else
			fn_search_grid_data("cm/selectGroupUserList.hdwp", "#grid_Sel_User", {userId:'${session.userId}', alertMstCd:groupId})
	});
}
//조직도 조회
function searchGridO(grid) {
	fn_search_grid("cm/organizationList.hdwp", "organizationForm",  grid);
	AUIGrid.setAllCheckedRows(grid, false);
	//뎁스 1까지만 열기
	AUIGrid.showItemsOnDepth("#grid_Organization", Number(2));
};
//콤보 조직도 부서
function deptCodeCombo() {
	var rootDeptCd = '${rootDeptCd}';
	var deptLst = fnAjaxAction("cm/selectParentDeptCombo.hdwp", null);
	jsonComboForm("deptCode", "BBAAAA", "ALLNAME", "organizationForm", deptLst);
}
//페이지 별 선택사원 목록 조회
function searchAlertInfoUser() {
	var id = $('#alertForm').find('#alertId').val();
	if(!fnIsEmpty($.trim(id)))
		fn_search_grid_data("cm/selectAlertInfoUserList.hdwp", "#grid_Sel_User", {alertId:id, alertSe:$('#alertForm').find('#alertSe').val(), alertCl:$('#alertForm').find('#alertCl').val()});
	else
		AUIGrid.setGridData("#grid_Sel_User", []);
}
//호출 페이지에 알람 리셋
function alertReset () {
	$('#alertForm').find('#alertId').val("");
	AUIGrid.setGridData("#grid_Sel_User", []);
}
//호출 페이지에 알람 정보 삭제
function alertInfoDeleteData () {
	return {saveType:'noData', alertId:$('#alertForm').find('#alertId').val()};
}
//호출 페이지에 알람 정보 저장
function alertInfoSaveData() {
	//선택사원 목록 알람 정보에 저장
	//적용할 선택 사원 목록 가져오기
	var selectedUserList = fnSelUserGridData("#grid_Sel_User");
	var alertSaveData = [];
	//선택 사원이 없을 경우 적용안함
	if(selectedUserList.length < 1) {
		alertSaveData = {saveType:'noData', alertId:$('#alertForm').find('#alertId').val()};
	} else {
		alertSaveData = {alertId:$('#alertForm').find('#alertId').val(), alertSe:$('#alertForm').find('#alertSe').val(), alertCl:$('#alertForm').find('#alertCl').val(), saveType:'save', gridList:selectedUserList};
	}
	return alertSaveData;
}
//그룹 콤보 셋팅
function groupComboSetting(userId) {
	var groupLst = fnAjaxAction("cm/selectGroupCombo.hdwp", {userId:userId});
	jsonComboForm("group", "CHOICE", "ALLNAME","groupForm", groupLst);
}
// 그리드 초기세팅
function initGridO(){
	var columnLayoutO = [{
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
		style : "tbLft"
	},{
		dataField : "parentCode",
		headerText : "상위부서코드",
		width : 140,
		visible : false
	}];

	var auiGridProps = {
		selectionMode : "singleRow",
		displayTreeOpen : true,
		// 일반 데이터를 트리로 표현할지 여부(treeIdField, treeIdRefField 설정 필수)
		flat2tree : true,
		treeColumnIndex : 3,
		showRowCheckColumn : true,
		rowIdField : "deptCode",
		treeIdField : "deptCode",
		softRemoveRowMode : false,
		// 계층 구조에서 내 부모 행의 treeIdField 참고 필드명
		treeIdRefField : "parentCode",
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다."
	};
	var gridOrg = AUIGrid.create("#grid_Organization", columnLayoutO, auiGridProps);
	// 전체 체크박스 클릭 이벤트 바인딩
	AUIGrid.bind(gridOrg, "rowAllCheckClick", function( checked ) {
		//alert("전체 선택  checked : " + checked);
	});
	// 셀 클릭 이벤트 바인딩
	AUIGrid.bind(gridOrg, "cellClick", function (event){
		searchGridU("#grid_User", 'grid', event.item.deptCode);
	});
}
function userColumn(type, w1, w2, w3) {
	return [{
		dataField : "deptName",
		headerText : "부서",
		width : w1,
		style : "tbLft"
	},{
		dataField : "positionCode",
		headerText : "직급",
		visible : false
	},{
		dataField : "positionName",
		headerText : "직급",
		width : w2,
		style : "tbLft"
	},{
		dataField : "userId",
		headerText : "사용자아이디",
		visible : false
	},{
		dataField : "userNm",
		headerText : "사용자",
		width : w3
	},{
		dataField : "alertDt",
		headerText : "알림일자",
		width : "18%",
		visible : type
	},{
		dataField : "confmDt",
		headerText : "확인일자",
		width : "18%",
		visible : type
	},{
		dataField : "delYn",
		headerText : "삭제여부",
		width : "10%",
		visible : false
	}];
}
//그리드 초기세팅(USER)
function initGridU(){
	var columnLayoutU = userColumn(false, "40%", "30%", "30%");
	var columnLayoutSU = userColumn(true, "35%", "18%", "20%");

	var auiGridProps = {
		selectionMode : "singleRow",
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showRowCheckColumn : true,
		enableSorting : true,
		noDataMessage:"표시할 내용이 없습니다."
	};
	var auiGridPropsS = {
		selectionMode : "singleRow",
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showRowCheckColumn : true,
		enableSorting : true,
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_User", columnLayoutU, auiGridProps);
	var myGridSelUser = AUIGrid.create("#grid_Sel_User", columnLayoutSU, auiGridPropsS);
}
//체크 박스 체크된 항목들 사용자들 조회
function searchGridU(grid, type, value) {
	if(type == 'grid') {
		//deptCode로 조회
		fn_search_grid_data("cm/selectUserList.hdwp", grid, {deptCode:value});
	} else {
		fn_search_grid_data("cm/selectUserList.hdwp", grid, {userNm:$('#organizationForm').find('#userNm').val()});
	}
}
//버튼 이벤트
function btnEventU(){
	//사원 이름으로 조회
    $('#alertLbtn01').click(function() {
    	//조직도 조회여부
    	var orgGridList = AUIGrid.getGridData("#grid_Organization");
    	if(orgGridList.length < 1)
    		searchGridO("#grid_Organization");
    	else {
    		if(fnIsEmpty($('#organizationForm').find('#userNm').val())){
    			alert("사원명을 입력해주세요");
    			return;
    		}
    		searchGridU("#grid_User", 'btn');
    	}
    });
	//오른쪽 선택버튼
    $('#rightBtn').click(function() {
		moveBtn('right');
    });
	//왼쪽 선택버튼
    $('#leftBtn').click(function() {
    	moveBtn('left');
    });
  	//그룹 등록
    $('#alertGbtn01').click(function() {
    	var groupName = $('#groupForm').find('#groupName').val();

    	if(fnIsEmpty(groupName)) {
    		alert("그룹명을 입력해 주세요.");
    		$('#groupForm').find('#groupName').focus();
    		return;
    	}
    	//만약 선택된 리스트가 있다면 적용도 함께 진행
    	var selectedUserList = fnSelUserGridData("#grid_Sel_User");
    	var saveType = fnAjaxAction2("cm/alertGroupSave.hdwp", JSON.stringify({alertMstNm:groupName, userId:'${session.userId}', gridList:selectedUserList}), 'POST');
    	if(saveType > 0) {
    		alert('그룹이 저장되었습니다.');
    		//textbox 삭제
    		$('#groupForm').find('#groupName').val('');
    		//combo reload
    		groupComboSetting('${session.userId}');
    	}
    });
  	//그룹삭제
  	$('#alertGbtn02').click(function() {
  		var groupId = $('#groupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("삭제할 그룹을 선택해 주세요.");
    		$('#groupForm').find('#group').focus();
    		return;
    	}
  		//삭제하시겠습니까?
  		if(!confirm("[" + $('#groupForm').find('#group option:selected').text() + "]그룹을 삭제하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction("cm/alertGroupDelete.hdwp", {alertMstCd:groupId, userId:'${session.userId}'});
  		if(saveType > 0) {
    		alert('그룹이 삭제되었습니다.');
    		//combo reload
    		groupComboSetting('${session.userId}');
    	}
  	});
  	//그룹적용
  	$('#alertGbtn03').click(function() {
  		var groupId = $('#groupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("적용할 그룹을 선택해 주세요.");
    		$('#groupForm').find('#group').focus();
    		return;
    	}
  		//적용할 선택 사원 목록 가져오기
  		var selectedUserList = fnSelUserGridData("#grid_Sel_User");
  		if(selectedUserList.length < 1) {
  			alert("저장할 사원목록이 없습니다.");
  			return;
  		}
  		//적용하시겠습니까?
  		if(!confirm("[" + $('#groupForm').find('#group option:selected').text() + "]그룹에 적용하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction2("cm/alertGroupUserSave.hdwp", JSON.stringify({alertMstCd:groupId, userId:'${session.userId}', gridList:selectedUserList}), 'POST');
		if(saveType > 0) {
    		alert('그룹이 적용되었습니다.');
    	}
  	});
  	//조직도 체크박스 저장
  	$('#alertLbtn02').click(function(){
		//조직도 체크박스 여부
  		var chekItems = AUIGrid.getCheckedRowItems("#grid_Organization");
		if(chekItems.length <= 0) {
			alert("체크된 부서가 없습니다.");
			return;
		}
		//부서 콤보
		var parentCode = $('#organizationForm').find('#deptCode').val();
		var deptMstNm = $('#organizationForm').find('#deptMstNm').val();
		if(fnIsEmpty($.trim(deptMstNm))) {
			alert("텍스트박스에 조직도 그룹명을 입력해주세요.");
			$('#organizationForm').find('#deptMstNm').focus();
			return;
		}
		var data = {};
		var itm = [];
		for(var i in chekItems)
			itm.push(chekItems[i].item);
		data.deptMstNm = deptMstNm;
		data.userId = '${session.userId}';
		data.parentCode = parentCode;
		data.gridList = itm;

		var saveType = fnAjaxAction2("cm/alertDeptGroupSave.hdwp", JSON.stringify(data), 'POST');
		if(saveType > 0) {
    		alert('조직도 그룹이 저장되었습니다.');
    		//조직도그룹 콤보 재조회
    		$('#organizationForm').find('#deptMstNm').val("");
    		fnDeptGroupCombo(2);
    	}
  	});
    //조직도 체크박스 삭제
  	$('#alertLbtn03').click(function(){
  		var deptMstCd = $('#organizationForm').find('#deptMstCd').val();
  		var mstCode = deptMstCd.split("ㅹ");

  		if(fnIsEmpty($.trim(mstCode[0]))) {
  			alert("삭제할 조직도그룹의 정보가 확인되지 않습니다.");
  			return;
  		}
  		var dMstNm = $('#organizationForm').find('#deptMstCd option:selected').text();
		if(!confirm("["+ dMstNm +"] 조직도그룹을 삭제하시겠습니까?"))
			return;

  		var rValue = fnAjaxAction2("cm/deleteAlertDeptGroup.hdwp", JSON.stringify({deptMstCd:mstCode[0], userId:'${session.userId}'}), 'POST');
  		if(rValue > 0) {
    		alert("["+ dMstNm +"] 조직도 그룹이 삭제되었습니다.");
    		//조직도그룹 콤보 재조회
    		fnDeptGroupCombo(2);
    	}
  	});
    //부서보기
    $('#alertGbtn04').click(function(){
    	if($(this).html() == "부서보기") {
    		AUIGrid.setGroupBy("#grid_Sel_User", ["deptName"]);
    		$(this).html("사원보기");
    	} else {
    		AUIGrid.setGroupBy("#grid_Sel_User", []);
    		$(this).html("부서보기");
    	}
    });
}
//선택된 사원들 데이터 가져오기
function fnSelUserGridData(gridId) {
	chkAlertDeptView([]);
	var gData = AUIGrid.getGridData(gridId);
	chkAlertDeptView(["deptName"]);
	return gData;
}
function chkAlertDeptView(data) {
	if($("#alertGbtn04").html() == "사원보기" )
		AUIGrid.setGroupBy("#grid_Sel_User", data);
}
//좌우이동
function moveBtn(type) {
	//수정할때는 풀어야 함.... ㅜ
	chkAlertDeptView([]);

	var leftUG = "#grid_User";
	var leftOG = "#grid_Organization";
	var rightUG = "#grid_Sel_User";
	switch(type) {
		case "right":
			//조직도 체크된 리스트 조회
			var checkedOItemsL = AUIGrid.getCheckedRowItems(leftOG);
			var r_data = [];
			if(checkedOItemsL.length > 0) {
				var gridList = [];
				for(var i=0; i<checkedOItemsL.length; i++)
					gridList.push({deptCode:checkedOItemsL[i].item.deptCode});
				r_data = fn_search_grid_add("cm/selectSelUserList.hdwp", rightUG, {gridList:gridList});
			}
			//왼쪽 사원목록에 체크된 사원들
			var checkedUItemsL = AUIGrid.getCheckedRowItems(leftUG);
			//조직도 선택과 사원목록 선택 값 합침
			if(checkedUItemsL.length > 0) {
				var rn = r_data.length;
				for(var i in checkedUItemsL)
					r_data[rn++] = checkedUItemsL[i].item;
			}
			if(r_data.length == 0) {
				alert("이동할 데이터가 없습니다.");
				AUIGrid.setAllCheckedRows(leftOG, false);
				AUIGrid.setAllCheckedRows(leftUG, false);
				$('#organizationForm').find('#deptMstCd').val("");
				chkAlertDeptView(["deptName"]);
				return;
			}
			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rightUG, r_data, 'last');
			//오른쪽에 Grid의 전체 리스트
			var itemsR = AUIGrid.getGridData(rightUG);
			//중복제거
			AUIGrid.setGridData(rightUG, uniqueArray(itemsR, "userId"));
			//체크박스 전체 없앰
			AUIGrid.setAllCheckedRows(leftOG, false);
			AUIGrid.setAllCheckedRows(leftUG, false);
			$('#organizationForm').find('#deptMstCd').val("");
			break;
		case "left":
			//선택된 사원 제거
			AUIGrid.removeCheckedRows(rightUG);
			break;
	}
	//수정할때는 풀어야 함.... → 다시 원래대로
	chkAlertDeptView(["deptName"]);
}
//reset
function alertReset () {
	AUIGrid.setGridData("#grid_Sel_User", []);
}
//div width
function alertDivSetting(value) {
	//최초 화면 개시
	/*if(!value) {
		cm0701Init();
		return;
	}*/
	if($('#alertDiv').css('display') == 'block')
		$('#alertDiv').hide();
	else
		$('#alertDiv').show(0, gridResize);

	$('.subLeft').css('height', $('.subRightCon').height());
}
$(function() {
	cm0701Init();
});

</script>
<div id="leftOrg" class="w45p" style=" float:left; width:47% !important;">
	<form id="organizationForm" name="organizationForm" onsubmit="return false;">
		<article class="subConStit2">
			<div style="float: left; width: 50%">
				<h6>알림관리</h6>
			</div>
			<div style="float: left; width: 50%" align="right">
				<button id="alertLbtn01" class="tbBtn" type="button">조회</button>
			</div>
		</article>
		<table class="tb02 mgT20 mgB5">
			<tr>
			<th class="wd20p">부서</th>
		    <td>
		    <select id="deptCode" name="deptCode" class="wd100p"></select>
		    </td>
		    <th class="wd20p">사원</th>
		    <td>
		    <input type="text" id="userNm" name="userNm" class="wd100p"/>
		    </td>
		  	</tr>
		  	<tr>
		  	<th>조직도그룹</th>
		  	<td colspan="3">
		  	<select id="deptMstCd" name="deptMstCd" class="wd30p"></select>
		  	<input type="text" id="deptMstNm" name="deptMstNm" class="wd30p"/>
		  	<button id="alertLbtn02" class="tbBtn" type="button">저장</button>
		  	<button id="alertLbtn03" class="tbBtn" type="button">삭제</button>
		  	</td>
		  	</tr>
		</table>
		<h6>조직도</h6>
		<div id="grid_Organization" class="mgT5 w100p gridResize" style="height:340px;"></div>
	</form>
	<form id="userForm" name="userForm" onsubmit="return false;">
		<div style="margin-top: 5px;">
			<h6>사원 조회</h6>
		</div>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_User" class="mgT5 w100p gridResize" style="height:250px;"></div>
	</form>
</div>

<div class="w5p" style="width: 40px !important; display:block; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; top:230px;">
	<div id="tbBtnBox" style="width: 40px !important">
		<div>
			<button id="rightBtn" class="raBtn">></button>
		</div>
		<br>
		<div>
			<button id="leftBtn" class="raBtn"><</button>
		</div>
	</div>
</div>

<div class="w45p" style="float:right; width:47% !important;">
	<form id="groupForm" name="groupForm" onsubmit="return false;">
		<article class="subConStit2">
			<div style="float: left; width: 15%">
				<h6>그룹관리</h6>
			</div>
			<div style="float: left; width: 85%" align="right">
				<input type="text" id="groupName" name="groupName" class="w50p"/>
				<button id="alertGbtn01" class="tbBtn">추가</button>
				<button id="alertGbtn02" class="tbBtn">삭제</button>
				<button id="alertGbtn03" class="tbBtn">적용</button>
			</div>
		</article>
		<table class="tb02 mgT20 mgB5">
			<tr>
		    <th>그룹</th>
		    <td>
		    	<select id="group" name="group" class="wd250"></select>
		    </td>
		  	</tr>
		</table>
	</form>
	<form id="selUserForm" name="selUserForm" onsubmit="return false;">
		<h6>선택사원조회</h6>
		<button id="alertGbtn04" class="tbBtn fR">부서보기</button>
		<div id="grid_Sel_User" class="mgT5 w100p gridResize" style="height:665px;"></div>
	</form>
</div>