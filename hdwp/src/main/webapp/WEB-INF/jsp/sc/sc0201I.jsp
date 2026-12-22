<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>

<style type="text/css">
    /* 파일업로드 class 재정의 */
    .ajax-file-upload-progress {
        width: 17%;
    }
</style>

<script type="text/javascript">
var vloltFileObj2;
var FileObj2;

$(document).ready(function() {
	fnpopSet([1,3], "sc0201IDiv", "sc0201ISaveForm", "edit", 2);

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0201IBrandForm');

	//해당점 콤보 셋팅, 점검정보에 해당점 셋팅
	jsonComboForm("brofc", "${session.brofc}", "NON","sc0201IBrandForm", returnValue.nbrofcLst); //점
	$('#sc0201ISaveForm').find('#brofc').val($('#sc0201IBrandForm').find('#brofc option:selected').val());
	$('#sc0201ISaveForm').find('#brofcNm').val($('#sc0201IBrandForm').find('#brofc option:selected').text()=='선택'?'':$('#sc0201IBrandForm').find('#brofc option:selected').text());

	initGridBrand();
	initGridDiaryChckIem();
	initGridI();

	//브랜드 마스터 코드 조회
	if(!fnIsEmpty($('#sc0201IBrandForm').find('#brofc').val())) {
        searchGridSc0201IBrand("#grid_sc0201IBrandLst");
    }

	//점검항목
	searchGridSc0201IItem("#grid_sc0201IDiaryChckIemLst");

	//버튼 이벤트
	initSc0201IBtn();

	//달력
	fnDatePickerImg("diaryChckDt");

	//점검일자 - 오늘날짜 셋팅
	$('#sc0201ISaveForm').find('#diaryChckDt').val(fnGetToday(0,0));

	//해당점 change event
	$('#sc0201IBrandForm').find('#brofc').change(function(){
		brofcChange();
	});

	//이미지 첨부
	initSc0201IFile();
	initFile();//첨부파일
});

function initFile() {
	var FileOptions = fileUploadOpt("sc0201ISaveForm", "fileId", "fileuploader2");
	//FileOptions.autoSubmit = false;
	FileObj2  = $("#fileuploader2").uploadFile(FileOptions);
}

function initSc0201IFile () {
	var vloltFileOptions = fileUploadOpt("sc0201ISaveForm", "violtFileId", "fileuploader");
	vloltFileObj2  = $("#fileuploader").uploadFile(vloltFileOptions);
}

function brofcChange () {
	$('#sc0201ISaveForm').find('#brofc').val($('#sc0201IBrandForm').find('#brofc option:selected').val());
	$('#sc0201ISaveForm').find('#brofcNm').val($('#sc0201IBrandForm').find('#brofc option:selected').text()=='선택'?'':$('#sc0201IBrandForm').find('#brofc option:selected').text());
	//브랜드 목록 다시 조회
	searchGridSc0201IBrand("#grid_sc0201IBrandLst");

	//브랜드는 다시 선택위해서 삭제
	$('#sc0201ISaveForm').find('#brandMstCd').val("");
	$('#sc0201ISaveForm').find('#brandNm').val("");
}

function searchGridSc0201IItem (grid) {
	fn_search_grid("sc/selectSc0201IDiaryChckIemList.hdwp", "sc0201IDiaryChckIemForm", grid);
}

function searchGridSc0201IBrand (grid) {
	var value = $('#sc0201IBrandForm').find('#brofc').prop('disabled');
	//조회위해서 disable 풀어줌..
	if(value)
		$('#sc0201IBrandForm').find('#brofc').prop('disabled',false);
	fn_search_grid_data("sc/selectSc0301IBrandList.hdwp", grid, $("#sc0201IBrandForm").serializeFormJSON());
	if(value)
		$('#sc0201IBrandForm').find('#brofc').prop('disabled',value);
}

