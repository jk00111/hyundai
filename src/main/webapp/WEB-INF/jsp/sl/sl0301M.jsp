<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>

<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	jsonComboForm("useAt", "ALL", null, "searchForm");
	$("#detailDiv").hide();
	initGrid();
    btnEvent();
    initFile();
    $('#sl03BtnSearch').click();
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
	            	{ dataField : "testMthNm", headerText : "시험방법명", style : "tbLft"},
	            	{ dataField : "quotSpec", headerText : "인용규격", style : "tbLft"},
	            	{ dataField : "gudlNm", headerText : "시험지침서명", style : "tbLft"},
	            	{ dataField : "docNm", headerText : "문서명", style : "tbLft"},
	            	{ dataField : "prec", headerText : "전처리", visible : false},
	            	{ dataField : "testMth", headerText : "시험방법", visible : false},
	            	{ dataField : "useAt", headerText : "사용여부", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "사용";
	            			} else if(value == "N") {
	            				return "사용안함";
	            			}
	            			return value;
	            		}
	            	}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
	AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {

		var selectedItems = event.selectedItems;
		var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

		$("#detailDiv").show();
		FileObj.reset();
		initFile();
	});

}

function btnEvent(){
    //조회
    $('#sl03BtnSearch').click(function() {
    	fn_search_grid("sl/slTestMthSelect.lims","searchForm", "#grid_wrap");
    });

    //신규 ssh
    $('#sl03BtnNew').click(function() {
    	$("#detailDiv").show();
    	$('#saveForm')[0].reset();
    	FileObj.reset();

    	$('#saveForm').find('#testMthIdx').val("");
    	$('#saveForm').find('#fileId').val("");

    });

    //저장
    $('#sl03BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		FileObj.startUpload();
        	var saveType = fnAjaxAction("sl/slTestMthSave.lims", data);
        	if(saveType > 0){
        		alert('저장이 완료되었습니다.');
    	}
        	$('#saveForm')[0].reset();
        	FileObj.reset();
    	}
    	 $('#sl03Btarch').click();
    });
}

function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileOptions.autoSubmit = false;
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}

</script>
<div id="sl03Div">
	<article class="subConStit">

	<h6>시험방법목록</h6>

	<div class="tbBtnBox">
		<button id="sl03BtnSearch" class="tbBtn">조회</button>
		<button id="sl03BtnNew" class="tbBtn">추가</button>
	</div>

	</article>
	<form id="searchForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>시험방법명</th>
	    <td>
	    <input type="text" id="testMthNm" name="testMthNm"/>
	    </td>
	     <th>인용규격</th>
	    <td>
	    <input type="text" id="quotSpec" name="quotSpec"/>
	    </td>
	    <th>사용여부</th>
	    <td>
			<select id="useAt" name="useAt"></select>
		</td>
	  	</tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<article class="subConStit">
		<h6>상세정보</h6>
		</article>

		<form id="saveForm" onsubmit="return false;">
		<input type="hidden" id="fileId" name="fileId">
		<input type="hidden" id="fileSe" name="fileSe" value="sl03">
		<input type="hidden" id="testMthIdx" name="testMthIdx" />
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="ensTh">시험방법명</th>
	    <td>
	    	<input type="text" id="testMthNm" name="testMthNm" class="inputCheck wd100p"/>
	    </td>
	    <th>인용규격</th>
	    <td>
	    	<input type="text" id="quotSpec" name="quotSpec" class="wd100p"/>
	    </td>
	    <th>사용여부</th>
	    <td>
			<select id="useAt" name="useAt" class="wd100p">
	    		<option name = "useAt" id = "useAt" value = "Y">사용</option>
	    		<option name = "useAt" id = "useAt" value = "N">사용안함</option>
			</select>
		</td>
	    </tr>
	    <tr>
	    <th>시험지침서명</th>
	    <td>
	    	<input type="text" id="gudlNm" name="gudlNm" class="wd100p"/>
	    </td>
	    <th>문서명</th>
	    <td colspan="3">
	    	<input type="text" id="docNm" name="docNm" class="wd50p"/>
	    </td>

	    </tr>
	    <tr>
	  	<th>첨부파일</th>
			<td colspan="5">
			<div id="fileManageDiv">
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
			</div>
			</td>
	    </tr>
	    <tr>
	    <th>전처리</th>
	    <td colspan="5">
	    	<textarea id="prec" name="prec"></textarea>
	    </td>
	    </tr>
	    <tr>
	    <th>시험방법</th>
	    <td colspan="5">
	    	<textarea id="testMth" name="testMth"></textarea>
	    </td>
	    </tr>
		</table>
		</form>
		<article class="subConStit">
		<div class="tbBtnBox">
			<button type="submit" id="sl03BtnSave" class="tbBtn">저장</button>
		</div>
		</article>
	</div>
</div>
