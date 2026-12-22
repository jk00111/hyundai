<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var FileObj = null;
//smartEdit 객체
var oEditors = null;

$(document).ready(function() {
	checkBox()
	initFile();
	detailView();

	fn_fsMoveImp('moveTest');
	fnDatePickerImg("ntfcDate");
	fnDatePickerImg("popBeginDate");
	fnDatePickerImg("popEndDate");
	fnDatePickerImg("exeDate1");
	fnDatePickerImg("exeDate2");
	fnDatePickerImg("exeDate3");
	fnDatePickerImg("exeDate4");
	fnDatePickerImg("exeDate5");
	$('#ntfcDate').val(fnGetToday(0,0));
	$('#popBeginDate').val(fnGetToday(0,0));
	$('#popEndDate').val(fnGetToday(0,0));
	//$('#exeDate1').val(fnGetToday(0,0));
	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	if(viewMode === "edit")
		fnpopSet([1,3], "in0201iDiv", "saveForm", viewMode, 2);

	var modeObj = $('#in0201iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});
	btnEvent(modeObj);
});

function initFile(){
	$('#saveForm').find('#fileId').val('${in02VO.fileId}');
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}
function initFileToMain(){ //메인에서 들어왔을때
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
}
function btnEvent(modeObj){
	//수정
	$('#in02btnEdit').click(function(){
		fnpopSet([1,3], "in0201iDiv", "saveForm", "edit", 2);
		modeObj = $('#in0201iDiv').viewMode({mode:'edit',callBack:initEdit});

		if (saveForm.tempYn.value =="N"){
			in02btnTemp.style.display = "none";
		}else if (saveForm.tempYn.value =="Y" || saveForm.tempYn.value ==""){
			in02btnTemp.style.display = "";
		}
	});
    //저장
    $('#in02btn').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in02Save(1);}
    		FileObj.startUpload();
    	}
    });
    //임시저장
    $('#in02btnTemp').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in02Save(2);}
    		FileObj.startUpload();
    	}
    });
  	//팝업 (알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "in0201iDiv", "saveForm", modeObj.getMode(), 1);
    });
  	//팝업(SMS)
  	$('#smsBtn').click(function(){
  		fnpopSet([3], "in0201iDiv", "saveForm", modeObj.getMode(), 1);
  	});
    //목록
 	 $('#in02btnList').click(function() {
 		fnViewPage('in/in0201m.hdwp', 'contents', null);
 	 });

 	 //삭제
     $('#in02btnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
     		return;
     	if(formValidationCheck("saveForm")){
     		return;
     	}else{
     		var data = $("#saveForm").serializeFormJSON();
     		var saveType = fnAjaxAction("in/lawordDelete.hdwp",data,'POST');

     		if(saveType == 1)
     			alert('삭제가 완료되었습니다.');
     		fnViewPage('in/in0201m.hdwp', 'contents', null);
       		}
     });

 	 //팝업창 미리보기
     $('#in02BtnPop').click(function() {
    	var lawInfoIdx = '${in02VO.lawInfoIdx}';
    	gfncShowWindowPrint("in/pop/in0201p.hdwp?"+"lawInfoIdx="+lawInfoIdx,"popPrint");
  	 });

}

function in02Save(caseNum){
	if($('#cal1').prop('checked')){
		$('#cal1').val('Y');
	}
	if($('#cal2').prop('checked')){
		$('#cal2').val('Y');
	}
	if($('#cal3').prop('checked')){
		$('#cal3').val('Y');
	}
	if($('#cal4').prop('checked')){
		$('#cal4').val('Y');
	}
	if($('#cal5').prop('checked')){
		$('#cal5').val('Y');
	}
	var data = $("#saveForm").serializeFormJSON();


	var saveType = null;
	if(caseNum == 1){
		//알람 정보
		data.cm07VO = alertInfoSaveData();
		data.cm06VO = smsInfoSaveData();
		if(data.cm06VO.saveType == "noVali") {
			//smsMsg입력되지 않음...
			return;
		}
		saveType = fnAjaxAction2("in/lawordSave.hdwp",JSON.stringify(data),'POST');
	}else if(caseNum == 2){
		saveType = fnAjaxAction2("in/lawordSaveTemp.hdwp",JSON.stringify(data),'POST');
	}
	//return 값 저장
	if(saveType == 1 || saveType == 2){
		alert('저장되었습니다');
		fnViewPage('in/in0201m.hdwp', 'contents', null);
	}
}
/**
 * 상세보기
 */
