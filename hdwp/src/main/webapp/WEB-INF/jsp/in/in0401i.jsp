<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//TODO 결재 (목록에서 결재된건만 조회되어야함)
var fileObj = null;
var fileObj2 = null;
//smartEdit 객체
var oEditors = null;
$(document).ready(function() {
	fnDatePickerImg("popBeginDate");
	fnDatePickerImg("popEndDate");
	$('#popBeginDate').val(fnGetToday(0,0));
	$('#popEndDate').val(fnGetToday(0,0));

	var decDtaSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P02"});
	jsonComboForm("decDtaSe", "NULL", null,"saveForm", decDtaSeLst);

	var edcDtaIdx = detailView();
	initFile();



	var auth = ${auth};

	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';

	if(viewMode === "edit")
		fnpopSet([1,2], "in0401iDiv", "saveForm", viewMode, 2);

	var modeObj = $('#in0401iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});
	$('#saveForm').find('#openY').prop('disabled', false);
	$('#saveForm').find('#openN').prop('disabled', false);
	$('#saveForm').find('#edcDtaIdx').prop('disabled', false);

	btnEvent(modeObj);		//버튼이벤트
	openYnChange();			//공개여부 알림창

	if("${session.roleNo}" == "1" && !fnIsEmpty($.trim(edcDtaIdx)))
		$("#in04bDel").show();


});

function initFile(){
	var fileOptions = fileUploadOpt("saveForm", "thimgFileId", "fileuploader");
	var fileOptions2 = fileUploadOpt("saveForm", "fileId", "fileuploader2");
	//썸네일 첨부
	fileOptions.multiple = false;
	fileOptions.maxFileCount = 1;
	fileOptions.allowedTypes = "jpg,png,gif"; //허용된 파일타입

	fileObj  = $("#fileuploader").uploadFile(fileOptions);
	fileObj2 = $("#fileuploader2").uploadFile(fileOptions2);

}
function initEdit(){
	oEditors = [];
	nhn.husky.EZCreator.createInIFrame({
		oAppRef: oEditors,
		elPlaceHolder: "content",
		sSkinURI: fn_getConTextPath()+"/smartEditor2/SmartEditor2Skin.html",
		htParams : {
			bUseToolbar : true,				// 툴바 사용 여부 (true:사용/ false:사용하지 않음)
			bUseVerticalResizer : false,		// 입력창 크기 조절바 사용 여부 (true:사용/ false:사용하지 않음)
			UseModeChanger : true,			// 모드 탭(Editor | HTML | TEXT) 사용 여부 (true:사용/ false:사용하지 않음)
			fOnBeforeUnload : function(){
				//alert("완료!");
			}
		}, //boolean
		fOnAppLoad : function(){
			$.fn.matchHeight._update(); // ifream 로딩이후 left - content 높이 통일
			//예제 코드
			//oEditors.getById["ir1"].exec("PASTE_HTML", ["로딩이 완료된 후에 본문에 삽입되는 text입니다."]);
		},
			fCreator: "createSEditor2"
	});
	//$.fn.matchHeight._update();
	openYnChange();//공개여부 알림창
}

function btnEvent(modeObj){
	//팝업 (알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "in0401iDiv", "saveForm", modeObj.getMode(), 1);
    });
  	//팝업(결재)
    $('#apprBtn').click(function() {
    	fnpopSet([2], "in0401iDiv", "saveForm", modeObj.getMode(), 1);
    });
    //저장
    $('#in04btn').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{

    		fileObj.callBack = function(){fileObj2.startUpload();}
    		fileObj2.callBack = function(){in04Save();}
    		fileObj.startUpload();

    	}
    });
    $('#in04Del').click(function(){
    	//smart Edit 처리
		oEditors.getById["content"].exec("UPDATE_CONTENTS_FIELD", []);
		var data = $("#saveForm").serializeFormJSON();
		data.delYn = 'Y';
		data.cm07VO = {saveType:'noData'};
		var saveType = fnAjaxAction2("in/edcSave.hdwp",JSON.stringify(data),'POST');
		if(saveType != null){
			alert('삭제되었습니다.');
			fnViewPage('in/in0401m.hdwp', 'in0401iDiv', null);
		}
    });
    //목록
    $('#in04btnList').click(function(){
    	fnViewPage('in/in0401m.hdwp', 'in0401iDiv', null);
    });
  	//수정
	$('#in04btnEdit').click(function() {
		//결재가 진행중인 데이터
		if(!cmnApprLineDtlCheck("saveForm"))
			return;

		fnpopSet([1,2], "in0401iDiv", "saveForm", "edit", 2);
		$('#in0401iDiv').viewMode({mode:'edit',callBack:initEdit});
	});
	//삭제
    $('#in04bDel').click(function() {
    	//결재가 진행중인 데이터
    	if("${session.roleNo}" != "1")
    		if(!cmnApprLineDtlCheck("saveForm"))
    			return;

   	 	if(!confirm("삭제하시겠습니까?"))
    		return;
 	 	//id들....view모드가 안풀렸을때는 다 disabled되어 있어서 serializeFormJSON()이 안됨
 	 	var data = {};
 	 	data.edcDtaIdx = $("#saveForm").find("#edcDtaIdx").val();
 	 	data.thimgFileId = $("#saveForm").find("#thimgFileId").val();
 	 	data.fileId = $("#saveForm").find("#fileId").val();
 	 	data.alertId = $("#saveForm").find("#alertId").val();
 	 	data.apprId = $("#saveForm").find("#apprId").val();

 		var saveType = fnAjaxAction("in/edcDelete.hdwp", data);

 		if(saveType == 1)
 			alert('삭제가 완료되었습니다.');
 		fnViewPage('in/in0401m.hdwp', 'contents', null);

    });
	//공개여부 라이오 버튼 openYn
    $('input[name=openYn]').change(function() {
    	 openYnChange();
    });
}
function openYnChange(){
	var openYnVal = $("input[name='openYn']:checked").val();
   	if(openYnVal == "Y"){
   		$('#alertArtice').show();
   	}else{
   		$('#alertArtice').hide();
   	}
}
function in04Save(){
	//smart Edit 처리
	var data = $("#saveForm").serializeFormJSON();
	data.delYn = 'N';
	//공개여부 비공개일경우 알림대상 저장안함
	var openYnVal = $("input[name='openYn']:checked").val();
   	if(openYnVal == "Y"){
   		data.cm07VO = alertInfoSaveData();   //알람 정보
   	}else{
   		data.cm07VO = {saveType:'noData'};
   	}

	data.cm11VO = apprLineDtlSaveData(); //결재 정보
	//결재가 진행중인 데이터
	if(data.cm11VO.saveType == 'noData' || data.cm11VO.saveType == 'noEdit')
		return;

	var saveType = fnAjaxAction2("in/edcSave.hdwp",JSON.stringify(data),'POST');
	if(saveType != null){
		alert('저장이 완료되었습니다.');
		fnViewPage('in/in0401m.hdwp', 'in0401iDiv', null);
	}
}
/**
 * 상세보기
 */
