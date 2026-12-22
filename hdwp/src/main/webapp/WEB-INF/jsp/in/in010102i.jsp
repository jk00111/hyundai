<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">

//smartEdit 객체
var oEditors = null;

$(document).ready(function() {

	initFile();
	detailView();

	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	if(viewMode === "edit")
		fnpopSet([1,3], "in0101iDiv", "saveForm", viewMode, 2);

	var modeObj = $('#in0101iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});
	btnEvent(modeObj);
});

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
}


function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileOptions.autoSubmit = false;
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}

function btnEvent(modeObj){
	//수정
	$('#in01btnEdit').click(function() {
		fnpopSet([1,3], "in0101iDiv", "saveForm", "edit", 2);
		modeObj = $('#in0101iDiv').viewMode({mode:'edit',callBack:initEdit});
	});

    //저장
    $('#in01btn').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in01Save();}
    		FileObj.startUpload();
    	}

    });
	//팝업 (알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "in0101iDiv", "saveForm", modeObj.getMode(), 1);
    });
  	//팝업(SMS)
  	$('#smsBtn').click(function(){
  		fnpopSet([3], "in0101iDiv", "saveForm", modeObj.getMode(), 1);
  	});
  	//목록
  	 $('#in01btnList').click(function() {
  		fnViewPage('in/in0102m.hdwp', 'contents', null);
  	 });

  	//삭제
     $('#in01btnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
     		return;
     	if(formValidationCheck("saveForm")){
     		return;
     	}else{
     		var data = $("#saveForm").serializeFormJSON();
     		var saveType = fnAjaxAction("in/issueDelete2.hdwp",data,'POST');

     		if(saveType == 1)
     			alert('삭제가 완료되었습니다.');
     			fnViewPage('in/in0102m.hdwp', 'contents', null);
     		}
     });
   	 //팝업창 출력
     $('#btnPop').click(function() {
    	var sityIssueIdx = '${in0102VO.sityIssueIdx}';
    	gfncShowWindowPrint("in/pop/in0102p.hdwp?"+"sityIssueIdx="+sityIssueIdx,"popPrint");
  	 });

}

function in01Save(){
	if($('#mediaYn').prop('checked')){
		$('#mediaYn').val('Y');
	}if($('#partYn').prop('checked')){
		$('#partYn').val('Y');
	}if($('#localYn').prop('checked')){
		$('#localYn').val('Y');
	}if($('#issueYn').prop('checked')){
		$('#issueYn').val('Y');
	}if($('#scheduleYn').prop('checked')){
		$('#scheduleYn').val('Y');
	}if($('#resultYn').prop('checked')){
		$('#resultYn').val('Y');
	}if($('#etcYn').prop('checked')){
		$('#etcYn').val('Y');
	}

	var data = $("#saveForm").serializeFormJSON();
	data.cm07VO = alertInfoSaveData(); //알람 정보
	data.cm06VO = smsInfoSaveData();   //SMS 정보

	if(data.cm06VO.saveType == "noVali") {
		//smsMsg입력되지 않음...
		return;
	}

	var saveType = fnAjaxAction2("in/issueSave2.hdwp",JSON.stringify(data),'POST');
	$('#saveForm').find('#alertId').val(saveType.alertId);

	if(saveType == 1){
		alert('저장되었습니다.');
		fnViewPage('in/in0102m.hdwp', 'contents', null);
	}
}
/**
 * 상세보기
 */
function detailView(){
	var sityIssueIdx = '${in0102VO.sityIssueIdx}';
	if(!fnIsEmpty(sityIssueIdx)){
		var data = fnAjaxAction("in/selectIssue2.hdwp", {sityIssueIdx:sityIssueIdx});

		fn_form_bind("saveForm", data);
		saveForm.alertId.value = '${in0102VO.alertId}';
		saveForm.createId.value = '${session.userId}';
	}
}

</script>
<div id="in0101iDiv">
<article class="subConStit">
<h6>위생이슈</h6>
<div id="viewPop" class="tbBtnBox">
	<button id="btnPop" class="tbBtn">출력미리보기</button>
</div>
</article>