function detailView(){
	var lawInfoIdx = '${in02VO.lawInfoIdx}';

	if(!fnIsEmpty(lawInfoIdx)){
		var data = fnAjaxAction("in/selectLawordDtl.hdwp", {lawInfoIdx:lawInfoIdx});

		fn_form_bind("saveForm", data);
		saveForm.createId.value = '${session.userId}';
	}else{
		//$('#viewPop').hide(); //팝업창 미로보기
	}
}

function checkBox(){
	if($('#cal1').prop('checked')){
		$('#cal1').val('Y');
	}
	if($('#cal2').prop('checked')){
		$('#cal2').val('Y');
	}
	if($('#cal3').prop('checked')){
		$('#cal3').val('Y');
	}
	if($('#cal4').prop('checked')){
		$('#cal4').val('Y');
	}
	if($('#cal5').prop('checked')){
		$('#cal5').val('Y');
	}


}

function fn_fsMoveImp(id){
 if( id.indexOf("#") == -1 ){
  id = "#"+id;
 }
 $(id).find("input:text, input:radio, input:checkbox, select").keyup(function(e){
  var ths = $(this);
  fn_fsMoveCmn(e.keyCode,ths);
 });
}

/*37: ←, 38: ↑, 39: →, 40: ↓ */
function fn_fsMoveCmn(key,ths){
 var tName = $(ths).prop("tagName").toLowerCase();
 if (key == 37) {
  leftFsCmn(ths);
 }
 if (key == 38 && tName.indexOf("select") == -1) {
  upFsCmn(ths);
 }
 if (key == 39) {
  rightFsCmn(ths);
 }
 if (key == 40 && tName.indexOf("select") == -1) {
  downFsCmn(ths);
 }
}

/*왼쪽으로 이동*/
function leftFsCmn(ths){
 var tdObj = ths.parents("td").eq(0);
 if( tdObj.prev().children("input[type=text]").length > 0 ){
  tdObj.prev().children("input[type=text]").eq(0).select();
  return;
 }
 if( tdObj.prev().children("input[type=checkbox]").length > 0 ){
  tdObj.prev().children("input[type=checkbox]").eq(0).focus();
  return;
 }
 if( tdObj.prev().children("select").length > 0 ){
  tdObj.prev().children("select").eq(0).focus();
  return;
 }
 if( tdObj.prev().prev().children("input[type=text]").length > 0 ){
  tdObj.prev().prev().children("input[type=text]").eq(0).select();
  return;
 }
 if( tdObj.prev().prev().children("input[type=checkbox]").length > 0 ){
  tdObj.prev().prev().children("input[type=checkbox]").eq(0).focus();
  return;
 }
 if( tdObj.prev().prev().children("select").length > 0 ){
  tdObj.prev().prev().children("select").eq(0).focus();
  return;
 }
}

/*오른쪽으로 이동*/
function rightFsCmn(ths){
 var tdObj = ths.parents("td").eq(0);
 if( tdObj.next().children("input[type=text]").length > 0 ){
  tdObj.next().children("input[type=text]").eq(0).select();
  return;
 }
 if( tdObj.next().children("input[type=checkbox]").length > 0 ){
  tdObj.next().children("input[type=checkbox]").eq(0).focus();
  return;
 }
 if( tdObj.next().children("select").length > 0 ){
  tdObj.next().children("select").eq(0).focus();
  return;
 }
 if( tdObj.next().next().children("input[type=text]").length > 0 ){
  tdObj.next().next().children("input[type=text]").eq(0).select();
  return;
 }
 if( tdObj.next().next().children("input[type=checkbox]").length > 0 ){
  tdObj.next().next().children("input[type=checkbox]").eq(0).focus();
  return;
 }
 if( tdObj.next().next().children("select").length > 0 ){
  tdObj.next().next().children("select").eq(0).focus();
  return;
 }
}

/*위로 이동*/
function upFsCmn(ths){
 var tdObj = ths.parents("td").eq(0);
 var tdIdx = tdObj.index();
 var trObj = tdObj.parents("tr").eq(0);
 var trIdx = trObj.index();
 if( trIdx > 0 ){
  var ptdObj = trObj.prev().children("td").eq(tdIdx);
  if( ptdObj.children("input[type=text]").length > 0 ){
   ptdObj.children("input[type=text]").eq(0).select();
   return;
  }
  if( ptdObj.children("input[type=checkbox]").length > 0 ){
   ptdObj.children("input[type=checkbox]").eq(0).focus();
   return;
  }
 }
}

/*아래로 이동*/
function downFsCmn(ths){
 var tdObj = ths.parents("td").eq(0);
 var tdIdx = tdObj.index();
 var trObj = tdObj.parents("tr").eq(0);
 var trIdx = Number(trObj.index())+1;
 if( trIdx < $("#fsMove").children("tr").length ){
  var ntdObj = trObj.next().children("td").eq(tdIdx);
  if( ntdObj.children("input[type=text]").length > 0 ){
   ntdObj.children("input[type=text]").eq(0).select();
   return;
  }
  if( ntdObj.children("input[type=checkbox]").length > 0 ){
   ntdObj.children("input[type=checkbox]").eq(0).focus();
   return;
  }
 }
}

