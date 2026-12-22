<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">

var extraObj = null;
var oEditors = null;

$(document).ready(function() {

	fnDatePickerImg("ntfcDate");
	$('#ntfcDate').val(fnGetToday(0,0));

	detailView();
	initFile();

	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	//팝업
	fnpopSet([1], "in0701iDiv", "saveForm", viewMode, 2);
	//수정모드
	var modeObj = $('#in0701iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});
	btnEvent(modeObj);
});

function initFile(){
	//saveForm.fileId.value = '${in07VO.fileId}'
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
	$('#in07btnEdit').click(function() {
		$('#in0701iDiv').viewMode({mode:'edit',callBack:initEdit});

		if (saveForm.tempYn.value =="N"){
			in07btnTemp.style.display = "none";
		}else if (saveForm.tempYn.value =="Y" || saveForm.tempYn.value ==""){
			in07btnTemp.style.display = "";
		}
	});

    //저장
    $('#in07btn').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in07Save(1);}
    		FileObj.startUpload();
    	}
    });

    //임시저장
    $('#in07btnTemp').click(function() {
    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("임시 저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in07Save(2);}
    		FileObj.startUpload();
    	}
    });

  	//팝업 (알림)
    $('#alertBtn').click(function() {
    	fnpopSet([1], "in0701iDiv", "saveForm", modeObj.getMode(), 1);
    });

    //목록
 	$('#in07btnList').click(function() {
 		fnViewPage('in/in0701m.hdwp', 'contents', null);
 	});

 	//삭제
    $('#in07btnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
     		return;
     	if(formValidationCheck("saveForm")){
     		return;
     	}else{
     		var data = $("#saveForm").serializeFormJSON();
     		var saveType = fnAjaxAction("in/impisNonDelete.hdwp",data,'POST');

     		if(saveType == 1)
     			alert('삭제가 완료되었습니다.');
  		   		fnViewPage('in/in0701m.hdwp', 'contents', null);
     		}
     });
    //팝업창 출력
    $('#btnPop').click(function() {
    	var impisNonIdx = '${in07VO.impisNonIdx}';
   		gfncShowWindowPrint("in/pop/in0701p.hdwp?"+"impisNonIdx="+impisNonIdx,"popPrint");
 	 });
}

function in07Save(caseNum){
	var data = $("#saveForm").serializeFormJSON();

	var saveType =  '';
	if(caseNum == 1){
		data.cm07VO = alertInfoSaveData();//알람정보
		saveType = fnAjaxAction2("in/impisNonSave.hdwp",JSON.stringify(data),'POST');
	}else{
		saveType = fnAjaxAction2("in/impisNonSaveTemp.hdwp",JSON.stringify(data),'POST');
	}

	alert('저장이 완료되었습니다.');
	fnViewPage('in/in0701m.hdwp', 'contents', null);
}
/**
 * 상세보기
 */
function detailView(){

	var impisNonIdx = '${in07VO.impisNonIdx}';

	if(!fnIsEmpty(impisNonIdx)){
		var data = fnAjaxAction("in/selectImpisNon.hdwp", {impisNonIdx:impisNonIdx});

		fn_form_bind("saveForm", data);
		saveForm.createId.value = '${session.userId}';
	}
}
</script>
<div id="in0701iDiv">
<article class="subConStit">
<h6>수입부적합 상세</h6>
<div id="viewPop" class="tbBtnBox">
	<button id="btnPop" class="tbBtn">출력</button>
</div>
</article>

	<form id="saveForm">
	<input type="hidden" id="impisNonIdx" name="impisNonIdx" vlaue="${in07VO.impisNonIdx}">
	<input type="hidden" id="tempYn" name="tempYn" >
		<table class="tb02 mgT20 mgB20">
			<tr>
		    <th class="wd10p">작성자</th>
		    <td>
		 	    <input type="text" id="userNm" name="userNm" class="anAble"  value="${session.userNm}" disabled="disabled"/>
 			    <input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
		    </td>
		    <td>
		    <th class="wd10p">공고일자</th>
		    <td>
		 	   <div class="dateBox dateBox1"><input type="text" id="ntfcDate" name="ntfcDate"/></div>
		    </td>
		    <th class="wd10p">등록일</th>
			<td>
				<input type="text" id="createDate" name="createDate" class="anAble"  disabled="disabled"/>
			</td>
			</tr>
		  	<tr>
		    <th class="ensTh wd10p">제목</th>
		    <td colspan = "4">
		  	  <input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
		    </td>
		    <th class="wd10p">중요</th>
		    <td>
		  		<input type="radio" id="notiYn" name="notiYn" value = "Y"/> Y
		  		<input type="radio" id="notiYn" name="notiYn" value = "N" checked/> N
		    </td>
		   	<tr>
		    <th class="wd10p">소관부처</th>
		    <td>
		   	  <input type="text" id="ministry" name="ministry" class="wd100p"/>
		    </td>
		    <td>
		    <th class="wd10p">부서명</th>
		    <td>
		 	   <input type="text" id="ministryDeptNm" name="ministryDeptNm" class="wd100p"/>
		    </td>
		    <th class="wd10p">담당자</th>
		    <td>
		 	   <input type="text" id="ministryChrg" name="ministryChrg" class="wd100p"/>
		    </td>
		    </tr>
		    <tr>
		    <th class="wd10p">원산지</th>
		    <td>
		   	  <input type="text" id="origin" name="origin" class="wd100p"/>
		    </td>
		    <td>
		    <th class="wd10p">품목</th>
		    <td>
		 	   <input type="text" id="items" name="items" class="wd100p"/>
		    </td>
		    <th class="wd10p">항목</th>
		    <td>
		 	   <input type="text" id="clause" name="clause" class="wd100p"/>
		    </td>
		    </tr>
		    <tr>
		    <th class="wd10p">제조업소<br>(소재지)</th>
		    <td colspan=6>
		   	  <input type="text" id="location" name="location" class="wd100p"/>
		    </td>
		   	<tr>
		    <th class="ensTh wd10p">내용</th>
		    <td colspan = "7" class="hei300">
		    	<textarea rows="30" name="content" id="content" class="editor inputCheck"></textarea>
		    </td>
		    <tr>
		    <th class="wd10p">파일첨부</th>
		    <td colspan = "7">
		    	<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
					<input type="hidden" id="fileId" name="fileId" >
					<input type="hidden" id="fileSe" name="fileSe" value="IN07">
				</div>
		    </td>
		    <tr>
		</table>
		<!-- 알람 정보 -->
		<input type="hidden" id="alertId" name="alertId"/>
	</form>



<article id="alertArtice">
	<!-- 알림페이지 펼침 -->
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="IN07"/>
			<input type="hidden" id="alertCl" name="alertCl" value="A"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv"></div>
</article>


<article id = "authArtice" class="subConStit">
	<div class="tbBtnBox">
		<button type="button" id="in07btnEdit" class="tbBtn">수정</button>
		<button type="button" id="in07btnTemp" class="tbBtn">임시저장</button>
		<button type="button" id="in07btn" class="tbBtn">저장</button>
		<button type="button" id="in07btnDelete" class="tbBtn">삭제</button>
		<button type="button" id="in07btnList" class="tbBtn">목록</button>
	</div>
</article>
</div>