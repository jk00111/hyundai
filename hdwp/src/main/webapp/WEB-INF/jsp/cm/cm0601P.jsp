<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
function initGridSmsO () {
	//칼럼 레이아웃 작성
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
		rowIdField : "deptCode",//rowNo
		treeIdField : "deptCode",
		softRemoveRowMode : false,
		treeIdRefField : "parentCode",
		noDataMessage:"표시할 내용이 없습니다."
	};
	var gridSmsOrg = AUIGrid.create("#grid_smsOrganization", columnLayout, auiGridProps);
	// 셀 클릭 이벤트 바인딩
	AUIGrid.bind(gridSmsOrg, "cellClick", function (event){
		searchGridSmsU("#grid_smsUser", 'grid', event.item.deptCode);
	});
}
//그리드 초기세팅(USER)
function initGridSmsU(){
	var columnLayout = [{
		dataField : "deptName",
		headerText : "부서",
		width : "40%",
		style : "tbLft"
	},{
		dataField : "positionCode",
		headerText : "직급",
		visible : false
	},{
		dataField : "positionName",
		headerText : "직급",
		width : "30%",
		style : "tbLft"
	},{
		dataField : "userId",
		headerText : "사용자아이디",
		visible : false
	},{
		dataField : "userNm",
		headerText : "사용자",
		width : "30%"
	},{
		dataField : "hDestPhone",
		headerText : "전화번호",
		width : "30%",
		visible : false
	}];
	var columnLayout2 = [{
		dataField : "deptName",
		headerText : "부서",
		width : "30%",
		style : "tbLft"
	},{
		dataField : "positionCode",
		headerText : "직급",
		visible : false
	},{
		dataField : "positionName",
		headerText : "직급",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "userId",
		headerText : "사용자아이디",
		visible : false
	},{
		dataField : "userNm",
		headerText : "사용자",
		width : "10%"
	},{
		dataField : "hDestPhone",
		headerText : "전화번호",
		width : "20%"
	},{
		dataField : "hRequestTime",
		headerText : "입력시간",
		width : "15%"
	},{
		dataField : "hSendTime",
		headerText : "발송시간",
		width : "15%"
	},{
		dataField : "smsMsg",
		headerText : "메세지",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "hMsgType",
		headerText : "타입",
		width : "10%"
	}];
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
	AUIGrid.create("#grid_smsUser", columnLayout, auiGridProps);
	AUIGrid.create("#grid_Sms_Sel_User", columnLayout2, auiGridPropsS);
}
//페이지 개시
function cm0601Init () {
	initGridSmsO();
	initGridSmsU();
	btnEventSms();

	//그룹 combo select
   	smsGroupComboSetting('${session.userId}');
  	//조직도 상위 부서 부서명 콤보박스 조회
  	smsDeptCodeCombo();
  	//페이지 별 선택사원 목록 조회
  	searchSmsInfoUser();
	smsComboChangeEvent();

	fnDatePickerImg("hSendDate");
	$('#hSendDate').datepicker("option", "minDate", 0);

	//조직도 그룹 콤보 조회
  	fnSmsDeptGroupCombo(1);
}
function fnSmsDeptGroupCombo(type) {
	AUIGrid.setAllCheckedRows("#grid_smsOrganization", false);

	var deptMstLst = fnAjaxAction("cm/selectDeptMstCombo.hdwp", {userId:'${session.userId}'});
	jsonComboForm("deptMstCd", "", null, "smsOrganizationForm", deptMstLst);
	//체크박스 해제
	if(type == 2)
		if(typeof fnDeptGroupCombo === 'function')
			fnDeptGroupCombo(1);
}
//조직도 그룹 셋팅
function fnSerachSmsDeptGroupDtlLst(deptMstCd) {
	var gId = "#grid_smsOrganization";
	if(fnIsEmpty($.trim(deptMstCd))) {
		//체크박스 전체 해제
		AUIGrid.setAllCheckedRows(gId, false);
		return;
	}
	var mstCode = deptMstCd.split("ㅹ");
	var lst = fnAjaxAction("cm/selectDeptMstDtlLst.hdwp", {userId:'${session.userId}', deptMstCd:mstCode[0]});
	var deptCode = $('#smsOrganizationForm').find('#deptCode').val();
	if(deptCode != mstCode[1] || AUIGrid.getGridData(gId).length <= 0) {
		$('#smsOrganizationForm').find('#deptCode').val(mstCode[1]);
		//조직도 재조회
		searchGridSmsO(gId);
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
//그룹 콤보 셋팅
function smsGroupComboSetting(userId) {
	var groupLst = fnAjaxAction("cm/selectSmsGroupCombo.hdwp", {userId:userId});
	jsonComboForm("group", "CHOICE", "ALLNAME","smsGroupForm", groupLst);
}
function smsComboChangeEvent() {
	//조직도그룹
	$('#smsOrganizationForm').find('#deptMstCd').change(function(e) {
		fnSerachSmsDeptGroupDtlLst($(this).val());
	});
	//조직도 deptCode change -> organizationForm
	$('#smsOrganizationForm').find('#deptCode').change(function(e) {
		$('#smsOrganizationForm').find('#deptMstCd').val("");
		searchGridSmsO("#grid_smsOrganization");
	});
	//group combo change
	$('#smsGroupForm').find('#group').change(function(e) {
		var groupId = $('#smsGroupForm').find('#group option:selected').val();
		//alert(groupId);
		if(!fnIsEmpty(groupId))
			fn_search_grid_data("cm/selectSmsGroupUserList.hdwp", "#grid_Sms_Sel_User", {userId:'${session.userId}', smsMstCd:groupId});
		else
			AUIGrid.setGridData("#grid_Sms_Sel_User", []);
	});
}
function searchSmsInfoUser () {
	var resMsg = false;
	var id = $('#smsForm').find('#smsId').val();
	if(!fnIsEmpty(id)) {
		var gData = fn_search_grid_add("cm/selectsmsInfoUser.hdwp", "#grid_Sms_Sel_User", {smsId:id});
		AUIGrid.setGridData("#grid_Sms_Sel_User", gData);
		for(var i in gData)
			if(!fnIsEmpty($.trim(gData[i].hResTime))) {
				resMsg = true;
				break;
			}
		var items = gData[0];
		$('#smsMsg').val(items.smsMsg);
		smsMsgSetting();
		//발송예약시간 셋팅
		if(!fnIsEmpty($.trim(items.hResTime))) {
			$('#hSendTimeCheck').attr('checked', 'checked');
			$('#hSendDate').val($.trim(items.hResTime).substring(0, 10));
			$('#hSendTime1').val($.trim(items.hResTime).substring(10, 12));
			$('#hSendTime2').val($.trim(items.hResTime).substring(12, 14));
			$('#hSendDate').datepicker("option", "disabled", false);
		} else
			$('#hSendDate').datepicker("option", "disabled", true);
	} else {
		AUIGrid.setGridData("#grid_Sms_Sel_User", []);
		smsReset();
	}
	//예약문자 전체 발송
	if(resMsg)
		$('#resDiv').removeClass("disNn disIb").addClass("disIb");
	else
		$('#resDiv').removeClass("disNn disIb").addClass("disNn");
}
//조직도 조회
function searchGridSmsO(grid) {
	fn_search_grid("cm/organizationList.hdwp", "smsOrganizationForm",  grid);
	AUIGrid.setAllCheckedRows(grid, false);
	//뎁스 1까지만 열기
	AUIGrid.showItemsOnDepth("#grid_smsOrganization", Number(2));
};
//콤보 조직도 부서
function smsDeptCodeCombo() {
	var rootDeptCd = '${rootDeptCd}';
	var deptLst = fnAjaxAction("cm/selectParentDeptCombo.hdwp", null);
	jsonComboForm("deptCode", "BBAAAA", "ALLNAME", "smsOrganizationForm", deptLst);
}
//버튼 이벤트
function btnEventSms(){
	//사원 이름으로 조회
    $('#smsLbtn01').click(function() {
    	var orgGridList = AUIGrid.getGridData("#grid_smsOrganization");
    	if(orgGridList.length < 1)
    		searchGridSmsO("#grid_smsOrganization");
    	else {
    		if(fnIsEmpty($('#smsOrganizationForm').find('#userNm').val())){
    			alert("사원명을 입력해주세요");
    			return;
    		}
    		searchGridSmsU("#grid_smsUser", 'btn');
    	}
    });
	//그룹등록
	$('#smsGbtn01').click(function(){
		var groupName = $('#smsGroupForm').find('#groupName').val();

		if(fnIsEmpty(groupName)) {
    		alert("그룹명을 입력해 주세요.");
    		$('#smsGroupForm').find('#groupName').focus();
    		return;
    	}
		//만약 선택된 리스트가 있다면 적용도 함께 진행
		var selectedUserList = fnSmsSelUserGridData("#grid_Sms_Sel_User");
		var saveType = fnAjaxAction2("cm/smsGroupSave.hdwp", JSON.stringify({smsMstNm:groupName, userId:'${session.userId}', gridList:selectedUserList}), 'POST');

		if(saveType > 0) {
    		alert('그룹이 저장되었습니다.');
    		//textbox 삭제
    		$('#smsGroupForm').find('#groupName').val('');
    		//combo reload
    		smsGroupComboSetting('${session.userId}');
    	}
	});
	//그룹 삭제
	$('#smsGbtn02').click(function(){
		var groupId = $('#smsGroupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("삭제할 그룹을 선택해 주세요.");
    		$('#smsGroupForm').find('#group').focus();
    		return;
    	}
  		//삭제하시겠습니까?
  		if(!confirm("[" + $('#smsGroupForm').find('#group option:selected').text() + "]그룹을 삭제하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction("cm/smsGroupDelete.hdwp", {smsMstCd:groupId, userId:'${session.userId}'});
  		if(saveType > 0) {
    		alert('그룹이 삭제되었습니다.');
    		//combo reload
    		smsGroupComboSetting('${session.userId}');
    	}
	});
	//그룹 적용
	$('#smsGbtn03').click(function(){
		var groupId = $('#smsGroupForm').find('#group option:selected').val();
  		if(fnIsEmpty(groupId)) {
    		alert("적용할 그룹을 선택해 주세요.");
    		$('#smsGroupForm').find('#group').focus();
    		return;
    	}
  		//적용할 선택 사원 목록 가져오기
  		var selectedUserList = fnSmsSelUserGridData("#grid_Sms_Sel_User");
  		if(selectedUserList.length < 1) {
  			alert("저장할 사원목록이 없습니다.");
  			return;
  		}
  		//적용하시겠습니까?
  		if(!confirm("[" + $('#smsGroupForm').find('#group option:selected').text() + "]그룹에 적용하시겠습니까?"))
  			return;

  		var saveType = fnAjaxAction2("cm/smsGroupUserSave.hdwp", JSON.stringify({smsMstCd:groupId, userId:'${session.userId}', gridList:selectedUserList}), 'POST');
		if(saveType > 0) {
    		alert('그룹이 적용되었습니다.');
    	}
	});
	$('#smsRightBtn').click(function() {
		smsMoveBtn('right');
	});
	$('#smsLeftBtn').click(function() {
		smsMoveBtn('left');
	});
	//
	$('#hSendTime1').on("change keyup paste", function(){
		$(this).val($(this).val().replace(/[^0-9]/gi, ""));
	});
	$('#hSendTime2').on("change keyup paste", function(){
		$(this).val($(this).val().replace(/[^0-9]/gi, ""));
	});
	//예약발송메세지 전체 삭제
	$('#smsGbtn07').click(function(){
		//db send
		if(!confirm("예약문자 발송건을 모두 삭제하시겠습니까?"))
			return;
		var value = fnAjaxAction("cm/deleteSmsAllReLst.hdwp", {smsId:$('#smsForm').find('#smsId').val()});
		if(Math.abs(value) > 0)
			alert("예약문자가 삭제되었습니다.");
	});
	//조직도 체크박스 저장
  	$('#smsLbtn02').click(function(){
		//조직도 체크박스 여부
  		var chekItems = AUIGrid.getCheckedRowItems("#grid_smsOrganization");
		if(chekItems.length <= 0) {
			alert("체크된 부서가 없습니다.");
			return;
		}
		//부서 콤보
		var parentCode = $('#smsOrganizationForm').find('#deptCode').val();
		var deptMstNm = $('#smsOrganizationForm').find('#deptMstNm').val();
		if(fnIsEmpty($.trim(deptMstNm))) {
			alert("텍스트박스에 조직도 그룹명을 입력해주세요.");
			$('#smsOrganizationForm').find('#deptMstNm').focus();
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
    		$('#smsOrganizationForm').find('#deptMstNm').val("");
    		fnSmsDeptGroupCombo(2);
    	}
  	});
    //조직도 체크박스 삭제
  	$('#smsLbtn03').click(function(){
  		var deptMstCd = $('#smsOrganizationForm').find('#deptMstCd').val();
  		var mstCode = deptMstCd.split("ㅹ");

  		if(fnIsEmpty($.trim(mstCode[0]))) {
  			alert("삭제할 조직도그룹의 정보가 확인되지 않습니다.");
  			return;
  		}
  		var dMstNm = $('#smsOrganizationForm').find('#deptMstCd option:selected').text();
		if(!confirm("["+ dMstNm +"] 조직도그룹을 삭제하시겠습니까?"))
			return;

  		var rValue = fnAjaxAction2("cm/deleteAlertDeptGroup.hdwp", JSON.stringify({deptMstCd:mstCode[0], userId:'${session.userId}'}), 'POST');
  		if(rValue > 0) {
    		alert("["+ dMstNm +"] 조직도 그룹이 삭제되었습니다.");
    		//조직도그룹 콤보 재조회
    		fnSmsDeptGroupCombo(2);
    	}
  	});
    //부서별보기
    $('#smsGbtn08').click(function(){
    	if($(this).html() == "부서보기") {
    		AUIGrid.setGroupBy("#grid_Sms_Sel_User", ["deptName"]);
    		$(this).html("사원보기");
    	} else {
    		AUIGrid.setGroupBy("#grid_Sms_Sel_User", []);
    		$(this).html("부서보기");
    	}
    });
}
//선택된 사원들 데이터 가져오기
function fnSmsSelUserGridData(gridId) {
	chkSmsDeptView([]);
	var gData = AUIGrid.getGridData(gridId);
	chkSmsDeptView(["deptName"]);
	return gData;
}
function chkSmsDeptView(data) {
	if($("#smsGbtn08").html() == "사원보기" )
		AUIGrid.setGroupBy("#grid_Sms_Sel_User", data);
}
//버튼 좌우 이동
function smsMoveBtn (type) {
	//수정할때는 풀어야 함.... ㅜ
	chkSmsDeptView([]);

	var leftSmsOG = "#grid_smsOrganization";
	var leftSmsUG = "#grid_smsUser";
	var rightSmsUG = "#grid_Sms_Sel_User";
	switch(type) {
		case "right":
			//조직도 체크된 리스트 조회
			var checkedsmsOL = AUIGrid.getCheckedRowItems(leftSmsOG);
			var r_data = [];
			if(checkedsmsOL.length > 0) {
				var gridList = [];
				for(var i=0; i<checkedsmsOL.length; i++)
					gridList.push({deptCode:checkedsmsOL[i].item.deptCode});
				r_data = fn_search_grid_add("cm/selectSelUserList.hdwp", rightSmsUG, {gridList:gridList});
			}
			//왼쪽 사원목록에 체크된 사원들
			var checkedUL = AUIGrid.getCheckedRowItems(leftSmsUG);
			//조직도 선택된 사원목록과 합침
			if(checkedUL.length > 0) {
				var rn = r_data.length;
				for(var i in checkedUL)
					r_data[rn++] = checkedUL[i].item;
			}
			if(r_data.length == 0) {
				alert("이동할 데이터가 없습니다.");
				AUIGrid.setAllCheckedRows(leftSmsOG, false);
				AUIGrid.setAllCheckedRows(leftSmsUG, false);
				$('#smsOrganizationForm').find('#deptMstCd').val("");
				chkSmsDeptView(["deptName"]);
				return;
			}
			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rightSmsUG, r_data, 'last');
			//오른쪽에 Grid의 전체 리스트
			var itemsR = AUIGrid.getGridData(rightSmsUG);
			//중복제거
			AUIGrid.setGridData(rightSmsUG, uniqueArray(itemsR, "userId"));
			//체크박스 전체 없앰
			AUIGrid.setAllCheckedRows(leftSmsOG, false);
			AUIGrid.setAllCheckedRows(leftSmsUG, false);
			$('#smsOrganizationForm').find('#deptMstCd').val("");
			break;
		case "left":
			//선택된 사원 제거
			AUIGrid.removeCheckedRows(rightSmsUG);
			break;
		default :
			break;
	}
	//수정할때는 풀어야 함.... → 다시 원래대로
	chkSmsDeptView(["deptName"]);
}
function searchGridSmsU (grid, type, value) {
	if(type == 'grid') {
		//deptCode로 조회
		fn_search_grid_data("cm/selectUserList.hdwp", grid, {deptCode:value});
	} else
		fn_search_grid_data("cm/selectUserList.hdwp", grid, {userNm:$('#smsOrganizationForm').find('#userNm').val()});
}
//호출 페이지에 SMS 정보 리셋
function smsReset () {
	//$('#smsForm').find('#smsId').val("");
	AUIGrid.setGridData("#grid_Sms_Sel_User", []);
	//sms메세지
	$('#smsGroupForm').find('#smsMsg').val("");
	smsMsgSetting();
	//발송예약시간
	$('#smsGroupForm').find('#hSendTimeCheck').prop('checked', false);
	sendTimeCheck();
}
//호출 페이지에 SMS 정보 삭제
function smsInfoDeleteData () {
	return {saveType:'noData', smsId:$('#smsForm').find('#smsId').val()};
}
function fnLPad (value, c, num) {
	var addV = "";
	if(value.length < num) {
		var cnt = num - value.length;
		for(var i=0; i<cnt; i++)
			addV + 'c';

		value = c + value;
	}
	return value;
}
function checkData () {
	//시간이 현재보다 이전인지 확인
	if($('#hSendTimeCheck').is(":checked")) {
		var selDate = $('#hSendDate').val();
		$('#hSendTime1').val(fnLPad($('#hSendTime1').val(), '0', 2));
		$('#hSendTime2').val(fnLPad($('#hSendTime2').val(), '0', 2));
		selH = $('#hSendTime1').val();
		selM = $('#hSendTime2').val();

		if(fnIsEmpty($.trim(selDate))) {
			alert("날짜가 선택되지 않았습니다.");
			$('#hSendDate').fucos();
			return false;
		}
		if(fnIsEmpty($.trim(selH)) || $.trim(selH).length>2 || parseInt($.trim(selH))>23) {
			alert("시간을 입력해 주세요.");
			$('#hSendTime1').focus();
			return false;
		}
		if(fnIsEmpty($.trim(selM)) || $.trim(selM).length>2 || parseInt($.trim(selM))>59) {
			alert("시간을 입력해 주세요.");
			$('#hSendTime2').focus();
			return false;
		}
		if(parseInt($.trim(selH)) == 0 && parseInt($.trim(selM)) == 0) {
			alert("0시는 입력할 수 없습니다.");
			$('#hSendTime1').focus();
			return false;
		}
		var selTotD = selDate + selH + selM;
		var now = new Date();
		now = new Date(Date.parse(now) + 1000 * 60 * 30);
		var nowAll = fnGetToday(0,0) + fnLPad(now.getHours().toString(), '0', 2) + fnLPad(now.getMinutes().toString(), '0', 2);
		if(nowAll.replace(/-/g, '') > selTotD.replace(/-/g, '')) {
			alert("예약발송은 현재시간에서 30분 이후부터 전송 가능합니다.");
			if($('#smsDiv').css('display') == 'none')
				smsDivSetting(true);
			$('#hSendTime1').focus();
			return false;
		}
	}
	return true;
}
//부모 창 저장 이벤트
function smsInfoSaveData () {
	if(!checkData())
		return {saveType:"noVali"};

	var smsInfoSaveData = [];
	//저장할 선택 사원들 목록 가져오기
	var selectedUserList = fnSmsSelUserGridData("#grid_Sms_Sel_User");
	//선택 사원이 없을 경우 적용안함
	if(selectedUserList.length < 1) {
		smsInfoSaveData = {saveType:"noData", smsId:$('#smsForm').find('#smsId').val()};
	} else {
		//저장할 데이터 중에서 전화번호가 없는 경우체크
		var chckCol = ["hDestPhone"];
		if(gridValidationCheck("#grid_Sms_Sel_User", chckCol))
			return {saveType:"noVali"};

		if(fnIsEmpty($('#smsMsg').val())) {
			alert("메세지를 작성해주십시오.");
			if($('#smsDiv').css('display') == 'none')
				smsDivSetting(true);
			$('#smsMsg').focus();
			smsInfoSaveData = {saveType:"noVali"};

		} else {
			var selectedUserList = fnSmsSelUserGridData("#grid_Sms_Sel_User");
			smsInfoSaveData = {
				saveType:"save",
				smsMsg:$('#smsMsg').val(),
				hMsgType:$(':input:radio[name=hMsgType]:checked').val(),
				hMsgByte:$('#hMsgByte').val(),
				hSendTime:$('#hSendDate').val()+$('#hSendTime1').val()+$('#hSendTime2').val(),
				smsSe:$('#smsForm').find('#smsSe').val(),
				smsId:$('#smsForm').find('#smsId').val(),
				gridList:selectedUserList
			};
		}
	}
	return smsInfoSaveData;
}
//div height
function smsDivSetting (value) {
	//최초 화면 개시
	/*if(!value) {
		cm0601Init();
		return;
	}*/
	if($('#smsDiv').css('display') == 'block') {
		$('#smsDiv').hide();
	} else {
		$('#smsDiv').css('height', 760);
		$('#smsDiv').show(0, gridResize);
	}
	$('.subLeft').css('height', $('.subRightCon').height());
}
$(function(){
	cm0601Init();

	$('#smsMsg').on("change keyup paste", function(){
		smsMsgSetting();
	});
});
function smsMsgSetting() {
	var str = $('#smsMsg').val();
	var byteNum=0;
	var cut = 0;
	for(i=0; i<str.length; i++) {
		byteNum += (str.charCodeAt(i)>127)?2:1;
		if(byteNum > 2000) {
			alert("최대 2,000byte까지 가능합니다.");
			$('#smsMsg').val(str.substring(0, i));
			$('#hMsgByte').val(byteNum - ((str.charCodeAt(i)>127)?2:1));
			return;
		}
	}
	$('#hMsgByte').val(byteNum);
	if(byteNum < 80)
		$("#hMsgType1").prop('checked',true);
	else
		$("#hMsgType2").prop('checked',true);
}
//발송예약시간 체크
function sendTimeCheck(){
	if($('#hSendTimeCheck').is(":checked")) {
		$('#hSendTime1').attr("readonly", false);
		$('#hSendTime2').attr("readonly", false);
		$('#hSendDate').val(fnGetToday(0,0));
		$('#hSendTime1').val('23');
		$('#hSendTime2').val('59');
		$('#hSendDate').datepicker("option", "disabled", false);
	} else {
		$('#hSendTime1').attr("readonly", true);
		$('#hSendTime2').attr("readonly", true);
		$('#hSendDate').val("");
		$('#hSendTime1').val("");
		$('#hSendTime2').val("");
		$('#hSendDate').datepicker("option", "disabled", true);
	}
}
</script>
<div id="leftOrg" class="w35p" style="width: 36% !important;">
	<form id="smsOrganizationForm" name="smsOrganizationForm" onsubmit="return false;">
		<article class="subConStit2">
			<div style="float: left; width: 50%">
				<h6>문자발송관리</h6>
			</div>
			<div style="float: left; width: 50%" align="right">
				<button id="smsLbtn01" class="tbBtn">조회</button>
			</div>
		</article>
		<table class="tb02 mgT20 mgB5">
			<tr>
			<th class="wd26p">부서</th>
		    <td>
		    	<select id="deptCode" name="deptCode" class="w100p"></select>
		    </td>
		    <th class="wd25p">사원</th>
		    <td>
		    <input type="text" id="userNm" name="userNm" class="w100p"/>
		    </td>
		  	</tr>
		  	<tr>
		  	<th>조직도그룹</th>
		  	<td colspan="3">
		  	<select id="deptMstCd" name="deptMstCd" class="wd24p"></select>
		  	<input type="text" id="deptMstNm" name="deptMstNm" class="wd20p"/>
		  	<button id="smsLbtn02" class="tbBtn" type="button">저장</button>
		  	<button id="smsLbtn03" class="tbBtn" type="button">삭제</button>
		  	</td>
		  	</tr>
		</table>
		<h6>조직도</h6>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_smsOrganization" class="mgT5 w100p gridResize" style="height:320px;"></div>
	</form>
	<form id="smsUserForm" name="smsUserForm" onsubmit="return false;">
		<div style="margin-top: 5px;">
			<h6>사원 조회</h6>
		</div>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_smsUser" class="mgT5 w100p gridResize" style="height:225px;"></div>
	</form>
</div>

<div class="w5p" style="width: 6% !important; text-align:center; position:relative; margin-top:300px;">
	<div id="tbBtnBox">
		<div>
			<button id="smsRightBtn" class="raBtn raBtn10">></button>
		</div>
		<br>
		<div>
			<button id="smsLeftBtn" class="raBtn raBtn10"><</button>
		</div>
	</div>
</div>

<div class="w55p" style="width: 58% !important; float:right;">
	<form id="smsGroupForm" name="smsGroupForm" onsubmit="return false;">
		<article class="subConStit2">
			<div style="float: left; width: 15%">
				<h6>그룹관리</h6>
			</div>
			<div style="float: left; width: 85%" align="right">
				<input type="text" id="groupName" name="groupName" class="w50p"/>
				<button id="smsGbtn01" class="tbBtn">추가</button>
				<button id="smsGbtn02" class="tbBtn">삭제</button>
				<button id="smsGbtn03" class="tbBtn">적용</button>
			</div>
		</article>
		<table class="tb02 mgT20 mgB5">
			<tr>
		    <th class="wd80">그룹</th>
		    <td>
		    	<select id="group" name="group" class="wd250"></select>
		    </td>
		  	</tr>
		</table>
		<table class="tb02 mgT5 mgB5">
			<tr>
			<th class="wd80">문자발송구분</th>
			<td class="wd250">
		 		<input type="radio" id="hMsgType1" name="hMsgType" class="inputCheck" value="Y" checked>단문SMS byte
		 		<input type="radio" id="hMsgType2" name="hMsgType" class="inputCheck" value="N">장문MMS 2000byte
			</td>

			</tr>
			<tr>
			<th class="wd80">작성글자수</th>
			<td>
		 		<input type="text" id="hMsgByte" name="hMsgByte" readonly="readonly"/>&nbsp;byte
		 	</td>
			</tr>
			<tr>
			<th class="wd80">발송예약시간</th>
			<td>
			 	<input type="checkbox" name="hSendTimeCheck" id="hSendTimeCheck" onclick="sendTimeCheck()"/>
				<div class="dateBox wd130">
					<input type="text" name="hSendDate" id="hSendDate" readonly="readonly" class="wd100"/>
			 	</div>
			 	<input type="text" name="hSendTime1" id="hSendTime1" readonly="readonly" class="wd30"/>&nbsp;:
			 	<input type="text" name="hSendTime2" id="hSendTime2" readonly="readonly" class="wd30"/>
			 	<div id="resDiv">
			 		<button id="smsGbtn07" class="tbBtn mgL5">예약발송 전체 삭제</button>
			 	</div>
			</td>
			<tr>
			<th class="wd80" rowspan="3">문자발송메세지</th>
			<td>
				<textarea style="height: 100px !important; min-height: 100px;" name="smsMsg" id="smsMsg"></textarea>
			</td>
			<tr>
		</table>
	</form>
	<form id="smsSelUserForm" name="smsSelUserForm" onsubmit="return false;">
		<h6>선택사원조회</h6>
		<button id="smsGbtn08" class="tbBtn fR">부서보기</button>
		<div id="grid_Sms_Sel_User" class="mgT5 w100p gridResize" style="height:375px;"></div>
	</form>
</div>

