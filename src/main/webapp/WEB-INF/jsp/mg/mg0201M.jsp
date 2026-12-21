<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	fnDatePickerImg("beginDt");
	fnDatePickerImg("endDt");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
	$('#beginDt').val(fnGetToday(1,0));
	$('#endDt').val(fnGetToday(0,0));
	initGrid();
	initGrid02();
	initGrid03();
    btnEvent();
    initFile();
    $('#mg01BtnSearch').click();

    //진행상태
    var tkawyStateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"P04"});
    jsonComboForm("tkawyState", "P04004", null,"searchForm", tkawyStateLst);

    btnEdmnDel.style.display = "none";
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "subject", headerText : "제목", width : 200,style:"tbLft"},
	            	{ dataField : "testItemNm", headerText : "시험항목", width : 180 },
	            	{ dataField : "inexIe", headerText : "구분",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "E") {
	            				return "외부";
	            			} else if(value == "I") {
	            				return "내부";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "beginDt", headerText : "시작일"},
	            	{ dataField : "endDt", headerText : "종료일"},
	            	{ dataField : "tkawyState", headerText : "진행상태",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "P04001") {
	            				return "승인";
	            			} else if(value == "P04002") {
	            				return "반려";
	            			} else if(value == "P04003") {
	            				return "대결";
	            			} else if(value == "P04004") {
	            				return "대기";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "chngId", headerText : "등록자"},
	            	{ dataField : "chngDate", headerText : "등록일", visible : false},
	            	{ dataField : "cmskIdx", headerText : "교육관리idx", visible : false},
	            	{ dataField : "extrInstNm", headerText : "외부기관명", visible : false},
	            	{ dataField : "testRst", headerText : "시험결과", visible : false},
	            	{ dataField : "fileId", headerText : "파일id", visible : false},
	            	{ dataField : "apprId", headerText : "승인id", visible : false}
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




		var cmskIdx = saveForm.cmskIdx.value;
    	fn_search_grid_data("mg/gmCmskUserSelect.lims", "#grid_wrap02",{cmskIdx:cmskIdx}); //교육참여인원 목록조회

    	var data = $("#saveForm").serializeFormJSON();
    	if (saveForm.apprId.value ==''){
    		fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data);//결재포지션 디폴트
    	}else if(saveForm.apprId.value !=''){
    		fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data);	//등록이 아닐경우 결재라인 가져옴
    	};

    	FileObj.reset();
	    initFile();

	    btnEdmnSave.style.display = "none";
	    btnEdmnModify.style.display = "";
	    btnEdmnDel.style.display = "";
    });
}

