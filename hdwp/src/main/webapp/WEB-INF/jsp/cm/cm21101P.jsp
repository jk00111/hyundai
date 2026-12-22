<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<style type="text/css">
.c-red {
	color:#CC3D3D;
	font-weight:bold;
}
</style>
<script type="text/javascript">
function initGridUserLab() {
	var columnLayoutA = [{
		dataField : "deptCd",
		headerText : "부서코드",
		visible : false
	},{
		dataField : "deptNm",
		headerText : "부서명",
		style : "tbLft"
	},{
		dataField : "positonCd",
		headerText : "직책코드",
		visible : false
	},{
		dataField : "positonNm",
		headerText : "직책",
		width : '30%',
		style : "tbLft"
	},{
		dataField : "userId",
		headerText : "사용자아이디",
		visible : false
	},{
		dataField : "userNm",
		headerText : "사용자명",
		width : '25%'
	}];
	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "singleRow",
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
	}
	AUIGrid.create("#grid_userLab", columnLayoutA, auiGridProps);
}
function initGridAppr() {
	var columnLayoutAppr = [{
		dataField : "apprNo",
		headerText : "순번",
		width : '6%'
	},{
		dataField : "deptCd",
		headerText : "부서코드",
		visible : false
	},{
		dataField : "deptNm",
		headerText : "부서명",
		style : "tbLft"
	},{
		dataField : "positonCd",
		headerText : "직책코드",
		visible : false
	},{
		dataField : "positonNm",
		headerText : "직책",
		width : '13%',
		style : "tbLft"
	},{
		dataField : "userId",
		headerText : "결재자아이디",
		visible : false
	},{
		dataField : "userNm",
		headerText : "결재자명",
		width : '12%'
	},{
		dataField : "substId",
		headerText : "대결자아이디",
		visible : false
	},{
		dataField : "apprDt",
		headerText : "결재일자",
		width : '14%'
	},{
		dataField : "prosState",
		headerText : "진행상태코드",
		visible : false
	},{
		dataField : "prosStateNm",
		headerText : "진행상태",
		width : '10%'
	},{
		dataField : "rtnReas",
		headerText : "반려사유",
		width : '20%',
		style : "tbLft"
	},{
		dataField : "state",
		headerText : "전체상태코드",
		visible : false
	},{
		dataField : "stateNm",
		headerText : "상태",
		width : '6%',
		cellMerge : true
	},{
		dataField : "saveType",
		headerText : "저장상태",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "singleRow",
		showRowCheckColumn : true,
		enableCellMerge : true,
		softRemoveRowMode : false,
		showRowNumColumn : false,
		noDataMessage:"표시할 내용이 없습니다."
	}
	var myGridApprUser = AUIGrid.create("#grid_appr_user", columnLayoutAppr, auiGridProps);
}
//페이지 개시
function cm1101Init() {
	initGridUserLab();
	initGridAppr();
	btnEventAppr();
  	//결재 그룹 LIST 가져오기
  	apprGroupComboSetting("${session.userId}");
  	//연구소 사원 목록 전체 조회
  	selectUserLabList();
    //페이지 별 선택사원 목록 조회
  	searchApprInfoUser();
  	//결재 그룹 콤보 CHANGE
	$('#apprGroupForm').find('#group').change(function(e) {
		var groupId = $('#apprGroupForm').find('#group option:selected').val();
		if(fnIsEmpty($.trim(groupId)))
			AUIGrid.setGridData("#grid_appr_user", []);
		else
			fn_search_grid_data("cm/selectApprGroupUserList.hdwp", "#grid_appr_user", {userId:'${session.userId}', apprMstCd:groupId})
	});
}
function selectUserLabList() {
	fn_search_grid('cm/selectUserLabList211.hdwp', 'userLabForm', '#grid_userLab');
}
//그룹 콤보 셋팅
function apprGroupComboSetting(userId) {
	var groupLst = fnAjaxAction("cm/selectApprGroupCombo.hdwp", {userId:userId});
	jsonComboForm("group", "CHOICE", "ALLNAME","apprGroupForm", groupLst);
}
//페이지 별 선택사원 목록 조회
function searchApprInfoUser() {
	var sApprId = $.trim($('#apprForm').find('#apprId').val());
	if(!fnIsEmpty(sApprId))
		fn_search_grid_data("cm/selectApprLineDtl.hdwp", "#grid_appr_user", {apprId:sApprId});
	else
		AUIGrid.setGridData("#grid_appr_user", []);
}
//호출페이지에서 결재 정보 삭제
function apprLineDtlDeleteData () {
	var selectedApprList = AUIGrid.getGridData("#grid_appr_user");
	var apprDelData = [];
	var sApprId = $('#apprForm').find('#apprId').val();
	if(fnIsEmpty(sApprId))
		apprDelData = {saveType:'noData'};
	else {
		if(!apprLineDtlCheck())
			apprDelData = {saveType:'noEdit'};
		else
			apprDelData = {saveType:'delete', apprId:sApprId};
	}
	return apprDelData;
}
//호출페이지의 디테일 - sc0201M 에서 사용
function apprDetailChange() {
	//결재 그룹 다시 셋팅
	$('#apprGroupForm').find('#group').val("");
	//결재페이지의 오른쪽 목록 다시 불러오기
	searchApprInfoUser();
}
//호출페이지에서 결재가 진행중이거나 완료인지 확인
function apprLineDtlCheck() {
	var sApprId = $('#apprForm').find('#apprId').val();
	if(!fnIsEmpty(sApprId)) {
		var apprState = fnAjaxAction("cm11/selectApprState.hdwp", {apprId:sApprId});

		if(apprState != null && parseInt(apprState) > 0) {
			alert("결재가 완료되었거나 진행중입니다. 수정하실 수 없습니다.");
			return false;
		}
	}
	return true;
}
//호출 페이지에 결재 정보 저장
function apprLineDtlSaveData() {
	//적용할 결재 사원 목록 가져오기
	var selectedApprList = AUIGrid.getGridData("#grid_appr_user");
	var apprSaveData = [];
	//선택 사원이 없을 경우 noData
	var sApprId = $('#apprForm').find('#apprId').val();
	if(selectedApprList.length < 1) {
		apprSaveData = {saveType:'noData', apprId:sApprId};
		alert("결재라인이 등록되지 않았습니다.");
		if($('#apprDiv').css('display') == 'none')
			apprDivSetting(true);
		$('#apprGroupForm').find('#group').focus();
	} else {
		if(!apprLineDtlCheck()) {
			apprSaveData = {saveType:'noEdit', apprId:sApprId};
			if($('#apprDiv').css('display') == 'none')
				apprDivSetting(true);
			$('#apprGroupForm').find('#group').focus();
		} else
			apprSaveData = {apprId:sApprId, apprSe:$('#apprForm').find('#apprSe').val(), saveType:'save', userId:'${session.userId}', gridList:selectedApprList};
	}
	return apprSaveData;
}
function btnEventAppr() {
	//사원 이름으로 조회
    $('#apprLbtn01').click(function() {
    	selectUserLabList();
    });
  	//오른쪽 선택버튼
    $('#rightApprBtn').click(function() {
		moveApprBtn('right');
    });
	//왼쪽 선택버튼
    $('#leftApprBtn').click(function() {
    	moveApprBtn('left');
    });
	//결재그룹 추가
	$('#alertApprbtn01').click(function() {
		var groupName = $('#apprGroupForm').find('#groupNm').val();

    	if(fnIsEmpty(groupName)) {
    		alert("그룹명을 입력해 주세요.");
    		$('#apprGroupForm').find('#groupNm').focus();
    		return;
    	}
    	//만약 선택된 리스트가 있다면 적용도 함께 진행
    	var selectedApprList = AUIGrid.getGridData("#grid_appr_user");
    	var saveType = fnAjaxAction2("cm/apprGroupSave.hdwp", JSON.stringify({apprMstNm:groupName, userId:'${session.userId}', gridList:selectedApprList}), 'POST');
    	if(saveType > 0) {
    		alert('그룹이 저장되었습니다.');
    		//textbox 삭제
    		$('#apprGroupForm').find('#groupNm').val('');
    		//combo reload
    		apprGroupComboSetting('${session.userId}');
    	}
	});
	$('#alertApprbtn02').click(function() {
		var groupId = $('#apprGroupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("삭제할 그룹을 선택해 주세요.");
    		$('#apprGroupForm').find('#group').focus();
    		return;
    	}
  		//삭제하시겠습니까?
  		if(!confirm("[" + $('#apprGroupForm').find('#group option:selected').text() + "]그룹을 삭제하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction("cm/apprGroupDelete.hdwp", {apprMstCd:groupId, userId:'${session.userId}'});
  		if(saveType > 0) {
    		alert('그룹이 삭제되었습니다.');
    		//combo reload
    		apprGroupComboSetting('${session.userId}');
    	}
	});
	//결재그룹적용
	$('#alertApprbtn03').click(function() {
  		var groupId = $('#apprGroupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("적용할 그룹을 선택해 주세요.");
    		$('#apprGroupForm').find('#group').focus();
    		return;
    	}
  		//적용할 선택 사원 목록 가져오기
  		var selectedApprList = AUIGrid.getGridData("#grid_appr_user");
  		if(selectedApprList.length < 1) {
  			alert("저장할 사원목록이 없습니다.");
  			return;
  		}
  		//적용하시겠습니까?
  		if(!confirm("[" + $('#apprGroupForm').find('#group option:selected').text() + "]그룹에 적용하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction2("cm/apprGroupUserSave.hdwp", JSON.stringify({apprMstCd:groupId, userId:'${session.userId}', gridList:selectedApprList}), 'POST');
		if(saveType > 0) {
    		alert('그룹이 적용되었습니다.');
    	}
  	});
	//선택 결재자 목록
	$("#apprRup").click(function (){
		AUIGrid.moveRowsToUp("#grid_appr_user");
		reNumber();
	});
	$("#apprRdown").click(function (){
		AUIGrid.moveRowsToDown("#grid_appr_user");
		reNumber();
	});
}
function reNumber () {
	//오른쪽에 Grid의 전체 리스트
	var itemsR = AUIGrid.getGridData("#grid_appr_user");
	var no = itemsR.length;
	for(var i in itemsR)
		itemsR[i].apprNo = no--;

	AUIGrid.setGridData("#grid_appr_user", itemsR);
}
//btn 좌우
function moveApprBtn(type) {
	var leftG = "#grid_userLab";
	var rightG = "#grid_appr_user";

	switch (type) {
	case 'right':
		var cnt = 0; //중복건수
		//선택된 사원 가져오기
		var checkedL = AUIGrid.getCheckedRowItems(leftG);
		var r_data = [];
		var rCnt = 0;

		for(var i in checkedL)
			r_data[rCnt++] = checkedL[i].item;

		//오른쪽에 Grid의 전체 리스트
		var itemsR = AUIGrid.getGridData(rightG);

		var result;
		if(itemsR.length == 0){
			result = uniqueArray(r_data, 'userId');
		}else{
			result = uniqueAdd(r_data, itemsR, 'userId');
		}
		AUIGrid.addRow(rightG, result, 'last');

		//체크박스 전체 없앰
		AUIGrid.setAllCheckedRows(leftG, false);
		break;
	default:
		//선택된 사원 제거
		AUIGrid.removeCheckedRows(rightG);
		break;
	}
	//결제 순번 다시 지정
	reNumber();
}
//div width
function apprDivSetting(value) {
	//최초 화면 개시
	/*if(!value) {
		cm1101Init();
		return;
	}*/
	if($('#apprDiv').css('display') == 'block') {
		$('#apprDiv').hide();
	} else {
		$('#apprDiv').show(0, gridResize);
		//$('#apprDiv').css('height', 540);
	}
	$('.subLeft').css('height', $('.subRightCon').height());
}
$(function() {
	cm1101Init();
});
</script>
<div id="apprWrap">
	<div id="leftAppr" class="w35p" style="width: 36% !important;">
		<form id="userLabForm" name="userLabForm" onsubmit="return false;">
			<article class="subConStit2">
				<div style="float: left; width: 50%">
					<h6>결재관리</h6>
				</div>
				<div style="float: left; width: 50%" align="right">
					<button id="apprLbtn01" class="tbBtn">조회</button>
				</div>
			</article>
			<table class="tb02 mgT20 mgB10">
				<tr>
			    <th>사원</th>
			    <td>
			    <input type="text" id="userNm" name="userNm" class="w50p"/>
			    </td>
			  	</tr>
			</table>
			<h6>연구소사원조회</h6>
			<div id="grid_userLab" class="mgT10 w100p gridResize" style="height:450px;"></div>
		</form>
	</div>

	<div class="w5p" style="width: 6% !important; text-align:center; position:relative; margin-top:250px;">
		<div id="tbBtnBox">
			<div>
				<button id="rightApprBtn" class="raBtn raBtn10">></button>
			</div>
			<br>
			<div>
				<button id="leftApprBtn" class="raBtn raBtn10"><</button>
			</div>
		</div>
	</div>

	<div class="w55p" style="width: 58% !important; float:right;">
		<form id="apprGroupForm" name="apprGroupForm" onsubmit="return false;">
			<article class="subConStit2">
				<div style="float: left; width: 15%">
					<h6>그룹관리</h6>
				</div>
				<div style="float: left; width: 85%" align="right">
					<input type="text" id="groupNm" name="groupNm" class="w50p"/>
					<button type="button" id="alertApprbtn01" class="tbBtn">추가</button>
					<button type="button" id="alertApprbtn02" class="tbBtn">삭제</button>
					<button type="button" id="alertApprbtn03" class="tbBtn">적용</button>
				</div>
			</article>
			<table class="tb02 mgT20 mgB10">
				<tr>
			    <th>결재그룹</th>
			    <td>
			    	<select id="group" name="group" class="wd250"></select>
			    </td>
			  	</tr>
			</table>
		</form>
		<form id="apprUserForm" name="apprUserForm" onsubmit="return false;">
			<div style="float: left; width: 50%" class="mgB10">
				<h6>선택결재자조회</h6>
			</div>
			<div style="float: left; width: 50%" align="right" class="mgB10">
				<button type="button" id="apprRup" class="oneBtn" style="z-index: 1000;">▲</button>
				<button type="button" id="apprRdown" class="oneBtn" style="z-index: 1000;">▼</button>
			</div>
			<div id="grid_appr_user" class="mgT10 w100p gridResize" style="height:450px;"></div>
			<div class="desc_bottom">
				<p id="rowInfo"></p>
				<p id="editBeginDesc"></p>
				<p id="editBeginEnd"></p>
			</div>
		</form>
	</div>
</div>