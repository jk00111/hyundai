<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//211126 관리지침->공지사항으로 변경, 결재 탭 없애기, 연구원일 경우 언제든지 저장,수정,삭제 가능하도록
//TODO 결재 (목록에서 결재된건만 조회되어야함) 상신중일때는 결재 테이블의 마지막 진행상황정보
//파일업로드 객체
var FileObj = null;
//smartEdit 객체
var oEditors = null;

$(function () {
	detailView();
	initFile();

	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	if(viewMode === "edit")
		//fnpopSet([1,2], "in0601iDiv", "saveForm", viewMode, 2);
		fnpopSet([1], "in0601iDiv", "saveForm", viewMode, 2);
	var modeObj = $('#in0601iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});
	btnEvent(modeObj);
	openYnChange();//공개여부 알림창
});


function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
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
	openYnChange();//공개여부 알림창
}


function btnEvent(modeObj){
	//수정
	$('#in06btnEdit').click(function() {
		//결재 없애기
		//if(!cmnApprLineDtlCheck("saveForm"))
		//	return;
		//fnpopSet([1,2], "in0601iDiv", "saveForm", "edit", 2);
		fnpopSet([1], "in0601iDiv", "saveForm", "edit", 2);
		$('#in0601iDiv').viewMode({mode:'edit',callBack:initEdit});
	});

    //저장
    $('#in06btn').click(function() {
    	if(formValidEditCheck("saveForm", oEditors))
    		return;
    	else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in06Save();}
    		FileObj.startUpload();
    	}
    });
  	//팝업 (알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "in0601iDiv", "saveForm", modeObj.getMode(), 1);
    });
  	//팝업(결재) 결재탭 제거 211126
    /* $('#apprBtn').click(function() {
    	fnpopSet([2], "in0601iDiv", "saveForm", modeObj.getMode(), 1);
    }); */

  	//목록
    $('#in06btnList').click(function() {
    	fnViewPage('in/in0601m.hdwp', 'contents', null);
    });

  //삭제
    $('#in06btnDelete').click(function() {
   	 	if(!confirm("삭제하시겠습니까?"))
    		return;

 		//결재가 진행중인 데이터
		//if(!cmnApprLineDtlCheck("saveForm"))
		//	return;

		var data = $("#saveForm").serializeFormJSON();
 		var saveType = fnAjaxAction("in/gudlDelete.hdwp",data);

 		if(saveType == 1)
 			alert('삭제가 완료되었습니다.');
 			fnViewPage('in/in0601m.hdwp', 'contents', null);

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
function in06Save(){
	var data = $("#saveForm").serializeFormJSON();

	//공개여부 비공개일경우 알림대상 저장안함
	var openYnVal = $("input[name='openYn']:checked").val();
	if($('#importantYn').is(':checked')){
		if($('#bolderYn').is(':checked')){
			data.subjectCss = "YY";
		}else{
			data.subjectCss = "YN";
		}
	}else{
		if($('#bolderYn').is(':checked')){
			data.subjectCss = "NY";
		}else{
			data.subjectCss = "NN";
		}
	}
   	if(openYnVal == "Y"){
   		data.cm07VO = alertInfoSaveData();   //알람 정보
   	}else{
   		data.cm07VO = {saveType:'noData'};
   	}
	//결재 탭 없애기 211126
	//data.cm11VO = apprLineDtlSaveData(); //결재 정보
	//if(data.cm11VO.saveType == 'noData' || data.cm11VO.saveType == 'noEdit')
	//	return;

	var saveType = fnAjaxAction2("in/gudlSave.hdwp",JSON.stringify(data),'POST');
	//return 값 저장
	if(saveType > 0) {
		alert('저장이 완료되었습니다.');
		fnViewPage('in/in0601m.hdwp', 'contents', null);
	}
}
/**
 * 상세보기
 */
function detailView(){
	var mngGudlIdx = '${in06VO.mngGudlIdx}';

	if(!fnIsEmpty(mngGudlIdx)){
		var data = fnAjaxAction("in/selectGudl.hdwp", {mngGudlIdx:mngGudlIdx});
		//중요, 굵게
		if(data.subjectCss != null){
			data.importantYn = data.subjectCss.substring(0, 1);
			data.bolderYn = data.subjectCss.substring(1, 2);
		}
		fn_form_bind("saveForm", data);
		saveForm.createId.value = '${session.userId}';
		saveForm.alertId.value = '${in06VO.alertId}';

	}
}
</script>
<div id="in0601iDiv">
<article class="subConStit">
<h6>관리지침 상세</h6>
</article>
<form id="saveForm">
<table class="tb02 mgT20 mgB20">
	<tr>
    <th class="wd10p">작성자</th>
    <td colspan = "3">
	 	<input type="text" id="userNm" name="userNm" class="anAble"  value="${session.userNm}" disabled="disabled"/>
	  	<input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
    </td>
   	</tr>
	<tr>
    <th class="ensTh">제목</th>
    <td>
    	<!-- key -->
    	 <input type="hidden" id="mngGudlIdx" name="mngGudlIdx" />
   		 <input type="text" id="subject" name="subject" class="wd500 inputCheck"/>
		 <input type="checkbox" id="importantYn" name="importantYn" class="wd10" value="Y"/>중요
		 <input type="checkbox" id="bolderYn" name="bolderYn" class="wd10 mgL5" value="Y"/>굵게
    </td>
    <th class="wd10p">공개여부</th>
	<td>
   		<input type="radio" id="openYn" name="openYn" class="inputCheck" value="Y" checked>공개
   		<input type="radio" id="openYn" name="openYn" class="inputCheck" value="N">비공개
	 </td>
   	</tr>
   	<tr>
    <th class="ensTh">내용</th>
    <td colspan = "3" >
    	<textarea rows="30" name="content" id="content" class="editor inputCheck"></textarea>
    </td>
    <tr>
    <th>파일첨부</th>
    <td colspan = "3" >
    	<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
			<input type="hidden" id="fileId" name="fileId" >
			<input type="hidden" id="fileSe" name="fileSe" value="IN06">
		</div>
    </td>
</table>
<input type="hidden" id="alertId" name="alertId" />
<!-- <input type="hidden" id="apprId" name="apprId" /> -->
</form>

<article id="alertArtice">
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="IN06"/>
			<input type="hidden" id="alertCl" name="alertCl" value="A"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv"></div>
</article>
<!-- 결재 탭 제거 211126 -->
<!-- <article id="apprArtice">
	<div class="w100p" style="margin-top: 10px;">
		<div id="apprBtn" class="alertBtn">결재</div>
		<form id="apprForm" onsubmit="return false;">
			<input type="hidden" id="apprSe" name="apprSe" value="IN06"/>
			<input type="hidden" id="apprId" name="apprId"/>
		</form>
	</div>
	<div id="apprDiv"></div>
</article> -->

<article id = "authArtice" class="subConStit">
	<div class="tbBtnBox" style="margin-top: 15px;">
		<button type="button" id="in06btnEdit" class="tbBtn">수정</button>
		<button type="button" id="in06btn" class="tbBtn">저장</button>
		<button type="button" id="in06btnDelete" class="tbBtn">삭제</button>
		<button type="button" id="in06btnList" class="tbBtn">목록</button>
	</div>
</article>
</div>