function exeDateCheck(i){

	if($('#smscheck'+i).is(":checked")) {

		$('#hSendTimeCheck').prop("checked", true);

		$('#hSendDate').datepicker("option", "disabled", false);
		$('#hSendTime1').attr("readonly", false);
		$('#hSendTime2').attr("readonly", false);
		$('#smsMsg').val($('#etc'+i).val());
		smsMsgSetting();
		$('#hSendDate').val($('#exeDate'+i).val());
		$('#hSendTime1').val('01');
		$('#hSendTime2').val('00');
		$('#smsDiv').show();
		$('#smsDiv').focus();
	} else {
		$('#hSendTimeCheck').prop("checked", false);
		$('#smsMsg').val("");
		$('#hMsgByte').val("");
		$('#smsDiv').hide();
		$('#hSendTime1').attr("readonly", true);
		$('#hSendTime2').attr("readonly", true);
		$('#hSendDate').val("");
		$('#hSendTime1').val("");
		$('#hSendTime2').val("");
		$('#hSendDate').datepicker("option", "disabled", true);
	}
}

</script>
<div id="in0201iDiv">
<article class="subConStit">
<h6>법령정보 상세</h6>
<div id="viewPop" class="tbBtnBox">
	<button id="in02BtnPop" class="tbBtn">출력</button>
</div>
</article>

