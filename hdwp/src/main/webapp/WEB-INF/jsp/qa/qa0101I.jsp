<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//TODO 결재쿼리 수정 //TODO 결재 (목록에서 결재된건만 조회되어야함)
//TODO 결재 (목록에서 결재된건만 조회되어야함) 상신중일때는 결재 테이블의 마지막 진행상황정보
var questFileObj;
var answerFileObj;
$(document).ready(function() {
	initForm();
	initEvent();
	detailView();
	initFile();
	//$('#wrap').authArtice(false);
	/*알람팝업창 초기화*/
	alertMode(2);
	/*결재팝업창 초기화*/
	apprMode(2);
	authShowHide();
	/* var data = $("#qa01SearchForm").serializeFormJSON();
	alert(JSON.stringify(data)); */
	$('#qa01InfoForm').find('#chkPvNm').html("비공개");//작성자 비공개여부 211124
});

function initForm(){
	//banKnd, answerDt
	ajaxComboForm("banKnd", "P07", '${qnaVO.banKnd}', "CHOICE","qa01InfoForm"); //영업의 종류
	//fnDatePickerImg("answerDt");
}

function initFile(){
	var questFileOptions = fileUploadOpt("qa01InfoForm", "questFileId", "fileuploader");
	var answerFileOptions = fileUploadOpt("qa01InfoForm", "answerFileId", "fileuploader2");
	questFileObj  = $("#fileuploader").uploadFile(questFileOptions);
	answerFileObj = $("#fileuploader2").uploadFile(answerFileOptions);

}

function initEvent(){

	//팝업 (알림)
    $('#alertBtn').click(function() {
    	alertMode(3);
    });

 	//팝업 (결재)
    $('#apprBtn').click(function() {
    	apprMode(3);
    });

  	//배정
    $('#qa01Btn01').click(function() {
    	//결재
		if(!apprLineDtlCheck()) return;
	   	var returnVal = gfncShowWindow("cm/cm1303P.hdwp","연구소사용자",500,410,null,"qa01InfoForm");
    });

  	//수정
    $('#qa01Btn02').click(function() {
    	var qnaIdx       = $('#qa01InfoForm').find('#qnaIdx').val();
    	var labSeYn      = $('#qa01InfoForm').find('#labSeYn').val();
    	var loginUserId  = $('#qa01InfoForm').find('#loginUserId').val();
    	var reqUserId    = $('#qa01InfoForm').find('#reqUserId').val();
    	var answerUserId = $('#qa01InfoForm').find('#answerUserId').val();

    	$('#subWrap').viewMode({
			mode:'edit'
		});

    	//의뢰자(의롸자이면서 연구소)
		if(loginUserId == reqUserId && labSeYn =='N'){ //순수 의롸자
			//$('#subWrap').roleAuth(false, "step1");
			$('#subWrap').find('#qa01Btn01').hide();//배정 숨김
			$('#subWrap').find('#qa01Btn06').show();//삭제 오픈
		}else if(loginUserId == answerUserId){ //답변자
			$('#subWrap').roleAuth(true, "step1");
			//$('#subWrap').find('#qa01Btn01').hide();//배정 숨김
			$('#qa01InfoForm').find('#chkPv').hide();//작성자 비공개여부 숨김처리 211124
			$('#qa01InfoForm').find('#chkPvNm').html("");//작성자 비공개여부 숨김처리 211124
		}else if(labSeYn =='Y'){//연구원 언제든지 수정/삭제 가능 220412
			$('#subWrap').find('#qa01Btn06').show();//삭제 오픈
		}

    });

  	//저장
    $('#qa01Btn03').click(function() {
    	if(formValidationCheck("qa01InfoForm")){
    		return;
    	}else{
    		if(!confirm('저장하시겠습니까.')){
        		return;
        	}
    		questFileObj.callBack = function(){answerFileObj.startUpload();}
    		answerFileObj.callBack = function(){qa01Save();}
    		questFileObj.startUpload();
    	}
    });

    //목록
    $('#qa01Btn04').click(function() {
    	fnViewPage('qa/qa0101M.hdwp', 'contents', null);
    });

  	//브랜드 찾기
	$('#qa01Btn05').click(function () {
		var returnVal = gfncShowWindow("cm/cm1201P.hdwp","브랜드관리",500,410,null,"qa01InfoForm");
	});

	//팝업창 출력
    $('#btnPop').click(function() {
   		var qnaIdx = '${qnaVO.qnaIdx}';
   		gfncShowWindowPrint("qa/qa0101p.hdwp?"+"qnaIdx="+qnaIdx,"popPrint");
 	});

  	//삭제
	$('#qa01Btn06').click(function () {
		if(!confirm("삭제하시겠습니까?"))
    		return;
		var obj = {
				qnaIdx : document.getElementById('qnaIdx').value,
				apprId : document.getElementById('apprId').value,
				alertId : document.getElementById('alertId').value
		}
		var delType = fnAjaxAction("qa/deleteQna.hdwp",obj);
		if(delType > 0) {
			alert('삭제되었습니다.');
			$('#qa01Btn04').click();
		}
	});
}

