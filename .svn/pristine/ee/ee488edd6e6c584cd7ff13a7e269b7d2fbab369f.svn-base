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
	fnDatePickerImg("datepicker3");
	fnDatePickerImg("datepicker4");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
	$('#datepicker3').val(fnGetToday(0,0));
	$('#datepicker4').val(fnGetToday(0,0));
	initGrid();
	initGrid02();
	initGrid03();
    btnEvent();
    initFile();
    $('#im04BtnSearch').click();
	//기술책임자
	var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", '${rs05VO.skilId}', null,"saveForm", skilIdLst);
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "intmMngNo", headerText : "장비관리번호", width : 100},
	            	{ dataField : "intmNm", headerText : "장비명", width : 200 },
	            	{ dataField : "intmBuyDt", headerText : "장비구입일자", width : 100 },
	            	{ dataField : "seInstYn", headerText : "구분_시험검사장비",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "seKolasYn", headerText : "구분_KOLAS장비",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "seEtcYn", headerText : "구분_기타",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "intmIdx", headerText : "intmIdx",visible : false},
	            	{ dataField : "prvdEntpNm", headerText : "공급업체명", width : 140 },
	            	{ dataField : "prvdEntpTel", headerText : "기기일련번호", width : 140 },
	            	{ dataField : "buyPrice", headerText : "구입가격",dataType : "numeric"},
	            	{ dataField : "realm", headerText : "분야용도"},
	            	{ dataField : "mngChrgId", headerText : "관리담당자"},
	            	{ dataField : "pofrYn", headerText : "교정대상", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "useYn", headerText : "사용여부", width : 140,visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "testUseYn", headerText : "실험결과사용여부", width : 140,visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "chngId", headerText : "등록자"},
	            	{ dataField : "chngDate", headerText : "등록일" , visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {
    	$('#saveForm')[0].reset();
    	$('.saveFormReset').each(function(){
    		$(this).val("");
    	});
    	AUIGrid.setGridData("#grid_wrap03",[]);
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

		var intmIdx = saveForm.intmIdx.value;
    	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});
    	$('#datepicker3').val(fnGetToday(0,0));
    	$('#datepicker4').val(fnGetToday(0,0));

    	FileObj.reset();
        //saveForm.intmIdx.value = intmIdx;
    	//saveForm.chckSeq.value = chckSeq;


    });

  //엔터조회 이벤트
	fn_Enter_Search("SearchForm", "im04BtnSearch");

}

function initGrid02(){
	var columnLayout = [
						{ dataField : "chckSeq", headerText : "번호", width : 140,visible : false},
		            	{ dataField : "datepicker3", headerText : "점검일자", width : 140 },
		            	{ dataField : "datepicker4", headerText : "예정일자", width : 140 },
		            	{ dataField : "skilId", headerText : "기술책임자", width : 140,visible : false},
		            	{ dataField : "userNm", headerText : "기술책임자", width : 140 },
		            	{ dataField : "skilCnfmDate", headerText : "확인일", width : 140 , visible : false },
		            	{ dataField : "state", headerText : "진행상태",
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "L33001") {
		            				return "요청";
		            			} else if(value == "L33002") {
		            				return "확인";
		            			}
		            			return value;
		            		}},
		            	{ dataField : "chngId", headerText : "등록자"},
		            	{ dataField : "chngDate", headerText : "등록일" , visible : false},
		            	{ dataField : "fileId", headerText : "파일id",visible : false}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap02"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	//reset
    	$('#saveForm')[0].reset();
    	$('.saveFormReset').each(function(){
    		$(this).val("");
    	});

    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

		var chckSeq = saveForm.chckSeq.value;
    	fn_search_grid_data("im/chckRstSelect.lims", "#grid_wrap03",{chckSeq:chckSeq});

    	FileObj.reset();
	    initFile();
	    im04BtnSave.style.display = "none"
	    im04BtnModify.style.display = ""

//    	$('#saveForm')[0].reset();
//    	saveForm.intmIdx.value = intmIdx;
 //   	saveForm.chckSeq.value = chckSeq;
    });
}