function initGrid02(){
	var columnLayout = [
						{ dataField : "userCd", headerText : "사용자코드", width : 50, visible : false},
		            	{ dataField : "userNm", headerText : "참여자"}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		triggerSelectionChangeOnCell:true,
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

}
function initGrid03(){
	var apprName = fnAjaxAction("mg/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false},
		            	{ dataField : "apprUserId", headerText : "승인자명",
							labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
								if(item.prosState == "P04001"||item.prosState == "P04003")
									return item.userNm
								else
								var retStr = "";
								for(var i in apprName) {
									if(apprName[i]["code"] == value) {
										retStr = apprName[i]["codeName"];
										break;
									}
								}
								return retStr == "" ? value : retStr;
						},
						editRenderer : {
							type : "DropDownListRenderer",
							showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
							list : apprName,
							keyField : "code", // key 에 해당되는 필드명
							valueField : "codeName" // value 에 해당되는 필드명
						}},
		            	{ dataField : "substId", headerText : "대결자명", editable: false},
		            	{ dataField : "rtnReas", headerText : "코멘트", editable: false},
		            	{ dataField : "apprDt", headerText : "승인일자", editable: false},
		            	{ dataField : "prosState", headerText : "진행상태", editable: false,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "P04001") {
		            				return "승인";
		            			} else if(value == "P04002") {
		            				return "반려";
		            			} else if(value == "P04003") {
		            				return "대결";
		            			} else if(value == "P04004") {
		            				return "대기";
		            			}
		            			return value;
		            		}}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
		editable : true,
		triggerSelectionChangeOnCell:true,
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		height:132
    });



}
function btnEvent(){

	//승인요청
	$('#apprTest').click(function(){
		if(!confirm("승인요청 하시겠습니까?"))
			return;
		if(saveForm.cmskIdx.value==""){
    		alert("교육 목록을 선택해주세요.");
    		return;
    	}
		var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");

		var data = {};
		var data = $("#saveForm").serializeFormJSON();

		var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");
		if(checks.length == 0){
			alert("결재 라인을 선택해주세요.");
    		return;
		}

		for(var i=0, len = checks.length; i<len; i++) {
			rowItem = checks[i];
			if(typeof rowItem.item.apprUserId == 'undefined'){
				alert('승인자명을 선택해주세요');
				return;
			};
		}

		if(checks.length > 0)
			var gridData = [];
		for(i in checks){
			gridData.push({apprUserId:checks[i].item.apprUserId,rsfcNm:checks[i].item.rsfcNm});
		}
			data.gridData = gridData;
	    	//	alert(JSON.stringify(data));

		var apprId = fnAjaxAction2("mg/gmCmskApprSave.lims",JSON.stringify(data),'POST');
		data.apprId = apprId;
		var saveType = fnAjaxAction2("mg/gmCmskApprDtlSave.lims",JSON.stringify(data),'POST');
		var saveType2 = fnAjaxAction2("mg/gmCmskApprDtlPosSave.lims",JSON.stringify(data),'POST');
		var saveType3 = fnAjaxAction2("mg/gmCmskApprIdSave.lims",JSON.stringify(data),'POST');
		if(saveType3 != 0){
    		alert('승인요청 되었습니다');
		}
		$('#mg01BtnSearch').click();
    	$('#saveForm')[0].reset();
    	$('#beginDt').val(fnGetToday(1,0));
    	$('#endDt').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap02",[]);

	    btnEdmnSave.style.display = "";
		btnEdmnModify.style.display = "none";
		btnEdmnDel.style.display = "none";
	});

	//연구원 추가
	$('#btnUserAdd').click(function(){
		var UserAddPop = new LayerPop('subWrap', '/cm/cm1102P.lims');
		UserAddPop.open();
	});

    //연구원 삭제
	 $('#btnUserDel').click(function(){
	 	var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");
	 	if(checkedItems.length <= 0 ) {
	 		alert("체크된 항목이 없습니다.");
	 		return;
	 	}
	 	AUIGrid.removeCheckedRows("#grid_wrap02");
	 });


    //조회
    $('#mg01BtnSearch').click(function() {
    	var data = $("#searchForm").serializeFormJSON();
       	fn_search_grid_data("/mg/gmCmskSelect.lims", "#grid_wrap", data); //교육목록조회
    	fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data); //결재포지션조회
    	//fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data); //결재포지션조회
    	//fn_search_grid("mg/gmEdmnSelect.lims","searchForm", "#grid_wrap");
    });

    //추가
    $('#btnNewSave').click(function() {
    	var data = $("#searchForm").serializeFormJSON();
       	fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data);
    	$('#saveForm')[0].reset();
    	$('#beginDt').val(fnGetToday(1,0));
    	$('#endDt').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap02",[]);

    	FileObj.reset();
    	btnEdmnSave.style.display = "";
    	btnEdmnModify.style.display = "none";
    	btnEdmnDel.style.display = "none";
    });

    //저장
    $('#btnEdmnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		FileObj.startUpload();
        	var cmskIdx = fnAjaxAction2("mg/cmskSave.lims",JSON.stringify(data),'POST');

        	saveForm.cmskIdx.value = cmskIdx;
        	var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems03.length > 0) {
     			data.addGridData03 = addedRowItems03;
     		}
    		if(editedRowItems03.length > 0){
    			data.updateGridData03 = editedRowItems03;
    		}
    		if(removedRowItems03.length > 0){
    			data.delGridData03 = removedRowItems03;
    		}
    		saveForm.cmskIdx.value = cmskIdx;
 				var saveType = fnAjaxAction2("mg/cmskUserSave.lims",JSON.stringify(data),'POST');
 			//alert(JSON.stringify(data.cmskIdx));
        	if(cmskIdx != 0 || saveType != 0){
        		alert('저장이 완료되었습니다.');
    		}
            $('#mg01BtnSearch').click();
        	$('#saveForm')[0].reset();
        	$('#beginDt').val(fnGetToday(1,0));
        	$('#endDt').val(fnGetToday(0,0));
        	AUIGrid.setGridData("#grid_wrap02",[]);

    	    btnEdmnSave.style.display = "";
    		btnEdmnModify.style.display = "none";
    		btnEdmnDel.style.display = "none";

    		FileObj.reset();
    	}
    });

  //수정
    $('#btnEdmnModify').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		FileObj.startUpload();
        	var saveType2 = fnAjaxAction2("mg/cmskModify.lims",JSON.stringify(data),'POST');

        	var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems03.length > 0) {
     			data.addGridData03 = addedRowItems03;
     		}
    		if(editedRowItems03.length > 0){
    			data.updateGridData03 = editedRowItems03;
    		}
    		if(removedRowItems03.length > 0){
    			data.delGridData03 = removedRowItems03;
    		}
 				var saveType = fnAjaxAction2("mg/cmskUserSave.lims",JSON.stringify(data),'POST');

        	if(saveType != 0 || saveType2 != 0){
        		alert('저장이 완료되었습니다.');
    		}
        	$('#mg01BtnSearch').click();
        	$('#saveForm')[0].reset();
        	$('#beginDt').val(fnGetToday(1,0));
        	$('#endDt').val(fnGetToday(0,0));
        	AUIGrid.setGridData("#grid_wrap02",[]);

    	    btnEdmnSave.style.display = "";
    		btnEdmnModify.style.display = "none";
    		btnEdmnDel.style.display = "none";
    		FileObj.reset();
    	}
    });


  //삭제
    $('#btnEdmnDel').click(function() {
    	if(!confirm("삭제하시겠습니까?"))
			return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		FileObj.startUpload();
        	var saveType2 = fnAjaxAction2("mg/cmskDel.lims",JSON.stringify(data),'POST');

        	var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems03.length > 0) {
     			data.addGridData03 = addedRowItems03;
     		}
    		if(editedRowItems03.length > 0){
    			data.updateGridData03 = editedRowItems03;
    		}
    		if(removedRowItems03.length > 0){
    			data.delGridData03 = removedRowItems03;
    		}
 				var saveType = fnAjaxAction2("mg/cmskUserSave.lims",JSON.stringify(data),'POST');

        	if(saveType != 0 || saveType2 != 0){
        		alert('삭제가 완료되었습니다.');
    		}
        	$('#mg01BtnSearch').click();
        	$('#saveForm')[0].reset();
        	$('#beginDt').val(fnGetToday(1,0));
        	$('#endDt').val(fnGetToday(0,0));
        	AUIGrid.setGridData("#grid_wrap02",[]);

    	    btnEdmnSave.style.display = "";
    		btnEdmnModify.style.display = "none";
    		btnEdmnDel.style.display = "none";
    		FileObj.reset();
    	}
    });

}
function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileOptions.autoSubmit = false;
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}

