<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
btnEvent();
detailView();
var farmFishSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P27"});
jsonComboForm("farmFishSe", "NULL", null,"saveForm", farmFishSeLst);

var farmFishAreaLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P26"});
jsonComboForm("farmFishArea", "NULL", null,"saveForm", farmFishAreaLst);
jsonComboForm("useAt", "NULL", null, "saveForm");

ajaxComboForm("farmFishArea", "P26", '${po01VO.farmFishArea}', "CHOICE","saveForm"); //지역선택
ajaxComboForm("farmFishSe", "P27", '${po01VO.farmFishSe}', "CHOICE","saveForm"); //구분
ajaxComboForm("useAt", null, '${po01VO.useAt}', "CHOICE","saveForm"); //사용여부

var auth = ${auth};
var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
$('#po0101IDiv').viewMode({
	mode:viewMode,
	auth:auth,
	
});

});

function btnEvent(){
   
	//수정
	$('#po01btnEdit').click(function(){
		$('#po0101IDiv').viewMode({mode:'edit'});
	});
	
	//저장
 
    $('#po01btn').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
     	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/farmFishSave.hdwp", data);
    		}
     	if(saveType == 1)
			alert('저장이 완료되었습니다.');
     	fnViewPage('po/po0101M.hdwp', 'contents', null);	
    });
    
    //목록
    $('#po01btnList').click(function() {
    	fnViewPage('po/po0101M.hdwp', 'contents', null);	
    });
    
    //삭제
     $('#po01btnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
     		return;
     	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/farmDelete.hdwp", data);
    		}
     	if(saveType == 1)
			alert('삭제되었습니다.');
     	fnViewPage('po/po0101M.hdwp', 'contents', null);	
    });
    
}

/**
 * 상세보기
 */
function detailView(){
	var farmFishCd = '${po01VO.farmFishCd}';

	if(!fnIsEmpty(farmFishCd)){
		var data = fnAjaxAction("po/farmFishDtl.hdwp", {farmFishCd:farmFishCd});
	
		fn_form_bind("saveForm", data);
	
	}
}

</script>
</head>
<body>
<div id="po0101IDiv">
<article class="subConStit">
<h6> 양식장 등록/상세보기</h6>
</article>
<form id="saveForm">
<input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
<input type="hidden" id="farmFishCd" name="farmFishCd" class="wd170" />
<table class="tb02 mgT20 mgB20">
	<tr>
    <th class="ensTh wd10p">지역선택</th>
    <td >
  		<select id="farmFishArea" name="farmFishArea" class="wd100p inputCheck" value="${po01VO.farmFishArea}" ></select>     
    </td>
    <th class="ensTh wd10p">구분</th>
    <td>
  		<select id="farmFishSe" name="farmFishSe" class="wd100p inputCheck" value="${po01VO.farmFishSe}"> </select>     
    </td>
    <th class="ensTh wd10p">양식장 명</th>
    <td>
  		<input type="text" id="farmFishNm" name="farmFishNm" class="wd100p inputCheck">     
    </td>
   	</tr>
	<tr>
    <th class="ensTh wd10p">사용여부</th>
    <td>
    <select id="useAt" name="useAt" class="wd100p inputCheck" value="${po01VO.useAt}"> </select>
    </td>
    <th>주소</th>
    <td colspan="3"class= wd10p>
    <input type="text" id="addrs" name="addrs" class="wd100p"/>
    </td>
    </tr>
   	<tr>
    <th class="wd10p">내용</th>
    <td colspan = "5">
    	<textarea rows="5" name="etc" id="etc" class="wd100p"></textarea>
    </td>
</table>
</form>
	<article class="subConStit">
	<div class="tbBtnBox">
		<button type="submit" id="po01btnEdit" class="tbBtn">수정</button>
		<button type="submit" id="po01btn" class="tbBtn">저장</button>
		<button type="button" id="po01btnList" class="tbBtn">목록</button>
		<button type="button" id="po01btnDelete" class="tbBtn">삭제</button>
	</div>
	</article>
	</div>
</body>
