<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
var vloltFileObj;
var managtFileObj;
var FileObj;
var fileBtnArray;

$(document).ready(function() {
	//점검항목
	var diaryChckIemLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P18"});
	jsonComboForm("diaryChckIem", null, null,"sc0201MDetailForm", diaryChckIemLst); //점검항목
	//항목 조회조건 추가 211122 강서하
	jsonComboForm("diaryChckIem", null, null,"sc0201MSeachForm", diaryChckIemLst); //점검항목

	//점검일자 조건 달력
	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(1,0));
	$('#searchDate2').val(fnGetToday(0,0));

    //점검유형코드
    	const BRAND_TEAM_DIV_BY_ROLE_NO = {
    		BABY :
    			{
    				// 유아휴게실 권한
    				roleNo : 6,
    				list : [
    		        		 {  code : 'P06017',
    		        			 codeName : '유아휴게실'
    						 }
    				]
    			},
    		JASMONE :
    			{
    				// 자스민 권한
    				roleNo : 7,
    					list : [
    			        		 {  code : 'P06018',
    			        			 codeName : '자스민'
    							 }
    					]
    			},
                ALL : {
                    roleNo: 8,
                },
    			OTHER_LAYER_BABY_DUPLICATION :
    			{
    				// 타층 + 유아휴게실 - 중복권한
    				roleNo : 9,
    				list : [
    		        		 {  code : 'P06009',
    		        			 codeName : '타층'
    						 },
    		        		 {  code : 'P06017',
    							 codeName : '유아휴게실'
    						 }
    				]
    			},
    			FOOD :
    			{
    				// 식품팀 권한
    				roleNo : 17,
    				exceptList : [
    				        		 'P06017'
    				              ]
    			},
    			OTHER_LAYER :
    			{
    				// 타층 권한
    				roleNo : 21,
    				list : [
    		        		 {  code : 'P06009',
    		        			 codeName : '타층'
    						 }
    				]
    			},
    	};

    	let brandTeamList = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P06"});//팀구분
    	if('${session.roleNo}' == 6){
    		// 유아 휴게실
    		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.BABY.list;
    	}else if('${session.roleNo}' == 7){
    		// 자스민
    		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.JASMONE.list;
    	}else if('${session.roleNo}' == 8) {
            // 식품 + 유아휴게실 == 전체
            brandTeamList = brandTeamList;
        } else if('${session.roleNo}' == 9){
    		// 타층 + 유아휴게실
    		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.OTHER_LAYER_BABY_DUPLICATION.list;
    	}else if('${session.roleNo}' == 17){
    		//식품
    		brandTeamList = brandTeamList.filter(function(data) {
    			const list =  BRAND_TEAM_DIV_BY_ROLE_NO.FOOD.exceptList;
    			return  !list.includes(data.code);
    		});
    	}else if('${session.roleNo}' == 21){
    		//타층
    		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.OTHER_LAYER.list;
    	}

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0201MSeachForm');

    // 3개이상 전체 조회 가능, 2개 이하면은 각각만됨.
    	const NONOrNotbrandTeamComboParam = brandTeamList.length < 3 ? "NON" : "ALL"

	//해당점 콤보 셋팅
	jsonComboForm("brofc", null, null,"sc0201MDetailForm", returnValue.nbrofcLst); //점
    jsonComboForm("brofc", "${session.brofc}", "NON","sc0201MSeachForm", filterByRole(returnValue.nbrofcLst)); //점
    jsonComboForm("brandTeam", null, NONOrNotbrandTeamComboParam ,"sc0201MSeachForm", brandTeamList);
	//초기화
	initGridSc0201M(diaryChckIemLst);
	sc0201MbtnEvent();

	//기본자동조회
	$('#sc0201MBtn01').click();
	$("#sc0201MdetailDiv").hide();

	//연구소가 아니면 엑셀 버튼 없음
	if('${session.labSeYn}' != 'Y') {
		$('#sc0201MBtn99').hide();
	}
	//점검유형코드
	if('${session.roleNo}'==7){
		if('${session.brofc}' != 'null' && '${session.brofc}' != ""){
			$('#sc0201MSeachForm').find('#brofc').prop('disabled', true);
		}
	}

    function filterByRole(brofcList = []) {
            const brofc = "${session.brofc}";
            if (isExceptionCase(brofc)) {
                return brofcList;
            }

            const role = '${session.roleNo}';
            if (!needFilter(role)) {
                return brofcList;
            }

            return brofcList.filter(item => brofc === item.code);
        }

        function isExceptionCase(brofc) {
            // 사용자 점포 없을 시
            return brofc == null || brofc === 'null' || brofc.trim() === "";
        }

        function needFilter(role) {
            const roleList = Object.values(BRAND_TEAM_DIV_BY_ROLE_NO).map(item => item.roleNo);
            return roleList.includes(Number(role));
        }
});
function initGridSc0201M (diaryChckIemLst) {
	var diaryChckIemLst = diaryChckIemLst;
	var columnLayout = [{
		dataField : "diaryChckIdx",
		headerText : "일일점검key",
		visible : false
	},{
		dataField : "brofc",
		headerText : "해당점코드",
		visible : false
	},{
		dataField : "brofcNm",
		headerText : "해당점",
		width : 85
	},{
		dataField : "diaryChckDt",
		headerText : "점검일자",
		width : 90
	},{
		dataField : "diaryChckId",
		headerText : "점검자아이디",
		visible : false
	},{
		dataField : "diaryChckNm",
		headerText : "점검자",
		width : 85
	},{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbLft"
	},{
		dataField : "brandTeamNm",
		headerText : "브랜드팀명",
		style : "tbLft",
		width : 70
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		style : "tbLft"
	},{
		dataField : "diaryChckIem",
		headerText : "항목",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in diaryChckIemLst) {
				if(diaryChckIemLst[i]["code"] == value) {
					retStr = diaryChckIemLst[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		}
	},{
		dataField : "violt",
		headerText : "점검내용",
		style : "tbLft"
	},{
		dataField : "violtFileId",
		headerText : "위반내역파일ID",
		visible : false
	},{
		dataField : "fileId",
		headerText : "첨부파일ID",
		visible : false
	},{
		dataField : "managt",
		headerText : "확인내용",
		style : "tbLft"
	},{
		dataField : "managtFileId",
		headerText : "조치사항파일ID",
		visible : false
	},{
		dataField : "tkawyState",
		headerText : "진행상태코드",
		visible : false
	},{
		dataField : "managtNm",
		headerText : "개선자",
		width : 85,
	},{
		dataField : "tkawyStateNm",
		headerText : "현황",
		width : 90,
	},{
		dataField : "smsId",
		headerText : "문자전송ID",
		visible : false
	},{
		dataField : "alertId",
		headerText : "알림ID",
		visible : false
	},{
		dataField : "apprId",
		headerText : "결재ID",
		visible : false
	},{
		dataField : "createId",
		headerText : "작성자아이디",
		visible : false
	},{
		dataField : "managtDate",
		headerText : "일자",
		width : 90
	},{
		dataField : "drtoprYn",
		headerText : "그린푸드여부",
		visible : false,
		width : 90
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		softRemoveRowMode : false,
		copyDisplayValue : true,
		noDataMessage:"표시할 내용이 없습니다."
	};
	AUIGrid.create("#grid_sc0201M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_sc0201M", "cellClick", function({ item }) {
        if (!item) {
            return;
        }
        //결제페이지 조회, div show
        var divVal = $('#sc0201MdetailDiv').css('display');
        fn_form_bind("sc0201MDetailForm", item);

        if(divVal === 'none') {
            $("#sc0201MdetailDiv").show();
        }
        const {isImageRequired, inspectionDetail} = item;
        if (isImageRequired === 'Y' && inspectionDetail) {
            document.querySelector("#imageTitle").classList.add("ensTh");
            document.querySelector("#violt").placeholder = inspectionDetail;
        }
        if (isImageRequired !== 'Y') {
            document.querySelector("#imageTitle").classList.remove("ensTh");
            document.querySelector("#violt").placeholder = "";
        }

		//*************확인부분*****************
		//파일 리셋 후 업로드
		if(!!vloltFileObj) {
            vloltFileObj.reset();
        }
		if(!!managtFileObj) {
            managtFileObj.reset();
        }
		if(!!FileObj) {
            FileObj.reset();
        }
		initSc0201MFile();

		var auth = false;
		var type = false;
        const {diaryChckId, brofc} = item;
		if(diaryChckId == '${session.userId}' || $('#loginLabSeYn').val() === 'Y') {
            auth = true;
        } else if($('#loginBrofc').val() === brofc) {
            type = true;
        }
		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:auth 		//수정버튼 권한
		});

		//파일
		$('#subWrapFile').disabled(false);
		$('#subWrapFile').find('.ui-datepicker-trigger').show();
		$('#fileManageDiv3').find('.ajax-file-upload-progress').show();
		$('#fileManageDiv3').find('.ajax-upload-dragdrop').show();
		fileBtnArray = $('#fileManageDiv3').find('.ajax-file-upload-red');
		fileBtnArray.each(function() {
			if($(this).text() === '삭제'){
				$(this).show();
				$(this).css("display", "inline-block");
			}
		});
		$('#sc0201MBtn10').show(); //첨부파일 버튼 활성화

		if(type) {
            $('#sc0201MBtn08').show(); //조치사항 버튼 활성화
        }

		var arrPop = [];
		if(auth) {
            arrPop = [1,3];
        }

		if('${session.labSeYn}' != 'Y') {
            $('#apprArtice').hide();
        } else {
            arrPop.push(2);
        }
		if(arrPop.length > 0) {
            fnSc0201MpopUpSet(arrPop);
        }
	});

}