function initGridI() {
	var dcItmLst = fnAjaxAction("sc/selectSc0201IDiaryChckIemList.hdwp", {});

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
		width : "7%"
	},{
		dataField : "diaryChckDt",
		headerText : "점검일자",
		width : "10%"
	},{
		dataField : "diaryChckId",
		headerText : "점검자아이디",
		visible : false
	},{
		dataField : "diaryChckNm",
		headerText : "점검자",
		width : "7%"
	},{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "diaryChckIem",
		headerText : "항목",
		width : "15%",
		style : "tbLft",
		labelFunction : function(rowIndex, columnIndex, value, headerText, item) {
			var retStr = "";
			for(let i in dcItmLst) {
				if(dcItmLst[i]["diaryChckIem"] == value) {
					retStr = dcItmLst[i]["diaryChckIemNm"];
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
		dataField : "smsId",
		headerText : "문자전송ID",
		visible : false
	},{
		dataField : "alertId",
		headerText : "알림ID",
		visible : false
	},{
		dataField : "createId",
		headerText : "작성자아이디",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height:150
	};
	AUIGrid.create("#grid_sc0201I", columnLayout, auiGridProps);
	AUIGrid.bind("#grid_sc0201I", "cellClick", function(event) {
		//reset
		fnSaveReset(null);

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1) {
            return;
        }

		fn_form_bind("sc0201ISaveForm", items);
		//radio set
		//해당점으로 조회, 점검항목 조회
		$('#sc0201IBrandForm').find('#brandNm').val("");
		$('#sc0201IBrandForm').find('#brofc').val(items.brofc);
		$('#sc0201Ibtn01').click();
		AUIGrid.setGridData("#grid_sc0201IDiaryChckIemLst", dcItmLst);
		AUIGrid.setCheckedRowsByIds("#grid_sc0201IBrandLst", [items.brandMstCd]);
		AUIGrid.setCheckedRowsByIds("#grid_sc0201IDiaryChckIemLst", [items.diaryChckIem]);
		//file set
		initSc0201IFile();
		initFile();//첨부파일
		//alertId, smsId set update?
		$('#alertForm').find('#alertId').val($('#sc0201ISaveForm').find('#alertId').val());
		$('#smsForm').find('#smsId').val($('#sc0201ISaveForm').find('#smsId').val());
	});
}

function initGridBrand () {
	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		visible : false
	},{
		dataField : "brandTeamSe",
		headerText : "브랜드팀구분코드",
		visible : false
	},{
		dataField : "brandTeamNm",
		headerText : "브랜드팀구분"
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		width : "40%",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "40%",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : true,
		rowIdField : "brandMstCd",
		rowCheckToRadio : true,
		enableSorting : true,
		showRowNumColumn : false,
		noDataMessage:"표시할 내용이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0201IBrandLst", columnLayout, auiGridProps);
	// 체크박스 클린 이벤트 바인딩
	AUIGrid.bind("#grid_sc0201IBrandLst", "rowCheckClick", function(event) {
		$('#sc0201ISaveForm').find('#brandMstCd').val(event.item.brandMstCd);
		$('#sc0201ISaveForm').find('#brandNm').val(event.item.brandNm);
	});
}