<form id="saveForm">
	<input type="hidden" id="fileId" name="fileId" value="${in0102VO.fileId}" >
	<input type="hidden" id="fileSe" name="fileSe" value="IN01">
	<input type="hidden" id="sityIssueIdx" name="sityIssueIdx" value="${in0102VO.sityIssueIdx}">
	<table class="tb02 mgT20 mgB20">
		<tr>
	    <th class="wd10p">작성자</th>
	    <td colspan = "3">
	 	   <input type="text" id="userNm" name="userNm" class="anAble"  value="${session.userNm}" />
	       <input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
	    </td>
	   	</tr>
		<tr>
	    <th class="ensTh wd10p">제목</th>
	    <td>
	  		<input type="text" id="subject" name="subject" class="inputCheck wd100p"/>
	    </td>
	    <th class="wd10p">조치사항 유무</th>
	    <td>
	  		<input type="radio" id="notiYn" name="notiYn" value = "Y"/> Y
	  		<input type="radio" id="notiYn" name="notiYn" value = "N" checked/> N
	    </td>
	   	</tr>
	   	<tr>
		   	<th class="wd10p">대분류</th>
		    <td colspan="3">
		  		<input type="checkbox" id="mediaYn" name="mediaYn" class="wd10" value="Y"/>언론사
		  		<input type="checkbox" id="partYn" name="partYn" class="wd10 mgL5" value="Y"/>관계부처
		  		<input type="checkbox" id="localYn" name="localYn" class="wd10 mgL5" value="Y"/>지자체
		    </td>
	   	</tr>
	   	<tr>
	   		<th class="wd10p">소분류</th>
		    <td colspan="3">
		    	<input type="checkbox" id="issueYn" name="issueYn" class="wd10" value="Y"/>이슈
		  		<input type="checkbox" id="scheduleYn" name="scheduleYn" class="wd10 mgL5" value="Y"/>단속일정
		  		<input type="checkbox" id="resultYn" name="resultYn" class="wd10 mgL5" value="Y"/>단속결과
		  		<input type="checkbox" id="etcYn" name="etcYn" class="wd10 mgL5" value="Y"/>기타
		    </td>
	   	</tr>
	   	<tr>
	    <th class="ensTh wd10p">내용</th>
	    <td colspan ="3" class="wd90p">
	    	<textarea rows="40" name="content" id="content" class="wd100p editor inputCheck"></textarea>
	    </td>
	    <tr>
	   	<tr>
	    <th class="ensTh wd10p">조치사항</th>
	    <td colspan ="3" class="wd90p">
	    	<textarea rows="10" name="aftTmt" id="aftTmt" class="wd100p inputCheck"></textarea>
	    </td>
	    <tr>
	    <th class="wd10p">파일첨부</th>
	    <td colspan = "3">
	    		<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>

			</div>
	    </td>
	</table>
	<!-- smsId -->
	<input type="hidden" id="smsId" name="smsId" value=""/>
	<!-- 알람 정보 -->
	<input type="hidden" id="alertId" name="alertId" />
</form>


<article id="smsArtice">
	<div class="w100p" style="margin-top: 10px;">
		<div id="smsBtn" class="alertBtn">문자메세지 발송</div>
		<form id="smsForm" onsubmit="return false;">
			<input type="hidden" id="smsSe" name="smsSe" value="IN01"/>
			<input type="hidden" id="smsId" name="smsId"/>
		</form>
	</div>
	<div id="smsDiv"></div>
</article>

<article id="alertArtice">
	<!-- 알림페이지 펼침 -->
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">메인화면 알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="IN01"/>
			<input type="hidden" id="alertCl" name="alertCl" value="A"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv"></div>
</article>

<article id = "authArtice" class="subConStit">
	<div class="tbBtnBox" style="margin-top: 15px;">
		<button type="submit" id="in01btnEdit" class="tbBtn">수정</button>
		<button type="submit" id="in01btn" class="tbBtn">저장</button>
		<button type="button" id="in01btnDelete" class="tbBtn">삭제</button>
		<button type="button" id="in01btnList" class="tbBtn">목록</button>
	</div>
</article>
</div>