//팝업 디테일
function fnSc0201MpopUpSet(arrPop) {
	//결재페이지의 오른쪽 목록 다시 불러오기
	for(var i in arrPop) {
		var name = "";
		switch (arrPop[i]) {
		case 1:
			name = "alert";
			break;
		case 2:
			name = "appr";
			break;
		case 3:
			name = "sms";
			break;
		}
		$('#'+name+'Form').find('#'+name+'Id').val($('#sc0201MDetailForm').find('#'+name+'Id').val());

		if($("#sc0201MDiv").find('#'+name+'Div').prop("class") === "acoBtn" ) {
			switch (name) {
			case "appr":
				apprDetailChange();
				break;
			case "alert":
				searchAlertInfoUser();
				break;
			case "sms":
				searchSmsInfoUser();
				break;
			}
		}
	}
}

function initSc0201MFile () {
	var vloltFileOptions = fileUploadOpt("sc0201MDetailForm", "violtFileId", "fileuploader");
	vloltFileObj  = $("#fileuploader").uploadFile(vloltFileOptions);
	var managtFileOptions = fileUploadOpt("sc0201MDetailForm", "managtFileId", "fileuploader2");
	managtFileObj = $("#fileuploader2").uploadFile(managtFileOptions);
	var fileOptions = fileUploadOpt("sc0201MDetailForm", "fileId", "fileuploader3");
	FileObj  = $("#fileuploader3").uploadFile(fileOptions);
}