<form id="saveForm">
	   <input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
	   <input type="hidden" id="fileId" name="fileId" >
	   <input type="hidden" id="lawInfoIdx" name="lawInfoIdx" value="${in02VO.lawInfoIdx}">
	   <input type="hidden" id="fileSe" name="fileSe" value="IN02">
	   <input type="hidden" id="tempYn" name="tempYn">
	<table id = tblAttFiles class="tb02 mgT20 mgB20">
	<tbody id="moveTest">
	<tr>
    <th class="ensTh wd10p">제목</th>
    <td colspan = "5">
 	   <input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
    </td>
    </tr>
    <tr>
    <th class="wd12p">키워드</th>
    <td colspan = "2">
    	<input type="text" id="keyword" name="keyword" class="wd80p"/> (#키워드)
    </td>
    <th class="wd10p">소관부처</th>
    <td colspan = "2">
   		<input type="text" id="ministry" name="ministry" class="wd100p"/>
    </td>
    </tr>
    <tr>
    <th class="ensTh wd10p">법령구분</th>
   	<td>
   		<input type="radio" id="lawSe" name="lawSe" value="P01001" checked>입법예고
   		<input type="radio" id="lawSe" name="lawSe" value="P01002">행정예고
   		<input type="radio" id="lawSe" name="lawSe" value="P01003">제·개정
   	</td>
	<th class="wd12p">고시/공고번호</th>
    <td>
    	<input type="text" id="ntfcNo" name="ntfcNo" class="wd100p"/>
    </td>
    <th class="wd10p">고시/공고일</th>
    <td>
    	<div class="dateBox dateBox1"><input type="text" id="ntfcDate" name="ntfcDate"/></div>
    </td>
   	</tr>
    <tr>
	<th class="ensTh wd12p">팝업설정</th>
    <td colspan = "3">
	  	<input type="radio" id="popY" name="popYn" value="Y" checked>Y
	   	<input type="radio" id="popN" name="popYn" value="N">N
	 	<div class="dateBox dateBox1"><input type="text" id="popBeginDate" name="popBeginDate"/></div>
	    <span class="mgL5 mgR5"> ~ </span>
	    <div class="dateBox dateBox2"><input type="text" id="popEndDate" name="popEndDate"/></div>
  	</td>
	<th class="wd10p">중요</th>
	    <td colspan = "3">
	  		<input type="radio" id="notiYn" name="notiYn" value = "Y"/> Y
	  		<input type="radio" id="notiYn" name="notiYn" value = "N" checked/> N
	    </td>
   	</tr>

	<tr>
	<th class="wd12p">시행일자1</th>
	<td>
		<input type="checkbox" id="cal1" name="cal1">
		<div class="dateBox dateBox1"><input type="text" id="exeDate1" name="exeDate1"/></div>
		<input type="checkbox" id="smscheck1" name="smscheck1"onclick="exeDateCheck('1')"/> 문자발송
	</td>
	<th class="wd12p">비고1</th>
    <td colspan="3">
    	<input type="text" id="etc1" name="etc1" class="wd100p"/>
    </td>
    </tr>
    <tr>
	<th class="wd12p">시행일자2</th>
	<td>
		<input type="checkbox" id="cal2" name="cal2"/>
		<div class="dateBox dateBox2"><input type="text" id="exeDate2" name="exeDate2"/></div>
		<input type="checkbox" id="smscheck2" name="smscheck2"onclick="exeDateCheck(2)"/> 문자발송
	</td>
	<th class="wd12p">비고2</th>
    <td colspan="3">
    	<input type="text" id="etc2" name="etc2" class="wd100p"/>
    </td>
    </tr>
    <tr>
	<th class="wd12p">시행일자3</th>
	<td>
		<input type="checkbox" id="cal3" name="cal3"/>
		<div class="dateBox dateBox3"><input type="text" id="exeDate3" name="exeDate3"/></div>
		<input type="checkbox" id="smscheck3" name="smscheck3"onclick="exeDateCheck(3)"/> 문자발송
	</td>
	<th class="wd12p">비고3</th>
    <td colspan="3">
    	<input type="text" id="etc3" name="etc3" class="wd100p"/>
    </td>
    </tr>
    <tr>
	<th class="wd12p">시행일자4</th>
	<td>
		<input type="checkbox" id="cal4" name="cal4"/>
		<div class="dateBox dateBox4"><input type="text" id="exeDate4" name="exeDate4"/></div>
		<input type="checkbox" id="smscheck4" name="smscheck4"onclick="exeDateCheck(4)"/> 문자발송
	</td>
	<th class="wd12p">비고4</th>
    <td colspan="3">
    	<input type="text" id="etc4" name="etc4" class="wd100p"/>
    </td>
    </tr>
    <tr>
	<th class="wd12p">시행일자5</th>
	<td>
		<input type="checkbox" id="cal5" name="cal5"/>
		<div class="dateBox dateBox5"><input type="text" id="exeDate5" name="exeDate5"/></div>
		<input type="checkbox" id="smscheck5" name="smscheck5"onclick="exeDateCheck(5)"/> 문자발송
	</td>
	<th class="wd12p">비고5</th>
    <td colspan="3">
    	<input type="text" id="etc5" name="etc5" class="wd100p"/>
    </td>
    </tr>
	</tbody>
	</table>
	<article class="subConStit">
	<h6>제·개정 사유</h6>
	</article>
	<table class="tb02 mgT20 mgB20">
	   	<tr>
	    <th class="wd130">
	    	<input type="radio" id="lgrfSe" name="lgrfSe" value="L" checked/> 제정
	    	<input type="radio" id="lgrfSe" name="lgrfSe" value="R"/> 개정
	    </th>
	    <td>
	    	<textarea rows="13" name="lgrfReason" id="lgrfReason"></textarea>
	    </td>
	    </tr>
	</table>
	<article class="subConStit">
		<h6>요약 정리</h6>
	</article>
	<table class="tb02 mgT20 mgB20">
		<tr>
	    <th class="ensTh">요약정리</th>
		<td>
			<textarea rows="40" name="content" id="content" class="w100p editor inputCheck"></textarea>
		</td>
		</tr>
	    <tr>
	    <th>파일첨부</th>
	    <td colspan = "3">
	    	<div id="fileManageDiv">
			<div id="fileuploader">파일추가</div>
			<div id="fileuploaderOutput"></div>
			</div>
	    </td>
	</table>
	<input type="hidden" id="smsId" name="smsId"/>
	<input type="hidden" id="alertId" name="alertId" />
	</form>

<article id="smsArtice">
	<div class="w100p" style="margin-top: 10px;">
		<div id="smsBtn" class="alertBtn">문자발송</div>
		<form id="smsForm" onsubmit="return false;">
			<input type="hidden" id="smsSe" name="smsSe" value="IN02"/>
			<input type="hidden" id="smsId" name="smsId"/>
		</form>
	</div>
	<div id="smsDiv"></div>
</article>

<article id="alertArtice" class="lv1 lv2 lv3">
	<!-- 알림페이지 펼침 -->
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="IN02"/>
			<input type="hidden" id="alertCl" name="alertCl" value="A"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv"></div>

</article>

	<article id = "authArtice" class="subConStit">
	<div id = #in0201iDiv class="tbBtnBox">
		<button type="submit" id="in02btnEdit" class="tbBtn">수정</button>
		<button type="submit" id="in02btnTemp" class="tbBtn">임시저장</button>
		<button type="submit" id="in02btn" class="tbBtn">저장</button>
		<button type="button" id="in02btnDelete" class="tbBtn">삭제</button>
		<button type="button" id="in02btnList" class="tbBtn">목록</button>
	</div>
	</article>
</div>