function initGrid03(){
	var chckJdg = [{"code":"L11001", "codeName":"적합"}
	,{"code":"L11002", "codeName":"부적합"}]
	var columnLayout = [
					{ dataField : "rst1Se", headerText : "구분1", width : 140},
	            	{ dataField : "rst2Se", headerText : "구분2", width : 140 },
	            	{ dataField : "chckItem", headerText : "점검항목", width : 140 },
	            	{ dataField : "chckMth", headerText : "점검방법"},
	            	{ dataField : "chckSpec", headerText : "판단기준", width : 140 },
	            	{ dataField : "chckRst", headerText : "결과", width : 140 },
	            	{ dataField : "chckJdg", headerText : "적/부",
	        			labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	        				var retStr = "";
	        				for(var i in chckJdg) {
	        					if(chckJdg[i]["code"] == value) {
	        						retStr = chckJdg[i]["codeName"];
	        						break;
	        					}
	        				}
	        				return retStr == "" ? value : retStr;},

		            	editRenderer : {
		        			type : "DropDownListRenderer",
		        			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
		        			list : chckJdg,
		        			keyField : "code", // key 에 해당되는 필드명
		        			valueField : "codeName" // value 에 해당되는 필드명
		        		}
		        	},
	            	{ dataField : "intmIdx", headerText : "장비seq",visible : false},
	            	{ dataField : "chckSeq", headerText : "점검seq",visible : false},
	            	{ dataField : "rstSeq", headerText : "결과seq",visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
	//	height:gridHeight("grid_wrap03"),
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		editable : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
function btnEvent(){
    //검색
    $('#im04BtnSearch').click(function() {
    	fn_search_grid("im/intmSelect.lims","SearchForm", "#grid_wrap");
    });

  	//복사
    $('#im04BtnCopy').click(function() {
    	im04BtnSave.style.display = ""
    	im04BtnModify.style.display = "none"
    	saveForm.chckSeq.value="";
    	saveForm.fileId.value="";
    	saveForm.skilId.value="";
    	$('#datepicker3').val(fnGetToday(0,0));
    	$('#datepicker4').val(fnGetToday(0,0));

    	FileObj.reset();

    });

  	//승인요청
  	$('#im04BtnAppr').click(function(){
  		if(saveForm.chckSeq.value!=""){
  			if(!confirm("승인요청을 진행하시겠습니까?"))
				return;
  			if(saveForm.intmIdx.value==""){
  	    		alert("장비를 선택해주세요.");
  	    		return;
  	    	}
  			var selectedApprList = AUIGrid.getGridData("#grid_wrap03");
  	    	if(selectedApprList.length < 1) {
  	    		alert("결과가 입력되지 않았습니다.");
  	    		return;
  	    	}

  	    	if(saveForm.state.value =="L33001" || saveForm.state.value =="L33002"){
  	    		alert("결재가 완료되었거나 진행중입니다.");
  	    		return;
  	    	}
  	    	if(formValidationCheck("saveForm")){
  	    		return;
  	    	}
  			var data = $("#saveForm").serializeFormJSON();
    		var saveType2 = fnAjaxAction2("im/chckApprSave.lims",JSON.stringify(data),'POST');
    		if(saveType2 > 0){
        		alert('승인요청이 완료되었습니다.');
    		}

  		}else{
  			if(!confirm("입력한 결과를 저장하고 승인요청을 진행하시겠습니까?"))
				return;

  			if(saveForm.intmIdx.value==""){
  	    		alert("장비를 선택해주세요.");
  	    		return;
  	    	}
  	    	var selectedApprList = AUIGrid.getGridData("#grid_wrap03");
  	    	if(selectedApprList.length < 1) {
  	    		alert("결과가 입력되지 않았습니다.");
  	    		return;
  	    	}
  	    	if(formValidationCheck("saveForm")){
  	    		return;
  	    	}
    		var data = $("#saveForm").serializeFormJSON();
    		var chckSeq = fnAjaxAction2("im/chckSave.lims",JSON.stringify(data),'POST');

    		FileObj.startUpload();
    		var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap03");
    		if(addedRowItems.length > 0)
     			data.addGridData = addedRowItems;

    		data.chckSeq = chckSeq;
    		var selectedApprList03 = AUIGrid.getGridData("#grid_wrap03");
 			if(selectedApprList03.length > 0) {
 				var saveType = fnAjaxAction2("im/chckRstSave.lims",JSON.stringify(data),'POST');
 			}
 			var saveType2 = fnAjaxAction2("im/chckApprSave.lims",JSON.stringify(data),'POST');
    		if(saveType2 > 0){
        		alert('승인요청이 완료되었습니다.');
    		}
  		}
  		var intmIdx = saveForm.intmIdx.value;
    	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});
    	$('#saveForm')[0].reset();
    	$('.saveFormReset').each(function(){
    		$(this).val("");
    	});
    	saveForm.intmIdx.value = intmIdx;
    	$('#datepicker3').val(fnGetToday(0,0));
    	$('#datepicker4').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap03",[]);

    	FileObj.reset();
    	$('#fileManageDiv').find("#fileCount").text('0');
  	});

    //추가
    $('#im04BtnNew').click(function() {
    	if(fnIsEmpty(saveForm.intmIdx.value)){
    		alert("장비를 선택해주세요.");
    		return;
    	}
    	var intmIdx = saveForm.intmIdx.value;
    	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});

    	//hidden값 별도처리
    	$('#saveForm')[0].reset();
    	$('.saveFormReset').each(function(){
    		$(this).val("");
    	});

    	saveForm.intmIdx.value = intmIdx;
    	$('#datepicker3').val(fnGetToday(0,0));
    	$('#datepicker4').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap03",[]);

    	FileObj.reset();
    	$('#fileManageDiv').find("#fileCount").text('0');
        im04BtnSave.style.display = ""
    	im04BtnModify.style.display = "none"
    });

    //저장
    $('#im04BtnSave').click(function() {
    	if(saveForm.intmIdx.value==""){
    		alert("장비를 선택해주세요.");
    		return;
    	}
    	var selectedApprList = AUIGrid.getGridData("#grid_wrap03");
    	if(selectedApprList.length < 1) {
    		alert("결과가 입력되지 않았습니다.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var chckSeq = fnAjaxAction2("im/chckSave.lims",JSON.stringify(data),'POST');

    		FileObj.startUpload();
    		var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap03");
    		if(addedRowItems.length > 0)
     			data.addGridData = addedRowItems;

    		data.chckSeq = chckSeq;
    		var selectedApprList03 = AUIGrid.getGridData("#grid_wrap03");
 			if(selectedApprList03.length > 0) {
 				var saveType = fnAjaxAction2("im/chckRstSave.lims",JSON.stringify(data),'POST');
 			}
        	if(saveType > 0){
        		alert('저장이 완료되었습니다.');
    	}
        	var intmIdx = saveForm.intmIdx.value;
        	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});
        	$('#saveForm')[0].reset();
        	saveForm.intmIdx.value = intmIdx;
        	$('#datepicker3').val(fnGetToday(0,0));
        	$('#datepicker4').val(fnGetToday(0,0));
        	AUIGrid.setGridData("#grid_wrap03",[]);

        	FileObj.reset();
        	$('#fileManageDiv').find("#fileCount").text('0');
    	}
        im04BtnSave.style.display = ""
        im04BtnModify.style.display = "none"
    });

    //수정
    $('#im04BtnModify').click(function() {
    	if(saveForm.intmIdx.value==""){
    		alert("장비를 선택해주세요.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var saveType3 = fnAjaxAction2("im/chckModify.lims",JSON.stringify(data),'POST');

    		FileObj.startUpload();
    		var data = {};
    		var data = $("#saveForm").serializeFormJSON();
    		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap03");
     		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
     		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap03");

     		if(addedRowItems03.length > 0)
     			data.addGridData03 = addedRowItems03;

    		if(editedRowItems03.length > 0)
    			data.updateGridData03 = editedRowItems03;

    		if(removedRowItems03.length > 0)
    			data.delGridData03 = removedRowItems03;
       //	alert(JSON.stringify(data));
 				var saveType = fnAjaxAction2("im/chckRstModify.lims",JSON.stringify(data),'POST');

        	if(saveType != 0 || saveType3 != 0){
        		alert('저장이 완료되었습니다.');
    	}


 //
        	var intmIdx = saveForm.intmIdx.value;
        	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});
        	$('#saveForm')[0].reset();
        	saveForm.intmIdx.value = intmIdx;
        	$('#datepicker3').val(fnGetToday(0,0));
	       	$('#datepicker4').val(fnGetToday(0,0));
    	   	AUIGrid.setGridData("#grid_wrap03",[]);

    	   	FileObj.reset();
    	   	$('#fileManageDiv').find("#fileCount").text('0');
            im04BtnSave.style.display = ""
            im04BtnModify.style.display = "none"
    	}
    });

	//삭제
	$('#im04BtnDelete').click(function(){
		if(saveForm.chckSeq.value==""){
    		alert("삭제하실 중간점검 목록을 선택해주세요.");
    		return;
    	}
		if(!confirm("삭제하시겠습니까?"))
			return;
		var data = $("#saveForm").serializeFormJSON();
		var saveType2 = fnAjaxAction2("im/chckRstDelete.lims",JSON.stringify(data),'POST');
		var saveType = fnAjaxAction2("im/chckDelete.lims",JSON.stringify(data),'POST');
    	if(saveType > 0 && saveType2 > 0 ) {
    		alert('삭제가 완료되었습니다.');
	}
    	var intmIdx = saveForm.intmIdx.value;
    	fn_search_grid_data("im/chckSelect.lims", "#grid_wrap02",{intmIdx:intmIdx});
    	$('#saveForm')[0].reset();
    	saveForm.intmIdx.value = intmIdx;

    	$('#datepicker3').val(fnGetToday(0,0));
    	$('#datepicker4').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap03",[]);

    	FileObj.reset();
    	$('#fileManageDiv').find("#fileCount").text('0');
        im04BtnSave.style.display = ""
        im04BtnModify.style.display = "none"
	});

	 //행추가
	 $('#im04BtnAdd').click(function () {
		 AUIGrid.addRow("#grid_wrap03", {"intmIdx":saveForm.intmIdx.value,"chckSeq":saveForm.chckSeq.value}, 'last');
	 });

	//행삭제
	$('#im04BtnDel').click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap03");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}
		AUIGrid.removeCheckedRows("#grid_wrap03");
	});
}
function initFile(){
	var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	FileOptions.autoSubmit = false;
	FileObj  = $("#fileuploader").uploadFile(FileOptions);
}
</script>
<div id="im01Div">
	<article class="subConStit">

	<h6>장비목록</h6>

	<div class="tbBtnBox">
		<button id="im04BtnSearch" class="tbBtn">조회</button>
	</div>

	</article>
	<form id="SearchForm" name="SearchForm">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd12p">장비관리번호</th>
	    <td>
	    	<input type="text" id="intmMngNo" name="intmMngNo" class="wd100p"/>
	    </td>
	     <th class="wd12p">장비명</th>
	    <td>
	    	<input type="text" id="intmNm" name="intmNm" class="wd100p"/>
	    </td>
	    <th class="wd10p">사용여부</th>
	  	<td>
	  		<input type="radio" id="useA" name="useYn" value="A"checked> 전체
		 	<input type="radio" id="useY" name="useYn" value="Y"> 사용
			<input type="radio" id="useN" name="useYn" value="N"> 폐기
	  	</td>
	  	</tr>
	  	<tr>
	    <th>공급업체명</th>
	    <td>
	    	<input type="text" id="prvdEntpNm" name="prvdEntpNm" class="wd100p"/>
	    </td>
	    <th>장비구입일자</th>
	    <td>
	    	<input type="checkbox" id="intmBuyDtCk" name="intmBuyDtCk"/>
	    	<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	    </td>
	    <th>교정대상</th>
	  	<td>
	  		<input type="radio" id="pofrA" name="pofrYn" value="A"checked> 전체
		 	<input type="radio" id="pofrY" name="pofrYn" value="Y"> Yes
			<input type="radio" id="pofrN" name="pofrYn" value="N"> No
	  	</td>
	  	</tr>
	  	<tr>
	    <th>분야용도</th>
	    <td colspan="3">
	    	<input type="text" id="realm" name="realm" class="wd100p"/>
	    </td>
	    <th>관리담당자</th>
	    <td>
	    	<input type="text" id="mngChrgId" name="mngChrgId" class="wd100p"/>
	    </td>
	    </tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<article class="subConStit">
		<h6>장비 중간점검 목록</h6>
		<div class="tbBtnBox">
			<button id="im04BtnNew" class="tbBtn">추가</button>
			<button id="im04BtnCopy" class="tbBtn">복사</button>
		</div>
		</article>
		<div id="grid_wrap02" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<article class="subConStit">
		<h6>장비 중간점검 결과</h6>
		<div class="tbBtnBox">
			<button id="im04BtnAppr" class="tbBtn">승인요청</button>
			<button type="submit" id="im04BtnSave" class="tbBtn">저장</button>
			<button id="im04BtnModify" class="tbBtn"style="display:none">저장</button>
			<button id="im04BtnDelete" class="tbBtn">삭제</button>
		</div>
		</article>

		<form id="saveForm">
		<input type="hidden" id="state" name="state" class="saveFormReset">
		<input type="hidden" id="fileId" name="fileId" class="saveFormReset">
		<input type="hidden" id="fileSe" name="fileSe" value="IM04">
		<input type="hidden" id="intmIdx" name="intmIdx" />
		<input type="hidden" id="chckSeq" name="chckSeq" class="saveFormReset"/>
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd9p">점검 일자</th>
	    <td>
	    	<div class="dateBox dateBox3"><input type="text" id="datepicker3" name="datepicker3"/></div>
	    </td>
	    <th class="wd9p">예정 일자</th>
	    <td>
	    	<div class="dateBox dateBox4"><input type="text" id="datepicker4" name="datepicker4"/></div>
	    </td>
	    <th class="ensTh">기술 책임자</th>
		<td>
			<select id="skilId" name="skilId" class="wd45p inputCheck"></select>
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

		<article class="subConStit">
		<div class="tbBtnBox">
			<button id="im04BtnAdd" class="tbBtn">행추가</button>
			<button id="im04BtnDel" class="tbBtn">행삭제</button>
		</div>
		</article>

		<div id="grid_wrap03" class="gridResize "></div>
		<article class="subConStit">

		</article>
	</div>
</div>