function searchGridSc0201M (grid) {
	//메인에서 알림 클릭하고 넘어왔을 때 최초 조회용
	var strBrofc = $('#sc0201MSeachForm').find('#brofc').val();
	if(!fnIsEmpty($.trim($('#countAlertYn').val()))) {
		$("#searchDate1").val("");
		$("#searchDate2").val("");
		$('#sc0201MSeachForm').find('#brofc').val("");
	}
	var type = $('#sc0201MSeachForm').find('#brofc').prop('disabled');
	if(type) {
        $('#sc0201MSeachForm').find('#brofc').prop('disabled',false);
    }
	fn_search_grid("sc/selectScDiatyChckList.hdwp", "sc0201MSeachForm", grid);
	$('#sc0201MSeachForm').find('#brofc').prop('disabled',type);

	//메인에서 최초 조회용 후 empty????? HOW????
	if(!fnIsEmpty($.trim($('#countAlertYn').val()))) {
		$('#countAlertYn').val("");
		$('#searchDate1').val(fnGetToday(1, 0));
		$('#searchDate2').val(fnGetToday(0, 0));
		$('#sc0201MSeachForm').find('#brofc').val(strBrofc);
	}
}

function sc0201Msave (data, type) {
	let url = "sc/sc0201MTempSave.hdwp";
	if(type === 'save') {
        url = "sc/sc0201MSave.hdwp";
    }
	if(type === 'managt') {
        url = "sc/updateSc0201Mmanagt.hdwp";
    }

	if(type !== 'managt') {
		//SMS정보
		data.cm06VO = smsInfoSaveData();
		//문자발송, 알림....? sms msg가 입력되지 않음.
		if(data.cm06VO.saveType == "noVali") {
            return;
        }
		//알림정보
		data.cm07VO = alertInfoSaveData();
	}
	//userid
	data.userId = "${session.userId}";

	const saveType = fnAjaxAction2(url, JSON.stringify(data),'POST');
	if(saveType > 0) {
		if(type === 'save') {
            alert("상신되었습니다.");
        } else if (type === 'managt') {
            alert("확인내용이 등록되었습니다.");
        } else {
            alert("저장이 완료되었습니다.");
        }

		$('#sc0201MBtn01').click();

		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:false 		//수정버튼 권한 없음
		});
		//fnViewPage('sc/sc0201M.hdwp', 'contents', {saveType:'saveSearch'});
	}
}