function qa01Save(){
	if($('#legalYn').prop('checked')){
		$('#legalYn').val('Y');
	}if($('#cookYn').prop('checked')){
		$('#cookYn').val('Y');
	}if($('#envirYn').prop('checked')){
		$('#envirYn').val('Y');
	}if($('#ingredYn').prop('checked')){
		$('#ingredYn').val('Y');
	}if($('#originYn').prop('checked')){
		$('#originYn').val('Y');
	}if($('#etcYn').prop('checked')){
		$('#etcYn').val('Y');
	}

	//작성자,의뢰부서 비공개여부 추가 211124
	if($('#chkPv').prop('checked')){
		$('#chkPv').val('Y');
	}

	var data = $("#qa01InfoForm").serializeFormJSON();
	//알람정보
	data.cm07VO = alertInfoSaveData();
	//결재 정보(저장시 결재 저장안함)
	if($('#subWrap').find('#apprForm').parent().parent().is(':visible')){
		//$('#qa01InfoForm').find('#answerUserNm').removeClass("inputCheck").addClass("inputCheck");
		data.cm11VO = apprLineDtlSaveData();
		if(data.cm11VO.saveType == 'noData' || data.cm11VO.saveType == 'noEdit'){
			return;
		}
	}else{
		//결재 정보(저장시 결재 저장안함)
		data.cm11VO = {saveType:'noData'};
	}

	//console.log(JSON.stringify(data));

	if(data.cm11VO.saveType == "save"){
		data.qnaState = 'P17004';
	}

	var qna = fnAjaxAction2("qa/saveQna.hdwp", JSON.stringify(data), 'POST');
	if(qna != null){
		alert('저장되었습니다.');
		fnViewPage('qa/qa0101M.hdwp', 'contents', null);
	}
}
/**
 * 상세보기
 */
function detailView(){
	var qnaIdx = '${qnaVO.qnaIdx}';

	if(!fnIsEmpty(qnaIdx)){
		var data = fnAjaxAction("qa/selectQna.hdwp", {qnaIdx:qnaIdx});

		fn_form_bind("qa01InfoForm", data);
		//qa01InfoForm.alertId.value = '${qnaVO.alertId}';
		//qa01InfoForm.createId.value = '${session.userId}';
	}
}
/**
 * type 1: 권한으로 미조회
 		2: 최초로드
 		3: 펼침
 */
function alertMode(type) {
 	switch(type){
 		case 1:
 			$('#alertArtice').hide();
 			break;
		case 2:
			commonDiv(1, 'qa01InfoForm');
			break;
		case 3:
			alertDivSetting(true);
			break;
		default: break;
	}
}
/**
 * type 1: 권한으로 미조회
 		2: 최초로드
 		3: 펼침
 */
function apprMode(type) {
	switch(type){
		case 1:
			$('#apprArtice').hide();
			break;
		case 2:
			commonDiv(2, 'qa01InfoForm');
			break;
		case 3:
			apprDivSetting(true);
			break;
		default: break;
	}
}

