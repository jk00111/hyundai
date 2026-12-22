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
		            	{ dataField : "chngDate", headerText : "등록일"},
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

		var data = $("#saveForm").serializeFormJSON();
	  	fn_search_grid_data("/mg/apprGmSelect.lims", "#grid_wrap03", data); //결재라인 조회

	  	FileObj.reset();
	    initFile();

	    apprId = saveForm.apprId.value;
	    createId = saveForm.createId.value;
	    substId = searchForm.substId.value;
	    if(searchForm.outYn.value == 'N'){//대리결재자가 아닐경우의 결재목록

		    var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:createId});
		    saveForm.apprSeq.value = data2.apprSeq;
		    saveForm.apprNo.value = data2.apprNo;
		    saveForm.prosState.value = data2.prosState;
	    }else if (searchForm.outYn.value == 'Y'){ //대리결재자일경우의 결재목록

	    	 var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:substId});
	    	saveForm.apprSeq.value = data2.apprSeq;
		    saveForm.apprNo.value = data2.apprNo;
		    saveForm.prosState.value = data2.prosState;
    	};
    	var cmskIdx = saveForm.cmskIdx.value;
    	fn_search_grid_data("mg/gmCmskUserSelect.lims", "#grid_wrap02",{cmskIdx:cmskIdx});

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
		            	{ dataField : "userNm", headerText : "승인자명", editable: false},
		            	{ dataField : "substId", headerText : "대결자명", editable: false},
		            	{ dataField : "rtnReas", headerText : "코멘트",
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			value = ' ';
		            			return value;
		            		}},
		            	{ dataField : "apprDt", headerText : "승인일자", editable: false},
		            	{ dataField : "apprId", headerText : "apprId", editable: false, visible : false},
		            	{ dataField : "apprSeq", headerText : "apprSeq", editable: false, visible : false},
		            	{ dataField : "apprNo", headerText : "apprNo", editable: false, visible : false},
		            	{ dataField : "prosState", headerText : "prosState", editable: false, visible : false},
		            	{ dataField : "prosState2", headerText : "진행상태", editable: false,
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

	 //승인
    $('#btnAppr').click(function() {
    	if(!confirm("승인하시겠습니까?"))
			return;
    	var data = $("#saveForm").serializeFormJSON();

 		if(searchForm.outYn.value == 'N'){	//대결 아닐경우
    		var saveType = fnAjaxAction2("mg/gmCmskApprUpdate.lims",JSON.stringify(data),'POST');
 		}else if (searchForm.outYn.value == 'Y'){ //대결일 경우
 			var saveType = fnAjaxAction2("mg/gmCmskApprUpdateOutY.lims",JSON.stringify(data),'POST');
 		};
    	if(saveType != 0){
    		alert('저장이 완료되었습니다.');
		}
    	 var data = fnAjaxAction("mg/selectMaxSeq.lims", {apprId:apprId}); //마지막결재인지 확인하기 위해서
 	    saveForm.maxApprSeq.value = data.apprSeq;

 	    if(saveForm.maxApprSeq.value == saveForm.apprSeq.value){

 	    	var data = $("#saveForm").serializeFormJSON();
 	    	var saveType = fnAjaxAction2("mg/gmCmskApprCplUpdate.lims",JSON.stringify(data),'POST');// 마지막결재인경우 상태값 완료로.
 	    };

 	   $('#mg01BtnSearch').click();
    	AUIGrid.setGridData("#grid_wrap02",[]);
    	AUIGrid.setGridData("#grid_wrap03",[]);
    	$('#saveForm')[0].reset();

    	FileObj.reset();
    });

    //반려
    $('#btnApprBack').click(function() {
    	if(!confirm("반려하시겠습니까?"))
			return;
    	if(saveForm.apprSeq.value =='1'){//1차결재자의 반려처리
    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
    		   	if(editedRowItems03.length > 0) {
    		 		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("mg/gmCmskApprBack.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}

    	}else if(saveForm.apprSeq.value =='2'){//2차결재자의 반려처리

    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
    		   	if(editedRowItems03.length > 0) {
    		 		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("mg/gmCmskApprBack2.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}

    	}else if(saveForm.apprSeq.value =='3'){ //3차결재자의 반려처리
    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
    		   	if(editedRowItems03.length > 0) {
    		 		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("mg/gmCmskApprBack2.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}
    	}
    	$('#mg01BtnSearch').click();
     	AUIGrid.setGridData("#grid_wrap02",[]);
     	AUIGrid.setGridData("#grid_wrap03",[]);
     	$('#saveForm')[0].reset();

     	FileObj.reset();
    });

    //조회
    $('#mg01BtnSearch').click(function() {

    	var data = $("#searchForm").serializeFormJSON();
    	var outYn = fnAjaxAction2("mg/userOutYnSelect.lims",JSON.stringify(data),'POST');
    	   	searchForm.outYn.value = outYn.outYn;
        	searchForm.substId.value = outYn.userId;

    	var data = $("#searchForm").serializeFormJSON();
//    	if(searchForm.outYn.value == 'N'){//결재자가 부재가 아닐경우
    		fn_search_grid_data("/mg/gmCmskSelectAppr.lims", "#grid_wrap", data);
//   	}else if (searchForm.outYn.value == 'Y'){ //결재자가 부재일 경우
//    		fn_search_grid_data("/mg/gmCmskSelectApprOutY.lims", "#grid_wrap", data);
//   	};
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
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<input type="hidden" id="outYn" name="outYn"/>
		<input type="hidden" id="substId" name="substId"/>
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
		 	<input type="radio" id="inexIe" name="inexIe" value="E"> 외부교육
			<input type="radio" id="inexIe" name="inexIe" value="I"> 내부교육
	  	</td>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>
	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="btnAppr" class="tbBtn">승인</button>
			<button id="btnApprBack" class="tbBtn">반려</button>
		</div>
		</article>
	<div id="grid_wrap03" class="gridResize"></div>

        <div style="float:left;width:78%">
 		<article class="subConStit">
		</article>
		<form id="saveForm">
		<input type="hidden" id="apprId" name="apprId">
		<input type="hidden" id="cmskIdx" name="cmskIdx">
		<input type="hidden" id="apprSeq" name="apprSeq">
		<input type="hidden" id="apprNo" name="apprNo">
		<input type="hidden" id="prosState" name="prosState">
		<input type="hidden" id="maxApprSeq" name="maxApprSeq">
		<input type="hidden" id="fileId" name="fileId">
		<input type="hidden" id="fileSe" name="fileSe" value="MG04">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5 mgB5">

		<tr>
	   <th class = "wd10p">기간</th>
	    <td>
	    	<div class="dateBox dateBox"><input type="text" id="beginDt" name="beginDt" /></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox"><input type="text" id="endDt" name="endDt"/></div>
	    </td>
	    <th class = "wd7p">구분</th>
	  	<td>
	  		<input type="radio" id="inexIe" name="inexIe" value="E" disabled="disabled" checked> 외부
			<input type="radio" id="inexIe" name="inexIe" value="I" disabled="disabled" > 내부
	  	</td>
	  	<th class = "wd13p">외부기관 명</th>
	    <td>
	    	<input type="text" id="extrInstNm" name="extrInstNm" class="wd100p" disabled="disabled" />
	    </td>
	    </tr>
	    <tr>
	    <th class="ensTh">제목</th>
	    <td colspan = "5">
	    	<input type="text" id="subject" name="subject" class="wd100p inputCheck" disabled="disabled" />
	    </td>
	    </tr>
	    <tr>
	    <th>시험항목</th>
	    <td colspan = "5">
	    	<input type="text" id="testItemNm" name="testItemNm" class="wd100p" disabled="disabled" />
	    </tr>
	    <tr>
	    <th>실험결과</th>
	    <td colspan = "5">
	    	<textarea id="testRst" name="testRst" style="min-height:200px;" disabled="disabled" ></textarea>
	    </td>
	  	</tr>
	  	<tr>
	    <th>첨부파일</th>
			<td colspan="3">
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
		</article>
		<div id="grid_wrap02" class="gridResize "style="min-height:380px;"></div>
		</div>
	</div>
</div>
