<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var fileObj;
$(document).ready(function() {
	initEvent();
	initFile();

	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	$('#subWrap').viewMode({
		mode:viewMode,
		auth:auth
	});

	/* var data = $("#qa02SearchForm").serializeFormJSON();
	alert(JSON.stringify(data)); */

});

function initFile(){
	var fileOpt = fileUploadOpt("qa02InfoForm", "fileId", "fileuploader");
	if(true){ //파일삭제권한
		fileOpt.showDelete = false;
	}
	fileObj  = $("#fileuploader").uploadFile(fileOpt);
}

function initEvent(){

	//수정
    $('#qa02Btn01').click(function() {
    	$('#subWrap').viewMode({
    		mode:'edit'
    	});
    });

	//저장
    $('#qa02Btn02').click(function() {
    	if(formValidationCheck("qa02InfoForm")){
    		return;
    	}else{
    		if(!confirm('저장하시겠습니까.')){
        		return;
        	}

    		fileObj.callBack = function(){qa02Save();}
    		fileObj.startUpload();

    	}

    });

    //목록
    $('#qa02Btn03').click(function() {
    	fnViewPage('qa/qa0201M.hdwp', 'contents', null);
    });
  	//팝업창 출력
    $('#btnPop').click(function() {
   		var auintIdx = '${auintVO.auintIdx}';
   		gfncShowWindowPrint("qa/qa0201p.hdwp?"+"auintIdx="+auintIdx,"popPrint");
 	 });
  	
  	//삭제
    $('#qa02BtnDelete').click(function() {
   	 if(!confirm("삭제하시겠습니까?"))
   		return;
    	
   		var data = $("#qa02InfoForm").serializeFormJSON();
   		var saveType = fnAjaxAction("qa/auintDelete.hdwp",data,'POST');

   		if(saveType == 1)
   			alert('삭제가 완료되었습니다.');
   			fnViewPage('qa/qa0201M.hdwp', 'contents', null);
        });

}

function qa02Save(){
	var data = $("#qa02InfoForm").serializeFormJSON();
	//console.log(JSON.stringify(data));
	var qna = fnAjaxAction2("qa/saveAuint.hdwp", JSON.stringify(data), 'POST');
	if(qna != null){
		alert('저장되었습니다.');
		fnViewPage('qa/qa0201M.hdwp', 'contents', null);
	}
}

/* var data = $("#qa02SearchForm").serializeFormJSON();
alert(JSON.stringify(data)); */

</script>
<div id="subWrap">
<article class="subConStit">
	<h6>유권해석 상세</h6>
	<div id="viewPop" class="tbBtnBox">
		<button id="btnPop" class="tbBtn">출력</button>
	</div>
</article>

<form id="qa02InfoForm">
	<input type="hidden" id="auintIdx"       name="auintIdx"        value="${auintVO.auintIdx}" />
	<input type="hidden" id="fileId" name="fileId" value="${auintVO.fileId}" >
	<input type="hidden" id="fileSe" name="fileSe" value="QA02">
	<table class="tb02 mgT20 mgB20">
		<tr>
			<th class="ensTh wd10p">제목</th>
			<td>
				<input type="text" id="questSubject"  name="questSubject" value="${auintVO.questSubject}"  class="inputCheck reset wd100p" />
		    </td>
		    <th class="wd10p">작성자</th>
		    <td>
				<input type="text" id="createNm"  name="createNm" value="${auintVO.createNm}" class="anAble" />
		    </td>
		    <th class="wd7p">중요</th>
		    <td>
		  		<input type="radio" id="notiYn" name="notiYn" value = "Y" <c:if test="${auintVO.notiYn == 'Y'}">checked="checked"</c:if>> Y
		  		<input type="radio" id="notiYn" name="notiYn" value = "N" <c:if test="${auintVO.notiYn == 'N'|| auintVO.notiYn == null}">checked="checked"</c:if>> N
		    </td>
		</tr>
		<tr>
			<th class="ensTh">질의내용</th>
			<td colspan = "5">
		    	<textarea name="questContent" id="questContent" class="inputCheck reset">${auintVO.questContent}</textarea>
		    </td>
		</tr>
		<tr>
			<th>처리기관</th>
			<td colspan = "3">
		    	<input type="text" id="ministry"  name="ministry" value="${auintVO.ministry}"  class="reset wd100p"/>
		    </td>
		    <th>담당자</th>
			<td>
		    	<input type="text" id="ministryChrg"  name="ministryChrg" value="${auintVO.ministryChrg}" class="reset" />
		    </td>
		</tr>
		<tr>
			<th>답변</th>
			<td colspan = "5" >
		    	<textarea name="answerContent" id="answerContent" class="reset">${auintVO.answerContent}</textarea>
		    </td>
		</tr>
		<tr>
			<th>파일첨부</th>
			<td colspan = "5">
				<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
				</div>
		    </td>
		</tr>
	</table>
</form>
<article id="saveArtice" class="subConStit">
	<div class="tbBtnBox">
		<button type="button" id="qa02Btn01" class="tbBtn">수정</button>
		<button type="button" id="qa02Btn02" class="tbBtn">저장</button>
		<button type="button" id="qa02BtnDelete" class="tbBtn">삭제</button>
		<button type="button" id="qa02Btn03" class="tbBtn">목록</button>
	</div>
</article>
</div>