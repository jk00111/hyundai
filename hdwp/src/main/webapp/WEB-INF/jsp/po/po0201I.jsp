<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
var FileObj;
var multiple = true;
var maxFileCount = 10;

$(document).ready(function() {
	jsonComboForm("useAt", "NULL", null, "saveForm");
	btnEvent();
	initFile();
	detailView();
	
	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	$('#po0201IDiv').viewMode({
		mode:viewMode,
		auth:auth,
		
	});
});
function btnEvent(){
	
	//수정
	$('#po02btnEdit').click(function(){
		$('#po0201IDiv').viewMode({mode:'edit'});
	});
	
    //저장
    $('#po02btn').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		FileObj.startUpload();
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/farmPlantSave.hdwp", data);
        	
        	if(saveType == 1)
       			alert('저장이 완료되었습니다.');
       			fnViewPage('po/po0201M.hdwp', 'contents', null);
    		}
    });
    //목록
    $('#po02btnList').click(function() {
    	fnViewPage('po/po0201M.hdwp', 'contents', null);
    });
    
    //삭제
    $('#po02btnDelete').click(function() {
    	if(!confirm("삭제하시겠습니까?"))
    		return;
     	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/farmPlantDelete.hdwp", data);
    		}
     	if(saveType == 1)
			alert('삭제되었습니다.');
     	fnViewPage('po/po0201M.hdwp', 'contents', null);	
    });
 
}

function initFile(){
	
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}

/**
 * 상세보기
 */
function detailView(){
	var farmPlantCd = '${po02VO.farmPlantCd}';
	if(!fnIsEmpty(farmPlantCd)){
		var data = fnAjaxAction("po/farmPlantDtl.hdwp", {farmPlantCd:farmPlantCd});

		fn_form_bind("saveForm", data);
		saveForm.createId.value = '${session.userId}';
		saveForm.fileId.value = '${po02VO.fileId}';
		saveForm.farmPlantCd.value = '${po02VO.farmPlantCd}';
	}
}
</script>
</head>
<body>
<div id="po0201IDiv">
<article class="subConStit">
<h6> 농장 등록/상세보기</h6>
</article>
<form id="saveForm">
	<input type="hidden" id="fileId" name="fileId" value = "${po02VO.fileId}">
	<input type="hidden" id="fileSe" name="fileSe" value="PO02">
	<input type="hidden" id="createId" name="createId" value="${session.userId}">
	<input type="hidden" id="farmPlantCd" name="farmPlantCd" value="${po02VO.farmPlantCd}">
<table class="tb02 mgT20 mgB20">
	<tr>
    <th class="ensTh wd10p">농장 명</th>
    <td colspan = "3">
  		<input type="text" id="farmPlantNm" name="farmPlantNm" class="wd100p inputCheck" >     
    </td>
   	</tr>
	<tr>
    <th class="ensTh wd10p">거래여부</th>
    <td>
    <select id="useAt" name="useAt" class="wd50p inputCheck"> </select>
    </td>
    <th class="wd10p">주소</th>
    <td colspan="3">
    <input type="text" id="addrs" name="addrs" class="wd100p" />
    </td>
    </tr>
   	<tr>
    <th class="wd10p">비고</th>
    <td colspan = "3">
    	<textarea rows="5" name="etc" id="etc" class="wd100p" ></textarea>
    </td>
    <tr>
	    <th>파일첨부</th>
	    <td colspan = "3">
	    		<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput" style="/* border: solid 2px #2fa1d4; */ overflow-y: auto;height: 100px;"></div>
					<div id="eventMessage" style="/* border: solid 2px #2fa1d4; */overflow-y: auto;height: 20px; /* display:none; */"></div>

			</div>
	    </td>
</table>
</form>
	<article class="subConStit">
	<div class="tbBtnBox">
		<button type="submit" id="po02btnEdit" class="tbBtn">수정</button>
		<button type="submit" id="po02btn" class="tbBtn">저장</button>
		<button type="button" id="po02btnList" class="tbBtn">목록</button>
		<button type="button" id="po02btnDelete" class="tbBtn">삭제</button>
	</div>
	</article>
</div>
</body>