function sc0201MbtnEvent () {
	var viewMode = "view";
	//조회
	$('#sc0201MBtn01').click(function() {
		searchGridSc0201M('#grid_sc0201M');
		$("#sc0201MdetailDiv").hide();
		$("#sc0201MSeachForm").find("#countAlertYn").val('');// 메인화면 카운트알람 초기화
	});
	//등록
	$('#sc0201MBtn02').click(function(){
		fnViewPage('sc/sc0201I.hdwp', 'sc0201MDiv', null);
	});
	//삭제
	$('#sc0201MBtn06').click(function(){
		if(!confirm("삭제하시겠습니까?")) {
            return;
        }

		//디테일단 삭제
		var data = $("#sc0201MDetailForm").serializeFormJSON();

		//결재가 진행중인 데이터
		if(!cmnApprLineDtlCheck("sc0201MDetailForm")) {
            return;
        }


		var saveType = fnAjaxAction("sc/scDiaryChckDelete.hdwp",data);

		if(saveType > 0) {
			//목록에서도 삭제
			AUIGrid.removeRow("#grid_sc0201M","selectedIndex");
			//디테일단 숨기기
			$("#sc0201MdetailDiv").hide();
			alert("삭제되었습니다.");
		}
	});

	//결재
	$('#sc0201MBtn04').click(function() {
		//저장 validation check
		if(formValidationCheck("sc0201MDetailForm")) {
            return;
        }

		let saveData = $("#sc0201MDetailForm").serializeFormJSON();

        const isImageRequired = document.querySelector("#imageTitle").classList.contains("ensTh");
        const uploadedImages = document.querySelector("#fileuploaderOutput div");

        if (isImageRequired && !uploadedImages) {
            alert("사진(이미지) 첨부는 필수입니다.");
            return;
        }

		//결재정보
        saveData.cm11VO = apprLineDtlSaveData();
        const {cm11VO} = saveData;
        const {saveType} = cm11VO;

		if(saveType === 'noData' || saveType === 'noEdit') {
            return;
        }

		if(!confirm("결재라인이 지정되어있습니다.\n 저장하시겠습니까?")) {
            return;
        }

		//진행상태 → 상신
        saveData.tkawyState = 'P19003';

		vloltFileObj.callBack = function() {
            managtFileObj.startUpload();
        };
		managtFileObj.callBack = function() {
            sc0201Msave(saveData, 'save');
        };
		//첨부파일 추가
		FileObj.callBack = function() {
            vloltFileObj.startUpload();
        };
		FileObj.startUpload();
	});

	//저장
	$('#sc0201MBtn07').click(function() {
		//결재가 진행중인 데이터
		if(!cmnApprLineDtlCheck("sc0201MDetailForm")) {
            return;
        }
        const isImageRequired = document.querySelector("#imageTitle").classList.contains("ensTh");
        const uploadedImages = document.querySelector("#fileuploaderOutput div");

        if (isImageRequired && !uploadedImages) {
            alert("사진(이미지) 첨부는 필수입니다.");
            return;
        }

		//validation 체크 없이 무조건 저장
		if(!confirm("결재라인은 저장되지 않습니다.\n 저장하시겠습니까?")) {
            return;
        }
		let saveData = $("#sc0201MDetailForm").serializeFormJSON();

		//조치사항확인 → 진행 상태값 저장
		let mgt = $('#sc0201MDetailForm').find('#managt').val();
		let fId = $('#sc0201MDetailForm').find('#managtFileId').val();
		if(fnIsEmpty($.trim($('#sc0201MDetailForm').find('#apprId').val()))) {
			if(fnIsEmpty($.trim(mgt)) && fnIsEmpty($.trim(fId))) {
                saveData.tkawyState = 'P19001';
			} else {
                saveData.tkawyState = 'P19002';
            }
		} else {
            saveData.tkawyState = 'P19003';
        }

		vloltFileObj.callBack = function() {
            managtFileObj.startUpload();
        };
		managtFileObj.callBack = function() {
            sc0201Msave(saveData, 'tempSave');
        };
		//첨부파일 추가
		FileObj.callBack = function() {
            vloltFileObj.startUpload();
        };
		FileObj.startUpload();
	});

	//수정
	$('#sc0201MBtn05').click(function(){
		//결재
		if(!cmnApprLineDtlCheck("sc0201MDetailForm"))
			return;

		//팝업..
		var arrPop = [1,3];
		if('${session.labSeYn}' == 'Y')
			arrPop.push(2);

		fnpopSet(arrPop, "sc0201MDiv", "sc0201MDetailForm", "edit", 2);

		//edit 모드
		var modeObj = $('#subWrap').viewMode({
			mode:'edit', 	//edit, view
		});

		viewMode = modeObj.getMode();

		//조치사항버튼 숨김
		$('#sc0201MBtn08').hide();
		$('#sc0201MBtn09').hide();

		//결재아이디가 있으면 임시저장 없음
		if(!fnIsEmpty($('#sc0201MDetailForm').find('#apprId').val()))
			$('#sc0201MBtn07').hide();

		//연구소가 아니면 결재 결재버튼 없음
		if('${session.labSeYn}' !== 'Y') {
			$('#apprArtice').hide();
			$('#sc0201MBtn04').hide();
		}
	});
	//팝업(결재)
    $('#apprBtn').click(function() {
    	fnpopSet([2], "sc0201MDiv", "sc0201MDetailForm", viewMode, 1);
    });
  	//팝업(알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "sc0201MDiv", "sc0201MDetailForm", viewMode, 1);
    });
  	//팝업(문자발송)
    $('#smsBtn').click(function() {
    	fnpopSet([3], "sc0201MDiv", "sc0201MDetailForm", viewMode, 1);
    });
	//조치사항등록
	$('#sc0201MBtn08').click(function(){
		//결재
		if(!cmnApprLineDtlCheck("sc0201MDetailForm"))
			return;

		//조치사항과 이미지만 열림, DIARY_CHCK_IDX 값들만 넘김
		$('#sc0201MDetailForm').find('#managt').prop('disabled', false);

		//파일
		$('#fileManageDiv2').find('.ajax-file-upload-progress').show();
		$('#fileManageDiv2').find('.ajax-upload-dragdrop').show();
		var fileBtnArray = $('#fileManageDiv2').find('.ajax-file-upload-red');
		fileBtnArray.each(function(){
			if($(this).text() == '삭제'){
				$(this).css("display","inline-block");
			}
		});

		//조치사항 저장버튼 활성화
		$('#sc0201MBtn08').hide();
		$('#sc0201MBtn09').show();
	});
	//조치사항저장
	$('#sc0201MBtn09').click(function(){
		var idx = $('#sc0201MDetailForm').find('#diaryChckIdx').val();
		if(fnIsEmpty($.trim(idx))) {
			alert("일일점검 정보의 키값를 확인할 수 없습니다.");
			return;
		}
		var mgt = $('#sc0201MDetailForm').find('#managt').val();
		var fId = $('#sc0201MDetailForm').find('#managtFileId').val();
		if(fnIsEmpty($.trim(mgt))) {
			alert("등록된 확인내용이 없습니다. 확인내용을 등록해주세요.");
			$('#sc0201MDetailForm').find('#managt').focus();
			return;
		}
		//진행상태 → 중간저장
		var data = {};
		data.managt = mgt;
		data.managtFileId = fId;
		data.diaryChckIdx = idx;
		data.update = $('#sc0201MDetailForm').find('#userId').val();
		data.labSeYn = $('#sc0201MDetailForm').find('#labSeYn').val();
		data.alertId = $('#sc0201MDetailForm').find('#alertId').val();

		managtFileObj.callBack = function(){sc0201Msave(data, 'managt');}
		managtFileObj.startUpload();
	});
	//엑셀
	$('#sc0201MBtn99').click(function(){
		AUIGrid.setProperty("#grid_sc0201M", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_sc0201M", false, {});
	});
	//첨부파일저장
	$('#sc0201MBtn10').click(function(){

		var idx = $('#sc0201MDetailForm').find('#diaryChckIdx').val();
		if(!confirm("저장하시겠습니까?")){
    		return;
    	}
		if(fnIsEmpty($.trim(idx))) {
			alert("일일점검 정보의 키값를 확인할 수 없습니다.");
			return;
		}
		var fId = $('#sc0201MDetailForm').find('#fileId').val();
		var data = {};
		data.fileId = fId;
		data.diaryChckIdx = idx;
		data.labSeYn = $('#sc0201MDetailForm').find('#labSeYn').val();
		data.userId = $('#sc0201MDetailForm').find('#userId').val();

		FileObj.callBack = function(){sc0201Mfilesave(data);}
		FileObj.startUpload();
	});
	//엔터조회 이벤트
	fn_Enter_Search("sc0201MSeachForm", "sc0201MBtn01");
}