/**
   권한에 따른 show , hide
 */
function authShowHide(){
	var qnaIdx       = $('#qa01InfoForm').find('#qnaIdx').val();
	var labSeYn      = $('#qa01InfoForm').find('#labSeYn').val();
	var loginUserId  = $('#qa01InfoForm').find('#loginUserId').val();
	var reqUserId    = $('#qa01InfoForm').find('#reqUserId').val();
	var answerUserId = $('#qa01InfoForm').find('#answerUserId').val();

	if(fnIsEmpty(qnaIdx)){ // 최초 등록(작성자)
		$('#subWrap').viewMode({
			mode:'edit'
		});
		$('#subWrap').roleAuth(false, "step1");
		$('#subWrap').find('#qa01Btn01').hide();
		$('#subWrap').find('#btnPop').hide();
		$('#subWrap').find('#qa01Btn06').hide();//삭제 숨김
	}else{
		if(fnIsEmpty(answerUserId)){ //답변등록자 미등록
			var auth = (labSeYn =='Y')?true:false;
			$('#subWrap').viewMode({mode:'view', auth:auth});
			$('#subWrap').roleAuth(false, "step1");

			//의뢰자(의롸자이면서 연구소)
			if(loginUserId == reqUserId && labSeYn =='Y'){
				$('#subWrap').find('#qa01Btn01').show();//배정 오픈
				$('#subWrap').find('#qa01Btn02').hide();//수정숨김
			}else if(loginUserId == reqUserId && labSeYn =='N'){ //순수 의롸자
				$('#subWrap').find('#qa01Btn01').hide();//배정 숨김
				$('#subWrap').find('#qa01Btn06').show();//삭제 오픈
				$('#subWrap').find('#qa01Btn02').hide();//수정숨김
			}else if(loginUserId != reqUserId && labSeYn =='Y'){ //순수 연구소
				$('#subWrap').find('#qa01Btn01').show();//배정 오픈
				$('#subWrap').find('#qa01Btn02').hide();//수정숨김
			}

		}else if(!fnIsEmpty(answerUserId)){
			var auth = (labSeYn =='Y')?true:false;
			$('#subWrap').viewMode({mode:'view', auth:auth});
			if(answerUserId == loginUserId){
				$('#subWrap').find('#qa01Btn01').show();//배정 오픈
				$('#subWrap').find('#qa01Btn02').show();//수정 오픈
			}else{
				if(auth){
					$('#subWrap').find('#qa01Btn01').show();
					$('#subWrap').find('#qa01Btn02').show();//수정 오픈
				}
				//$('#subWrap').find('#qa01Btn02').hide();//수정 숨김
			}

		}
		/* var auth = ((loginUserId == reqUserId) || labSeYn =='Y')?true:false;
		$('#subWrap').viewMode({
			auth:auth
		}); */
	}

}

//배정 팝업 리턴
function getReturnAnswerValue (returnValue) {

	var qnaIdx       = $('#qa01InfoForm').find('#qnaIdx').val();
	var labSeYn      = $('#qa01InfoForm').find('#labSeYn').val();
	var loginUserId  = $('#qa01InfoForm').find('#loginUserId').val();
	var reqUserId    = $('#qa01InfoForm').find('#reqUserId').val();
	var answerUserId = $('#qa01InfoForm').find('#answerUserId').val();

	if(!fnIsEmpty(returnValue.userId)) {
		var saveType = fnAjaxAction("qa/updateAnswerUser.hdwp",{qnaIdx:qnaIdx, answerUserId:returnValue.userId});
		$('#qa01InfoForm').find('#answerUserId').val(returnValue.userId);
		$('#qa01InfoForm').find('#answerUserNm').val(returnValue.userNm);
		if(saveType == 1) {
			if(confirm("답변 담당자가 지정되었습니다. 목록으로 돌아가시겠습니까?")) {
				$('#qa01Btn04').click();
			}else{
				if(returnValue.userId == loginUserId){
					$('#subWrap').find('#qa01Btn02').show();
				}else{
					$('#subWrap').find('#qa01Btn02').hide();
				}
			}
		}
	}

}

