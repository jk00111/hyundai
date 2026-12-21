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
    jsonComboForm("tkawyState", "", null,"searchForm", tkawyStateLst);

});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "subject", headerText : "교육명", width : 200},
	            	{ dataField : "mngtInstNm", headerText : "주관처명", width : 140 },
	            	{ dataField : "edcPlace", headerText : "교육장소", width : 140 },
	            	{ dataField : "edcObj", headerText : "교육목적"},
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
	            			} else if(value == "P04005") {
	            				return "대기";
	            			} else {
	            				return "";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "chngId", headerText : "등록자"},
	            	{ dataField : "chngDate", headerText : "등록일", visible : false},
	            	{ dataField : "edmnIdx", headerText : "교육관리idx", visible : false},
	            	{ dataField : "content", headerText : "교육내용", visible : false},
	            	{ dataField : "aplp", headerText : "활용방안", visible : false},
	            	{ dataField : "fileId", headerText : "파일id", visible : false},
	            	{ dataField : "apprId", headerText : "결재id", visible : false}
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

	    /**2017-01-24***/
	    var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:createId});
	    saveForm.apprSeq.value = data2.apprSeq;
	    saveForm.apprNo.value = data2.apprNo;
	    saveForm.prosState.value = data2.prosState;

    	var edmnIdx = saveForm.edmnIdx.value;
    	fn_search_grid_data("mg/gmEdmnUserSelect.lims", "#grid_wrap02",{edmnIdx:edmnIdx}); //참여인원 리스트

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
		//showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

}
function initGrid03(){
	var apprName = fnAjaxAction("mg/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false},
		            	{ dataField : "userNm", headerText : "승인자명", editable: false},
		            	{ dataField : "substId", headerText : "대결자명", editable: false, visible : false},
		            	{ dataField : "rtnReas", headerText : "효과성평가" ,value : "a"},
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
		            				return "승인";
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
		//showRowCheckColumn : true,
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
		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
	   	if(editedRowItems03.length > 0) {
	 		data.updateGridData03 = editedRowItems03;
	   	}

	   	var saveType = fnAjaxAction2("mg/gmEdmnApprUpdate.lims",JSON.stringify(data),'POST');


 		/* if(searchForm.outYn.value == 'N'){	//대결 아닐경우
    		var saveType = fnAjaxAction2("mg/gmEdmnApprUpdate.lims",JSON.stringify(data),'POST');
 		}else if (searchForm.outYn.value == 'Y'){ //대결일 경우
 			var saveType = fnAjaxAction2("mg/gmEdmnApprUpdateOutY.lims",JSON.stringify(data),'POST');
 		}; */

 		/*2017-1-24수정*/


    	if(saveType != 0)
    		alert('저장이 완료되었습니다.');

    	/********/
    	/* var data = fnAjaxAction("mg/selectMaxSeq.lims", {apprId:apprId}); //마지막결재인지 확인하기 위해서
 	    saveForm.maxApprSeq.value = data.apprSeq;

 	    if(saveForm.maxApprSeq.value == saveForm.apprSeq.value){
 	    	var data = $("#saveForm").serializeFormJSON();
 	    	var saveType = fnAjaxAction2("mg/gmEdmnApprCplUpdate.lims",JSON.stringify(data),'POST'); // 마지막결재인경우 상태값 완료로.
 	    }; */
 	   /********/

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
    	/* if(saveForm.apprSeq.value =='1'){ //1차결재자의 반려처리
    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
   		   	if(editedRowItems03.length > 0) {
   		 		data.updateGridData03 = editedRowItems03;
   		   	}

   		   	var saveType = fnAjaxAction2("mg/gmEdmnApprBack.lims",JSON.stringify(data),'POST');

   	    	if(saveType != 0){
   	    		alert('반려가 완료되었습니다.');
   			}

    	}else if(saveForm.apprSeq.value =='2'){ //2차결재자의 반려처리

    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
    		   	if(editedRowItems03.length > 0) {
    		 		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("mg/gmEdmnApprBack2.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}

    	}else if(saveForm.apprSeq.value =='3'){ //3차결재자의 반려처리
    		var data = $("#saveForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
    		   	if(editedRowItems03.length > 0) {
    		 		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("mg/gmEdmnApprBack2.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}
    	} */

    	var data = $("#saveForm").serializeFormJSON();
		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
	   	if(editedRowItems03.length > 0) {
	 		data.updateGridData03 = editedRowItems03;
	   	}

	   	var saveType = fnAjaxAction2("mg/gmEdmnApprBack.lims",JSON.stringify(data),'POST');

    	if(saveType != 0){
    		alert('반려가 완료되었습니다.');
		}

    	$('#mg01BtnSearch').click();
     	AUIGrid.setGridData("#grid_wrap02",[]);
     	AUIGrid.setGridData("#grid_wrap03",[]);
     	$('#saveForm')[0].reset();

     	FileObj.reset();
    });

    //검색
    $('#mg01BtnSearch').click(function() {

    	var data = $("#searchForm").serializeFormJSON();
    	var outYn = fnAjaxAction2("mg/userOutYnSelect.lims",JSON.stringify(data),'POST'); //부재여부 조회
    	   	searchForm.outYn.value = outYn.outYn;
        	searchForm.substId.value = outYn.userId;

    	var data = $("#searchForm").serializeFormJSON();
    	fn_search_grid_data("/mg/gmEdmnSelectAppr.lims", "#grid_wrap", data);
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

	<h6>교육목록</h6>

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
	    <th class="wd10p">교육명</th>
	    <td>
	    	<input type="text" id="subject" name="subject" class="wd100p"/>
	    </td>
	    <th>등록자</th>
	    <td>
	    	<input type="text" id="chngNm" name="chngNm" class="wd100p"/>
	    </td>
	    <th class="wd10p">시작일</th>
	    <td>
	    	<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	    </td>
	    </tr>
	    <tr>
	    <th>교육장소</th>
	    <td>
	    	<input type="text" id="ednPlace" name="ednPlace" class="wd100p"/>
	    </td>
	    <th>주관처 명</th>
	    <td>
	    	<input type="text" id="mngtInstNm" name="mngtInstNm" class="wd100p"/>
	    </td>
	    <th>구분</th>
	  	<td>
	  		<input type="radio" id="inexIe" name="inexIe" value="A"checked> 전체
		 	<input type="radio" id="inexIe" name="inexIe" value="E"> 외부교육
			<input type="radio" id="inexIe" name="inexIe" value="I"> 내부교육
	  	</td>
	  	<tr>
	    <th>교육목적</th>
	    <td>
	    	<input type="text" id="edcObj" name="edcObj" class="wd100p"/>
	    </td>
	    <th>진행상태</th>
	    <td>
	    	<select id="tkawyState" name="tkawyState" class="wd100p"> </select>
	    </td>
	    <th >구분2</th>
			    <td>
	   		    <input type="radio" id="inexIe2" name="inexIe2" value="A"> 의무교육
		     	<input type="radio" id="inexIe2" name="inexIe2" value="B"> 안전교육
		     	<input type="radio" id="inexIe2" name="inexIe2" value="C"> 기타
	   			</td>
	  	</tr>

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
		<input type="hidden" id="edmnIdx" name="edmnIdx">
		<input type="hidden" id="apprSeq" name="apprSeq">
		<input type="hidden" id="apprNo" name="apprNo">
		<input type="hidden" id="rtnReas" name="rtnReas">
		<input type="hidden" id="prosState" name="prosState">
		<input type="hidden" id="maxApprSeq" name="maxApprSeq">
		<input type="hidden" id="fileId" name="fileId">
		<input type="hidden" id="fileSe" name="fileSe" value="MG04">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<input type="hidden" id="userId" name="userId" value="${session.userId}" />

		<table class="tb02 mgT5 mgB5">

		<tr>
	    <th class="ensTh">교육 명</th>
	    <td>
	    	<input type="text" id="subject" name="subject" class="wd100p inputCheck" disabled="disabled" />
	    </td>
	    <th>교육기간</th>
	    <td>
	    	<div class="dateBox dateBox"><input type="text" id="beginDt" name="beginDt" disabled="disabled" /></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox"><input type="text" id="endDt" name="endDt" disabled="disabled" /></div>
	    </td>
	    </tr>
	    <tr>
	    <th>주관처 명</th>
	    <td>
	    	<input type="text" id="mngtInstNm" name="mngtInstNm" class="wd100p" disabled="disabled" />
	    </td>
	    <th>교육장소</th>
	    <td>
	    	<input type="text" id="edcPlace" name="edcPlace" class="wd100p" disabled="disabled" />
	    </td>
	    </tr>
	    <tr>
	    <th rowspan ="3">교육목적</th>
	    <td rowspan ="3">
	    	<textarea id="edcObj" name="edcObj" style="min-height:70px;" disabled="disabled" ></textarea>
	    </td>
	   <th>구분</th>
	  	<td>
	  		<input type="radio" id="inexIe" name="inexIe" value="E" disabled="disabled"  checked> 외부교육
			<input type="radio" id="inexIe" name="inexIe" value="I" disabled="disabled" > 내부교육
	  	</td>
	  	</tr>
	  	<tr>
			    <th >구분2</th>
			    <td>
	   		    <input type="radio" id="inexIe2" name="inexIe2" value="A"> 의무교육
		     	<input type="radio" id="inexIe2" name="inexIe2" value="B"> 안전교육
		     	<input type="radio" id="inexIe2" name="inexIe2" value="C"> 기타
	   			</td>
		</tr>
		<tr>
			    <th >전달유무</th>
			    <td>
	   		    <input type="radio" id="tranYn" name="tranYn" value="Y" checked> 유
		     	<input type="radio" id="tranYn" name="tranYn" value="N"> 무
	   			</td>
		</tr>
	  	<tr>
	  	<th class="hei9">교육내용</th>
	    <td colspan="3" class="hei9">
	    	<textarea id="content" name="content" style="min-height:70px;" disabled="disabled" ></textarea>
	    </td>
	    </tr>
	  	<tr>
	    <th>활용방안</th>
	    <td colspan="3">
	    	<textarea id="aplp" name="aplp" style="min-height:70px;" disabled="disabled" ></textarea>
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
