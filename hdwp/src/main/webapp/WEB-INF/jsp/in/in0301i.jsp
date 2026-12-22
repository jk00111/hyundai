<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var extraObj = null;
// smartEdit 객체
var oEditors = null;

$(document).ready(function() {

	btnEvent();
	detailView()
	initFile();

	var auth = ${auth};
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	$('#in0103iDiv').viewMode({
		mode:viewMode,
		auth:auth,
		callBack:initEdit
	});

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
}


function btnEvent(){
	//수정
	$('#in03btnEdit').click(function() {
		$('#in0103iDiv').viewMode({mode:'edit',callBack:initEdit});
	});

    //저장
    $('#in03btn').click(function() {

    	if(formValidEditCheck("saveForm", oEditors)){
    		return;
    	}else{
    		if(!confirm("저장하시겠습니까?")){
        		return;
        	}
    		FileObj.callBack = function(){in03Save();}
    		FileObj.startUpload();
    	}

    });

    //목록
    $('#in03btnList').click(function() {
    	fnViewPage('in/in0301m.hdwp', 'contents', null);
    });

  	//삭제
    $('#in03btnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
    		return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var saveType = fnAjaxAction("in/lawordDtaDelete.hdwp",data,'POST');

    		if(saveType == 1)
    			alert('삭제가 완료되었습니다.');
    		fnViewPage('in/in0301m.hdwp', 'contents', null);
    		}
	});
}

function in03Save(){
	var data = $("#saveForm").serializeFormJSON();
	var saveType = fnAjaxAction("in/lawordDtaSave.hdwp",data,'POST');
	if(saveType == 1){
		alert('저장이 완료되었습니다.');
		fnViewPage('in/in0301m.hdwp', 'contents', null);
	}
}

/**
 * 상세보기
 */
function detailView(){
	var lawordDtaIdx = '${in03VO.lawordDtaIdx}';

	if(!fnIsEmpty(lawordDtaIdx)){
		var data = fnAjaxAction("in/selectLawordDta.hdwp", {lawordDtaIdx:lawordDtaIdx});

		fn_form_bind("saveForm", data);
		saveForm.createId.value = '${session.userId}';
	}
}

</script>
<div id="in0103iDiv">
<h6>법령정보 자료실 상세</h6>

<form id="saveForm">
	<input type="hidden" id="lawordDtaIdx" name="lawordDtaIdx" vlaue="${in01VO.lawordDtaIdx}">
	<input type="hidden" id="fileId" name="fileId" >
	<input type="hidden" id="fileSe" name="fileSe" value="IN03">
<table class="tb02 mgT20 mgB20">
	<tr>
    <th class="wd10p">작성자</th>
    <td colspan="5">
  	    <input type="text" id="userNm" name="userNm" class="anAble" value="${session.userNm}" disabled="disabled"/>
	  	<input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
    </td>
   	</tr>
	<tr>
    <th class="ensTh">제목</th>
    <td class="wd35p">
    <input type="text" id="subject" name="subject" class="inputCheck wd100p"/>
    </td>
    <th class="wd10p">소관부처</th>
    <td>
    <input type="text" id="ministry" name="ministry" class="wd100p"/>
    </td>
    <th class="wd10p">부서명</th>
    <td>
    <input type="text" id="ministryDeptNm" name="ministryDeptNm" class="wd100p"/>
    </td>
   	</tr>
   	<tr>
    <th class="ensTh">내용</th>
    <td colspan = "5">
    	<textarea rows="30" name="content" id="content" class="editor inputCheck"></textarea>
    </td>
    <tr>
    <th>파일첨부</th>
    <td colspan = "5">
    	<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
		</div>
    </td>
</table>
</form>
	<article id = "authArtice" class="subConStit">
	<div class="tbBtnBox">
		<button type="button" id="in03btnEdit" class="tbBtn">수정</button>
		<button type="button" id="in03btn" class="tbBtn">저장</button>
		<button type="button" id="in03btnDelete" class="tbBtn">삭제</button>
		<button type="button" id="in03btnList" class="tbBtn">목록</button>
	</div>
	</article>
</div>