//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#qa01InfoForm').find('#brandNm').val(returnValue.brandNm);
	$('#qa01InfoForm').find('#brandMstCd').val(returnValue.brandMstCd);
}

/* var data = $("#qa01SearchForm").serializeFormJSON();
alert(JSON.stringify(data)); */

</script>
<div id="subWrap">
<article class="subConStit">
	<h6 id="qnaNm">질의 상세</h6>
	<div class="tbBtnBox">
		<button type="button" id="qa01Btn01" class="tbBtn">배정</button>
		<button id="btnPop" class="tbBtn">출력</button>
	</div>
</article>

<form id="qa01InfoForm">
	<input type="hidden" id="qnaIdx"       name="qnaIdx"        value="${qnaVO.qnaIdx}" />
	<input type="hidden" id="qnaState"     name="qnaState"      value="${qnaVO.qnaState}" />
	<input type="hidden" id="alertId"      name="alertId"       value="${qnaVO.alertId}" />
	<input type="hidden" id="apprId"       name="apprId"        value="${qnaVO.apprId}" />
	<input type="hidden" id="questFileId"  name="questFileId"   value="${qnaVO.questFileId}" />
	<input type="hidden" id="answerFileId" name="answerFileId"  value="${qnaVO.answerFileId}" />
	<input type="hidden" id="labSeYn" name=labSeYn  value="${userInfoVO.labSeYn}" />
	<input type="hidden" id="loginUserId" name=labSeYn  value="${userInfoVO.userId}" />
	<input type="hidden" id="fileSe" name="fileSe" value="QA01">
	<table class="tb02 mgT20 mgB20">
		<tr>
			<th class="wd13p">의뢰부서</th>
			<td>
				<input type="hidden" id="reqDeptCd" name="reqDeptCd" value="${qnaVO.reqDeptCd}" />
				<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd80p"  value="${qnaVO.reqDeptNm}"  readonly="readonly"/>
			</td>
			<th class="wd8p">의뢰자</th>
			<td>
				<input type="hidden" id="reqUserId" name="reqUserId" value="${qnaVO.reqUserId}"  />
				<input type="text" id="reqUserNm" name="reqUserNm" class=" anAble" value="${qnaVO.reqUserNm}" />
				<!-- 의뢰자,의뢰부서 비공개여부 추가 211124 -->
				<input type="checkbox" id="chkPv" name="chkPv" class="wd10 mgL5" <c:if test="${qnaVO.chkPv == 'Y' && qnaVO.chkPv != null}">checked="checked"</c:if> />
				<label id="chkPvNm"></label>
			</td>
			<th class="wd10p">답변담당자</th>
			<td colspan="3">
				<input type="hidden" id="answerUserId" name="answerUserId" value="${qnaVO.answerUserId}" />
				<input type="text" id="answerUserNm" name="answerUserNm" value="${qnaVO.answerUserNm}" class=" anAble" />
			</td>
		</tr>
		<tr>
			<th class="ensTh">영업의 종류</th>
			<td>
				<select id="banKnd" name="banKnd" value="${qnaVO.banKnd}" class="inputCheck wd80p" ></select>
			</td>
			<th>브랜드</th>
			<td>
				<input type="hidden" id="brandMstCd" name="brandMstCd" value="${qnaVO.brandMstCd}" />
				<input type="text" id="brandNm" name="brandNm" value="${qnaVO.brandNm}" class=" anAble" />
				<button type="button" id="qa01Btn05" class="tbBtn">브랜드 찾기</button>
			</td>
			<th>공개여부</th>
			<td colspan="3">
				<input type="radio" id="openYn1" name="openYn" readonly="readonly" value="Y" <c:if test="${qnaVO.openYn == 'Y' || qnaVO.openYn == null}">checked="checked"</c:if>>공개
		 		<input type="radio" id="openYn2" name="openYn" readonly="readonly" value="N" <c:if test="${qnaVO.openYn == 'N'}">checked="checked"</c:if>>비공개
			</td>
		</tr>
		<tr>
			<th class="ensTh">질의 제목</th>
			<td colspan = "3">
				<input type="text" id="questSubject"  name="questSubject" value="${qnaVO.questSubject}"  class="inputCheck reset wd80p" />
		    </td>
		    <th class="wd7p">답변일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="answerDt" name="answerDt" class="anAble" value="${qnaVO.answerDt}" /></div>
			</td>
		</tr>
		<tr>
			<th>질의 유형</th>
			<td colspan = "7">
				<input type="checkbox" id="legalYn" name="legalYn" class="wd10" value="Y" <c:if test="${qnaVO.legalYn == 'Y' && qnaVO.legalYn != null}">checked="checked"</c:if>/>법적서류
				<input type="checkbox" id="cookYn" name="cookYn" class="wd10 mgL5" value="Y" <c:if test="${qnaVO.cookYn == 'Y' && qnaVO.cookYn != null}">checked="checked"</c:if>/>조리기구
				<input type="checkbox" id="envirYn" name="envirYn" class="wd10 mgL5" value="Y" <c:if test="${qnaVO.envirYn == 'Y' && qnaVO.envirYn != null}">checked="checked"</c:if>/>환경위생
				<input type="checkbox" id="ingredYn" name="ingredYn" class="wd10 mgL5" value="Y" <c:if test="${qnaVO.ingredYn == 'Y' && qnaVO.ingredYn != null}">checked="checked"</c:if>/>식재료관리
				<input type="checkbox" id="originYn" name="originYn" class="wd10 mgL5" value="Y" <c:if test="${qnaVO.originYn == 'Y' && qnaVO.originYn != null}">checked="checked"</c:if>/>원산지
				<input type="checkbox" id="etcYn" name="etcYn" class="wd10 mgL5" value="Y" <c:if test="${qnaVO.etcYn == 'Y' && qnaVO.etcYn != null}">checked="checked"</c:if>/>기타
		    </td>
		</tr>
		<tr>
			<th>질의</th>
			<td colspan = "7">
		    	<textarea name="questContent" id="questContent" class="reset">${qnaVO.questContent}</textarea>
		    </td>
		</tr>
		<tr>
			<th>질의파일</th>
			<td colspan = "7">
				<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
				</div>
		    </td>
		</tr>
		<tr class="step1">
			<th>답변</th>
			<td colspan = "7" >
		    	<textarea name="answerContent" id="answerContent">${qnaVO.answerContent}</textarea>
		    </td>
		</tr>
		<tr class="step1">
			<th>답변첨부</th>
			<td colspan = "7">
				<div id="fileManageDiv2">
					<div id="fileuploader2">파일추가</div>
					<div id="fileuploader2Output"></div>
				</div>
		    </td>
		</tr>
	</table>
</form>

<article class="step1">
	<!-- 알림페이지 펼침 -->
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="QA01"/>
			<input type="hidden" id="alertCl" name="alertCl" value="B"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv" class="acoBtn"></div>

</article>
<article class="step1">
	<!--결재페이지 펼침 -->
	<div class="w100p" style="margin-top: 10px;">
		<div id="apprBtn" class="alertBtn">결재</div>
		<form id="apprForm" onsubmit="return false;">
			<input type="hidden" id="apprSe" name="apprSe" value="QA01"/>
			<input type="hidden" id="apprId" name="apprId"/>
		</form>
	</div>
	<div id="apprDiv" class="acoBtn"></div>
</article>
<article class="subConStit">
	<div class="tbBtnBox">
		<button type="button" id="qa01Btn02" class="tbBtn">수정</button>
		<button type="button" id="qa01Btn06" class="tbBtn">삭제</button>
		<button type="button" id="qa01Btn03" class="tbBtn">저장</button>
		<button type="button" id="qa01Btn04" class="tbBtn">목록</button>
	</div>
</article>
</div>