function detailView(){

	var edcDtaIdx = '${in04VO.edcDtaIdx}';

	if(!fnIsEmpty(edcDtaIdx)){
		var data = fnAjaxAction("in/selectEdcDtl.hdwp", {edcDtaIdx:edcDtaIdx});

		fn_form_bind("saveForm", data);
	}
	return edcDtaIdx;
}

function reSelectYn(){
	var data = $("#saveForm").serializeFormJSON();
	apprId = saveForm.apprId.value;
	var apprState = fnAjaxAction("cm11/selectApprState.hdwp", {apprId:apprId});

	if(apprState != null && parseInt(apprState) > 0) {
		if(!confirm("공개여부를 변경 하시겠습니까?"))
    		return;
		var saveType = fnAjaxAction2("in/edcOpenYnReSave.hdwp",JSON.stringify(data),'POST');
		if(saveType != null){
			alert('공개여부가 변경되었습니다.');
			fnViewPage('in/in0401m.hdwp', 'in0401iDiv', null);
		}
	}
}
</script>
<div id="in0401iDiv">
	<h6>교육자료 상세</h6>
	<form id="saveForm">
		<input type="hidden" id="edcDtaIdx"   	name="edcDtaIdx">
		<input type="hidden" id="thimgFileId" 	name="thimgFileId" >
		<input type="hidden" id="fileId"      	name="fileId">
		<input type="hidden" id="fileSe"      	name="fileSe" value="IN04">
		<input type="hidden" id="alertId"     	name="alertId" >
		<input type="hidden" id="apprId" 		name="apprId" />
		<table class="tb02 mgT20 mgB20">
			<tr>
		    <th>작성자</th>
		    <td>
		    	<input type="text" id="createName" name="createName" class="anAble"  value="${session.userNm}" disabled="disabled"/>
		    	<input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
		    </td>
		    <th class="ensTh">분류</th>
		    <td>
		    <select id="decDtaSe" name="decDtaSe" class="wd140 inputCheck"></select>
		    </td>
		    <th>공개여부</th>
		   	<td>
		   		<input type="radio" id="openY" name="openYn" value="Y" onclick='reSelectYn();' checked>공개
		   		<input type="radio" id="openN" name="openYn" value="N" onclick='reSelectYn();'>비공개
		   	</td>
		   	</tr>
			<tr>
		    <th class="ensTh">제목</th>
		    <td colspan = "3">
		    <input type="text" id="subject" name="subject" class="wd500 inputCheck"/>
		    </td>
		    <th class="ensTh wd12p">팝업설정</th>
			    <td>
				  	<input type="radio" id="popY" name="popYn" value="Y">Y
				   	<input type="radio" id="popN" name="popYn" value="N" checked>N
				 	<div class="dateBox dateBox1"><input type="text" id="popBeginDate" name="popBeginDate"/></div>
				    <span class="mgL5 mgR5"> ~ </span>
				    <div class="dateBox dateBox2"><input type="text" id="popEndDate" name="popEndDate"/></div>
			  	</td>
		   	</tr>
		  <!-- 	<tr>
		   <th>썸네일 첨부</th>
		    <td colspan = "6">
		    	<div id="fileManageDiv">
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
				</div>
		    </td>
		   	</tr> -->
		   	<tr>
		    <th class="ensTh">내용</th>
		    <td colspan = "6" class="hei330">
		    	<textarea rows="30" name="content" id="content" class="inputCheck editor"></textarea>
		    </td>
		    <tr>
		    <th>파일첨부</th>
		    <td colspan = "6">
		    	<div id="fileManageDiv2">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader2">파일추가</div>
					<div id="fileuploader2Output"></div>
				</div>
		    </td>
		    </tr>

		</table>
	</form>

	<article id="alertArtice">
		<div class="w100p" style="margin-top: 15px;">
			<div id="alertBtn" class="alertBtn">알림</div>
			<form id="alertForm" onsubmit="return false;">
				<input type="hidden" id="alertSe" name="alertSe" value="IN04"/>
				<input type="hidden" id="alertCl" name="alertCl" value="A"/>
				<input type="hidden" id="alertId" name="alertId"/>
				<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
			</form>
		</div>
		<div id="alertDiv"></div>
	</article>

	<article id="apprArtice">
		<div class="w100p" style="margin-top: 10px;">
			<div id="apprBtn" class="alertBtn">결재</div>
			<form id="apprForm" onsubmit="return false;">
				<input type="hidden" id="apprSe" name="apprSe" value="IN04"/>
				<input type="hidden" id="apprId" name="apprId"/>
			</form>
		</div>
		<div id="apprDiv"></div>
	</article>

	<article id = "authArtice" class="subConStit">
		<div class="tbBtnBox">
			<button type="button" id="in04btnEdit" 	class="tbBtn">수정</button>
			<button type="button" id="in04btn" 		class="tbBtn">저장</button>
			<button type="button" id="in04bDel" 	class="tbBtn">삭제</button>
			<button type="button" id="in04btnList" 	class="tbBtn">목록</button>
		</div>
	</article>
</div>