function initGridDiaryChckIem () {
	var columnLayout = [{
		dataField : "diaryChckIem",
		headerText : "점검항목코드",
		visible : false
	},{
		dataField : "diaryChckIemNm",
		headerText : "항목",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : true,
		rowCheckToRadio : true,
		rowIdField : "diaryChckIem",
		enableSorting : true,
		showRowNumColumn : false,
		noDataMessage:"표시할 내용이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0201IDiaryChckIemLst", columnLayout, auiGridProps);
	// 체크박스 클린 이벤트 바인딩
	AUIGrid.bind("#grid_sc0201IDiaryChckIemLst", "rowCheckClick", function({ item }) {
        const {diaryChckIem, diaryChckIemNm, inspectionDetail, isImageRequired} = item;
		$('#sc0201ISaveForm').find('#diaryChckIem').val(diaryChckIem);
		$('#sc0201ISaveForm').find('#diaryChckIemNm').val(diaryChckIemNm);
        if (isImageRequired === 'Y' && inspectionDetail) {
            document.querySelector("#imageTitle").classList.add("ensTh");
            document.querySelector("#violt").placeholder = inspectionDetail;
            return;
        }
        if (isImageRequired !== 'Y') {
            document.querySelector("#imageTitle").classList.remove("ensTh");
            document.querySelector("#violt").placeholder = "";
        }
	});
}

function sc0201Isave2 (saveData, type) {
	//제목subject
	saveData.subject = $("#sc0201ISaveForm").find('#diaryChckDt').val() + ' '
	             + $("#sc0201ISaveForm").find('#brandNm').val() + ' ' + $("#sc0201ISaveForm").find('#diaryChckIemNm').val();

	//저장진행
	var returnMap = fnAjaxAction2("sc/sc0201Isave.hdwp", JSON.stringify(saveData), 'POST');

	if(type=='save') {
		if(returnMap.diaryChckIdx != null) {
   			alert("저장되었습니다.");
   			//목록화면으로 이동
   			fnViewPage('sc/sc0201M.hdwp', 'contents', {saveType:"saveSearch"});
   		}
	} else {
		if(returnMap.diaryChckIdx != null) {
   			alert("저장되었습니다.");
   			//저장데이터 리스트로 올리기
   			saveData.diaryChckIdx = returnMap.diaryChckIdx;
   			saveData.alertId = returnMap.alertId;
   			saveData.smsId = returnMap.smsId;
   			saveData.violtFileId = returnMap.violtFileId;
   			saveData.fileId = returnMap.fileId;
   			//해당 키 삭제
   			if(!fnIsEmpty($.trim($('#diaryChckIdx').val())))
   				AUIGrid.removeRow("#grid_sc0201I", "selectedIndex");

   			AUIGrid.addRow("#grid_sc0201I", saveData, 'first');

   			//reset
   			fnSaveReset(["brandMstCd", "brandNm"]);
   			//브랜드
   			AUIGrid.setCheckedRowsByIds("#grid_sc0201IBrandLst", [saveData.brandMstCd]);
   		}
	}
}

//저장, 저장후 계속
function sc0201Isave (type) {
	if(formValidationCheck("sc0201ISaveForm")) {
        return;
    }

    const isImageRequired = document.querySelector("#imageTitle").classList.contains("ensTh");
    const violtImages = document.querySelector("#fileuploaderOutput div");

    if (isImageRequired && !violtImages) {
        alert("사진(이미지) 첨부는 필수입니다.");
        return;
    }
	//디테일단 저장
	let saveData = $("#sc0201ISaveForm").serializeFormJSON();

	//알림정보
    saveData.cm07VO = alertInfoSaveData();

	//SMS정보
    saveData.cm06VO = smsInfoSaveData();
	//sms msg가 입력되지 않음.
	if(saveData.cm06VO.saveType === "noVali") {
        return;
    }

	let sConfirm = "";
	if(saveData.cm07VO.saveType !== "noData") {
        sConfirm += "· 알람 사원들이 선택되었습니다.\n";
    }
	if(saveData.cm06VO.saveType !== "noData") {
        sConfirm += "· SMS 수신 사원들이 선택되었습니다.\n";
    }
	if(!confirm(sConfirm + " 저장하시겠습니까?")) {
        return;
    }
    //파일업로드
    vloltFileObj2.callBack = function () {
        sc0201Isave2(saveData, type);
    };
    //첨부파일 추가
    FileObj2.callBack = function () {
        vloltFileObj2.startUpload();
    };
    FileObj2.startUpload();
}

function initSc0201IBtn () {
	//브랜드목록 조회
	$('#sc0201Ibtn01').click(function () {
		searchGridSc0201IBrand("#grid_sc0201IBrandLst");
	});
	//점검항목 조회
	$('#sc0201Ibtn02').click(function () {
		searchGridSc0201IItem("#grid_sc0201IDiaryChckIemLst");
	});
	//저장
	$('#sc0201Ibtn03').click(function () {
		sc0201Isave('save');
	});
	//계속저장
	$('#sc0201Ibtn04').click(function(){
		sc0201Isave('saveContinue');
	});
    $('#alertBtn').click(function() {
    	fnpopSet([1], "sc0201IDiv", "sc0201ISaveForm", "edit", 1);
    });
  	//팝업(SMS)
  	$('#smsBtn').click(function(){
  		fnpopSet([3], "sc0201IDiv", "sc0201ISaveForm", "edit", 1);
  	});
  	//리셋
  	$('#sc0201Ibtn05').click(function(){
  		fnSaveReset(null);
  	});
  //파일첨부
  	$('#sc0201Ibtn06').click(function(){
  		var data = $("#sc0201ISaveForm").serializeFormJSON();
  		var girdData = AUIGrid.getSelectedItems("#grid_sc0201I");
  		if(girdData.length != 0 && girdData[0].item.diaryChckIdx != null){
  			data.fileId = $("#sc0201ISaveForm").find('#fileId').val();
  			data.labSeYn = $('#sc0201ISaveForm').find('#labSeYn').val();
  	  		var result;
	  	  	FileObj2.callBack=function(){
	  	  		result = fnAjaxAction2("sc/fileSave.hdwp", JSON.stringify(data), 'POST');
		  	  	if(result != 0) {
	  	   			alert("저장되었습니다.");
	  	   		}
	  	  	}
	  		FileObj2.startUpload();

  		}else if(data.diaryChckIdx.value == null){
  			alert("일일점검 항목을 먼저 저장하시기 바랍니다.");
  			return;
  		}
  	});
}
function fnSaveReset(col) {
	var lst = ["diaryChckDt", "fileSe", "diaryChckId", "diaryChckNm", "brofc", "brofcNm", "userId"];
	if(col != null)
		$.merge(lst, col);

	//브랜드 그리드, 점검항목 그리드 체크 풀기
	AUIGrid.setAllCheckedRows("#grid_sc0201IBrandLst", false);
	AUIGrid.setAllCheckedRows("#grid_sc0201IDiaryChckIemLst", false);
	//saveForm reset
	$('#sc0201ISaveForm input').each(function(){
		var id = $(this).prop('id');
		if($.inArray(id, lst) == -1)
			$('#sc0201ISaveForm').find('#'+id).val("");

	});
	$('#sc0201ISaveForm textarea').each(function(){
		$('#'+$(this).prop('id')).val("");
	});
	//파일 reset
	if(vloltFileObj2 !== null)
		vloltFileObj2.reset();

	//첨부파일 reset
	if(FileObj2 != null)
		FileObj2.reset();
	//알림reset
	alertReset();
	//문자발송 reset
	smsReset();
	$('#alertForm').find('#alertId').val("");
	$('#smsForm').find('#smsId').val("");

	initSc0201IFile();
	initFile();//첨부파일
}
</script>
<div id="sc0201IDiv">
	<div id="sc0201IListDiv">
		<article class="subConStit">
		<h6>일일점검 위반사항 목록</h6>
		</article>
		<div id="grid_sc0201I" class="w100p gridResize"></div>
	</div>
	<div id="sc0201IDetailDiv" style="height: 800px;">
		<article class="subConStit">
		<h6>일일점검 위반사항 상세</h6>
		</article>

		<div id="leftAppr" class="w30p" style="width: 25% !important;">
			<form id="sc0201IBrandForm" name="sc0201IBrandForm" onsubmit="return false;">
				<input type="hidden" id="viewRole" name="viewRole" />
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <td>
				    <select id="brofc" name="brofc" class="wd30p" disabled="disabled"></select>
				    <input type="text" id="brandNm" name="brandNm" class="wd40p"/>
				    <button id="sc0201Ibtn01" class="tbBtn">조회</button>
				    </td>
				  	</tr>
				</table>
				<div id="grid_sc0201IBrandLst" class="mgT5 w100p gridResize" style="height:755px;"></div>
			</form>
		</div>

		<div id="leftAppr" class="w30p" style="width: 25% !important; margin-left: 1%">
			<form id="sc0201IDiaryChckIemForm" name="sc0201IDiaryChckIemForm" onsubmit="return false;">
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <td>
				    <input type="text" id="diaryChckIemNm" name="diaryChckIemNm" class="w70p mgR5"/>
				    <button id="sc0201Ibtn02" class="tbBtn">조회</button>
				    </td>
				  	</tr>
				</table>
				<div id="grid_sc0201IDiaryChckIemLst" class="mgT5 w100p gridResize" style="height:755px;"></div>
			</form>
		</div>

		<div id="leftAppr" class="w30p" style="width: 48% !important; margin-left: 1%">
			<form id="sc0201ISaveForm" name="sc0201ISaveForm" onsubmit="return false;">
				<!-- smsId, alertId -->
				<input type="hidden" id="smsId" name="smsId"/>
				<input type="hidden" id="alertId" name="alertId"/>
				<input type="hidden" id="diaryChckIdx" name="diaryChckIdx">
				<!-- userId -->
				<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
				<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th class="wd70 ensTh">점검자</th>
				    <td>
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="inputCheck" value="${session.userId}" readonly="readonly"/>
			    		<input class="wd80p" type="text" id="diaryChckNm" name="diaryChckNm" value="${session.userNm}" readonly="readonly"/>
				    </td>
				    <th class="wd70 ensTh">해당점</th>
				    <td>
				    	<input type="hidden" name="brofc" id="brofc" class="inputCheck"/>
				    	<input type="text" name="brofcNm" id="brofcNm" class="wd80p inputCheck" readonly="readonly"/>
				    </td>
				    <tr>
				    <th class="wd70 ensTh">브랜드</th>
				    <td>
				 	    <input type="hidden" name="brandMstCd" id="brandMstCd" class="inputCheck"/>
				    	<input type="text" name="brandNm" id="brandNm" class="wd80p inputCheck" readonly="readonly"/>
				    </td>
				    <th class="wd70 ensTh">점검일자</th>
				    <td>
				 	   <div id="dateBox" class="wd80p dateBox"><input type="text" id="diaryChckDt" name="diaryChckDt" class="wd80p inputCheck" readonly="readonly" /></div>
				    </td>
				    </tr>
				    <tr>
				    <th class="wd70 ensTh">항목</th>
				    <td colspan="3">
				 	    <input type="hidden" name="diaryChckIem" id="diaryChckIem" class="inputCheck"/>
				    	<input type="text" name="diaryChckIemNm" id="diaryChckIemNm" class="wd60p inputCheck" readonly="readonly"/>
				    </td>
				   	</tr>
				   	<tr>
				   	<th class="wd70 ensTh">점검내용</th>
				   	<td colspan="7">
				   		<textarea rows="" cols="" id="violt" name="violt" class="inputCheck"></textarea>
				   	</td>
				   	</tr>
				   	<tr>
				   	<th id="imageTitle" class="wd70">이미지</th>
				    <td colspan="7">
				    	<input type="hidden" id="fileSe" name="fileSe" value="SC02"/>
				    	<input type="hidden" id="violtFileId" name="violtFileId"/>
						<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
							<div id="fileuploader">파일추가</div>
							<div id="fileuploaderOutput" style="overflow-y: auto; overflow-x:hidden; height: 190px;"></div>
						</div>
				    </td>
				   	</tr>
				   	<tr>
				   	<th class="wd10p">파일첨부</th>
				    <td colspan = "7">
				    	<input type="hidden" id="fileId" name="fileId"/>
			    		<div id="fileManageDiv2">  <!-- 파일업로드 디자인 작업 필요-->
							<div id="fileuploader2">파일추가</div>
							<div id="fileuploader2Output" style="overflow-y: auto; overflow-x:hidden; height: 110px;"></div>
						</div>
						<button type="button" id="sc0201Ibtn06" class="tbBtn" style="float: right;">저장</button>
				    </td>
				   	</tr>
				</table>
			</form>
		</div>
	</div>

	<!-- 알림페이지 펼침 -->
	<article id="alertArtice">
		<div class="w100p mgT65">
			<div id="alertBtn" class="alertBtn">알림</div>
			<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="SC02"/>
			<input type="hidden" id="alertCl" name="alertCl" value="C"/>
			<input type="hidden" id="alertId" name="alertId"/>
			<input type="hidden" id="linkUrl" name="linkUrl"/>
		</form>
		</div>
		<div id="alertDiv"></div>
	</article>
		<!-- SMS페이지 펼침 -->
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

	<article class="subConStit">
	<div class="tbBtnBox">
		<button type="submit" id="sc0201Ibtn04" class="tbBtn">저장후 계속</button>
		<button type="submit" id="sc0201Ibtn03" class="tbBtn">저장</button>
		<button type="submit" id="sc0201Ibtn05" class="tbBtn">초기화</button>
	</div>
	</article>
</div>