function getReturnValueLab(data){
	AUIGrid.addRow("#grid_wrap02", data, 'last');
}
</script>
<div id="subWrap">
	<article class="subConStit">

	<h6>비교숙련도 목록</h6>

	<div class="tbBtnBox">
		<button id="mg01BtnSearch" class="tbBtn">조회</button>
	</div>

	</article>
	<form id="searchForm">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>제목</th>
	    <td colspan="3">
	    	<input type="text" id="subject" name="subject" class="wd100p"/>
	    </td>
	    <th>등록일</th>
	    <td>
	    	<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	    </td>
	    </tr>
	    <tr>
	    <th>시험항목</th>
	    <td>
	    	<input type="text" id="testItemNm" name="ednPlace" class="wd100p"/>
	    </td>
	    <th>진행상태</th>
	    <td>
	    	<select id="tkawyState" name="tkawyState" class="wd100p"> </select>
	    </td>
	    <th>구분</th>
	  	<td>
	  		<input type="radio" id="inexIe" name="inexIe" value="A"checked> 전체
		 	<input type="radio" id="inexIe" name="inexIe" value="E"> 외부
			<input type="radio" id="inexIe" name="inexIe" value="I"> 내부
	  	</td>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>
	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="apprTest" class="tbBtn">승인요청</button>
		</div>
		</article>
	<div id="grid_wrap03" class="gridResize"></div>

        <div style="float:left;width:78%">
 		<article class="subConStit">
		<h6>비교숙련도 등록</h6>
		<div class="tbBtnBox">
			<button id="btnNewSave" class="tbBtn">추가</button>
			<button id="btnEdmnSave" class="tbBtn">저장</button>
			<button id="btnEdmnModify" class="tbBtn" style="display:none">저장</button>
			<button id="btnEdmnDel" class="tbBtn">삭제</button>
		</div>
		</article>
		<form id="saveForm">
		<input type="hidden" id="cmskIdx" name="cmskIdx">
		<input type="hidden" id="apprId" name="apprId">
		<input type="text" id="fileId" name="fileId" class="wd0p"style="display:none">
		<input type="hidden" id="fileSe" name="fileSe" value="MG04">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5 mgB5">

		<tr>
		<th class = "wd10p">기간</th>
	    <td>
	    	<div class="dateBox dateBox"><input type="text" id="beginDt" name="beginDt"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox"><input type="text" id="endDt" name="endDt"/></div>
	    </td>
	    <th class = "wd7p">구분</th>
	  	<td>
	  		<input type="radio" id="inexIe" name="inexIe" value="E" checked> 외부
			<input type="radio" id="inexIe" name="inexIe" value="I"> 내부
	  	</td>
	  	<th class = "wd13p">외부기관 명</th>
	    <td>
	    	<input type="text" id="extrInstNm" name="extrInstNm" class="wd95p"/>
	    </td>
	    </tr>
	    <tr>
	    <th class="ensTh">제목</th>
	    <td colspan = "5">
	    	<input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
	    </td>
	    </tr>
	    <tr>
	    <th>시험항목</th>
	    <td colspan = "5">
	    	<input type="text" id="testItemNm" name="testItemNm" class="wd100p"/>
	    </tr>
	    <tr>
	    <th>실험결과</th>
	    <td colspan = "5">
	    	<textarea id="testRst" name="testRst" style="min-height:200px;"></textarea>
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

		</table>
		</form>
		</div>
		<div style="float:right; width:20%;min-height:100px;">
		<article class="subConStit">
		<h6>참여인원</h6>
		<div class="tbBtnBox">
			<button id="btnUserAdd" class="tbBtn">추가</button>
			<button id="btnUserDel" class="tbBtn">삭제</button>

		</div>
		</article>
		<div id="grid_wrap02" class="gridResize "style="min-height:380px;"></div>
		</div>
	</div>
</div>