function sc0201Mfilesave(data){
	var fileSave = fnAjaxAction2("sc/fileSave.hdwp", JSON.stringify(data),'POST');
	if(Math.abs(fileSave) > 0) {
		var rMsg = '파일저장이 완료되었습니다.';
		alert(rMsg);
	}
}
</script>

<div id="sc0201MDiv">
	<article class="subConStit">
	<h6>일일점검 조회</h6>

	<div class="tbBtnBox">
		<button id="sc0201MBtn01" class="tbBtn">조회</button>
		<button id="sc0201MBtn02" class="tbBtn">등록</button>
     	<button id="sc0201MBtn99" class="tbBtn">엑셀</button>
	</div>
	</article>
	<form id="sc0201MSeachForm" name="sc0201MSeachForm" onsubmit="return false;">
		<!-- 로그인 사용자 해당점 -->
		<input type="hidden" id="loginBrofc" name="loginBrofc" value="${session.brofc}"/>
		<input type="hidden" id="loginLabSeYn" name="loginLabSeYn" value="${session.labSeYn}"/>
		<input type="hidden" id="countAlertYn" name="countAlertYn" value="${sc02VO.countAlertYn}"/>
		<input type="hidden" id="viewRole" name="viewRole" />
		<table class="tb02 mgT5 mgB5">
			<tr>
		    <th class="wd10p">해당점</th>
		    <td>
		    <select name="brofc" id="brofc" class="wd140" disabled="disabled"></select>
		    </td>
		    <th class="wd10p">브랜드명</th>
		    <td>
		    <input type="text" id="brandNm" name="brandNm" class="wd140"/>
		    </td>
		    <th class="wd10p">항목</th>
		    <td>
		    <select id="diaryChckIem" name="diaryChckIem" class="wd140"></select>
		    </td>
		    </tr>
		    <tr>
            <th class="wd10p">구분</th>
                <td>
                    <select id="brandTeam" name="brandTeam" class="wd200"></select>
                </td>
		    <th class="wd10p">점검일자</th>
		    <td colspan="3">
				 <div class="dateBox wd120"><input type="text" id="searchDate1" name="searchDate1" class="wd90"/></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox wd120"><input type="text" id="searchDate2" name="searchDate2" class="wd90"/></div>
		    </td>
		  	</tr>
		</table>
	</form>

	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_sc0201M" class="w100p gridResize"></div>
	<div id="subWrap">
		<div class="w100p" id="sc0201MdetailDiv">
			<article class="subConStit">
			<h6>일일점검 정보</h6>
			</article>

			<form id="sc0201MDetailForm">
			<input type="hidden" id="diaryChckIdx" name="diaryChckIdx" />
			<input type="hidden" id="smsId" name="smsId" />
			<input type="hidden" id="alertId" name="alertId" />
			<input type="hidden" id="alertCl" name="alertCl" value="C" />
			<input type="hidden" id="apprId" name="apprId" />
			<input type="hidden" id="tkawyState" name="tkawyState" /> <!-- 진행상태 -->
			<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
			<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
			<table class="tb02 mgT5 mgB5">
			<tr>
		    <th>해당점</th>
		    <td>
		    	<input type="hidden" id="brofc" name="brofc"/>
		    	<input type="text" id="brofcNm" name="brofcNm" class="wd150 inputCheck" readonly="readonly"/>
			</td>
		    <th>점검자</th>
		    <td>
		    	<input type="hidden" id="diaryChckId" name="diaryChckId" class="inputCheck"/>
		    	<input type="text" id="diaryChckNm" name="diaryChckNm" readonly="readonly" class="inputCheck wd80p"/>
		    </td>
		    <th>점검일자</th>
		    <td>
				<input type="text" id="diaryChckDt" name="diaryChckDt" class="wd150 inputCheck" readonly="readonly" />
			</td>
		    </tr>
		    <tr>
		    <th>브랜드</th>
		    <td>
		    	<input type="hidden" id="brandMstCd" name="brandMstCd"/>
		    	<input type="text" id="brandNm" name="brandNm" readonly="readonly" class="wd150 inputCheck"/>
		    </td>
		    <th class="wd10p">영업신고</th>
		    <td>
		    	<input type="text" name="banKndNm" id="banKndNm" class="wd80p anAble"/>
		    </td>
		    <th class="ensTh">항목</th>
		    <td>
		    	<select id="diaryChckIem" name="diaryChckIem" class="inputCheck wd150"></select>
		    </td>
		    </tr>
		    <tr>
		    <th class="ensTh">점검내용</th>
		    <td colspan="5">
		    	<textarea class="inputCheck" id="violt" name="violt"></textarea>
		    </td>
		    </tr>
		    <tr>
		    <th id="imageTitle">이미지</th>
		    <td colspan="5">
		    	<input type="hidden" id="violtFileId" name="violtFileId"/>
				<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
				</div>
		    </td>
		    </tr>
		    <tr>
		    <th>첨부파일</th>
		    <td colspan="5">
		    	<div id="subWrapFile">
		    	<input type="hidden" id="fileId" name="fileId" value="${sc02VO.fileId}"/>
		    	<input type="hidden" id="fileSe" name="fileSe" value="SC02"/>
				<div id="fileManageDiv3">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader3">파일추가</div>
					<div id="fileuploader3Output"></div>
				</div>
				<div id="sc0201Mbtn3">
				<button type="button" id="sc0201MBtn10" class="tbBtn" style="float: right;">저장</button>
				</div>
				</div>
		    </td>
		    </tr>
		    <tr>
		    <th>개선자</th>
		    <td>
		    	<input type="hidden" id="managtId" name="managtId"/>
		    	<input type="text" id="managtNm" name="managtNm" readonly="readonly"/>
		    </td>
		   <th> </th>
		    <td colspan="3">
		         <input type="hidden" id="managtDate" name="managtDate" readonly="readonly"/>
		    </td>
		    </tr>
		    <tr>
		    <th class="ensTh">확인내용</th>
		    <td colspan="5">
		    	<textarea class="inputCheck" id="managt" name="managt"></textarea>
		    </td>
		    </tr>
		    <tr>
		    <th>이미지</th>
		    <td colspan="5">
		    	<input type="hidden" id="managtFileId" name="managtFileId"/>
				<div id="fileManageDiv2">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader2">파일추가</div>
					<div id="fileuploader2Output"></div>
				</div>
		    </td>
		    </tr>
			</table>
			</form>

			<!-- SMS -->
			<article id="smsArtice">
				<div class="w100p mgT10">
					<div id="smsBtn" class="alertBtn">문자발송</div>
					<form id="smsForm" onsubmit="return false;">
						<input type="hidden" id="smsSe" name="smsSe" value="SC02"/>
						<input type="hidden" id="smsId" name="smsId"/>
					</form>
				</div>
				<div id="smsDiv"></div>
			</article>
			<!-- 알람 -->
			<article id="alertArtice">
				<div class="w100p mgT10">
					<div id="alertBtn" class="alertBtn">알림</div>
					<form id="alertForm" onsubmit="return false;">
					<input type="hidden" id="alertSe" name="alertSe" value="SC02"/>
					<input type="hidden" id="alertCl" name="alertCl" value="C"/>
					<input type="hidden" id="alertId" name="alertId" value=""/>
					<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
				</form>
				</div>
				<div id="alertDiv"></div>
			</article>

			<!--결재페이지 펼침 -->
			<article id="apprArtice">
				<div class="w100p mgT10">
					<div id="apprBtn" class="alertBtn">결재</div>
					<form id="apprForm" onsubmit="return false;">
						<input type="hidden" id="apprSe" name="apprSe" value="SC02"/>
						<input type="hidden" id="apprId" name="apprId"/>
					</form>
				</div>
				<div id="apprDiv"></div>
			</article>

			<article class="subConStit">
			<div class="tbBtnBox">
				<div id="sc0201Mbtn1">
					<button type="submit" id="sc0201MBtn05" class="tbBtn">수정</button>
					<button type="submit" id="sc0201MBtn08" class="tbBtn">확인내용등록</button>
					<button type="submit" id="sc0201MBtn09" class="tbBtn">확인내용저장</button>
				</div>
				<div id="sc0201Mbtn2">
					<button type="submit" id="sc0201MBtn07" class="tbBtn">저장</button>
					<button type="submit" id="sc0201MBtn04" class="tbBtn">결재</button>
					<button type="submit" id="sc0201MBtn06" class="tbBtn">삭제</button>
				</div>
			</div>
			</article>
		</div>
	</div>
</div>