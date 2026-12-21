<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	fnDatePickerImg("joincDt");
	fnDatePickerImg("brtdDt");
	$('#joincDt').val(fnGetToday(1,0));
	$('#brtdDt').val(fnGetToday(0,0));

	initGrid01();
	initGrid02();
    btnEvent();
//    initFile();

});


function initGrid01(){
	var columnLayout01 = [
					{ dataField : "careSeq", headerText : "번호", width : 140, visible : false},
	            	{ dataField : "careNm", headerText : "근무처", width : 200, style : "tbLft" },
	            	{ dataField : "termTx", headerText : "기간", width : 140 },
	            	{ dataField : "chrgJob", headerText : "담당업무", style : "tbLft"},
	            	{ dataField : "fileId", headerText : "첨부파일", width : 140,
                    	renderer : {
	              			type : "IconRenderer",
	              			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
	              			iconHeight : 16,
	              			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
	              				"default" : "../../../img/add_file.png" // default
	              			},
	              			onclick : function(rowIndex, columnIndex, value, item) {
	              				filePop();
	              				//alert("( " + rowIndex + ", " + columnIndex + " ) " + '${sc01VO.saveType}' + " 이미지 클릭");
	              				//addImgFile(rowIndex, columnIndex, item);
	              			}
                    	},
            			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
                			if(value != "") {
                				return "";
                			}
                			return value;
                		}
	            	}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
		selectionMode : "multipleCells",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap01", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("ar01InfoForm", rowInfo.item);
    });

}

function initGrid02(){
	var columnLayout02 = [
						{ dataField : "crqfSeq", headerText : "번호", width : 140, visible : false},
		            	{ dataField : "crqfNm", headerText : "자격증명", style : "tbLft"},
		            	{ dataField : "crtfDt", headerText : "취득일", width : 140, dataType : "date"
		        			, formatString : "yyyy-mm-dd"
		        				, editRenderer : {
		        			    	type : "CalendarRenderer",
		        					defaultFormat : "yyyy-mm-dd",
		        					showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 출력 여부
		        					onlyCalendar : true, // 사용자 입력 불가, 즉 달력으로만 날짜입력 (기본값 : true)
		        					showExtraDays : true // 지난 달, 다음 달 여분의 날짜(days) 출력
		        				}
		            	},
		            	{ dataField : "fileId2", headerText : "첨부파일",width : 140,
	                    	renderer : {
		              			type : "IconRenderer",
		              			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
		              			iconHeight : 16,
		              			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
		              				"default" : "../../../img/add_file.png" // default
		              			},
		              			onclick : function(rowIndex, columnIndex, value, item) {
		              				crqfFilePop();
		              				//alert("( " + rowIndex + ", " + columnIndex + " ) " + '${sc01VO.saveType}' + " 이미지 클릭");
		              				//addImgFile(rowIndex, columnIndex, item);
		              			}
	                    	},
	            			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	                			if(value != "") {
	                				return "";
	                			}
	                			return value;
	                		}
	                    }
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
		selectionMode : "multipleCells",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("ar01InfoForm", rowInfo.item);
    });
}

function btnEvent(){

	 //경력 추가
	 $('#careBtnAdd').click(function () {
		 AUIGrid.addRow("#grid_wrap01", {"careSeq":"","fileId":""}, 'last');
	 });

    //경력 삭제
	 $('#careBtnDel').click(function(){
	 	var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap01");
	 	if(checkedItems.length <= 0 ) {
	 		alert("체크된 항목이 없습니다.");
	 		return;
	 	}
	 	AUIGrid.removeCheckedRows("#grid_wrap01");
	 });

	 //자격증 추가
	 $('#crqfBtnAdd').click(function () {
		 AUIGrid.addRow("#grid_wrap02", {"crqfSeq":"","fileId2":""}, 'last');
	 });

    //자격증 삭제
	 $('#crqfBtnDel').click(function(){
	 	var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");
	 	if(checkedItems.length <= 0 ) {
	 		alert("체크된 항목이 없습니다.");
	 		return;
	 	}
	 	AUIGrid.removeCheckedRows("#grid_wrap02");
	 });

    //저장
    $('#mg01BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(ar01InfoForm.userCd.value==""){
    		alert("연구원을 선택해주세요.");
    		return;
    	}
    	if(formValidationCheck("ar01InfoForm")){
    		return;
    	}else{
    		var data = $("#ar01InfoForm").serializeFormJSON();
//    		FileObj.startUpload();
        	var saveType = fnAjaxAction("mg/rscrInfoSave.lims", data);
        	//경력저장
        	var data = {};
    		var data = $("#ar01InfoForm").serializeFormJSON();
    		var addedRowItems01 = AUIGrid.getAddedRowItems("#grid_wrap01");
     		var editedRowItems01 = AUIGrid.getEditedRowItems("#grid_wrap01");
     		var removedRowItems01 = AUIGrid.getRemovedItems("#grid_wrap01");

     		if(addedRowItems01.length > 0)
     			data.addGridData01 = addedRowItems01;

    		if(editedRowItems01.length > 0)
    			data.updateGridData01 = editedRowItems01;

    		if(removedRowItems01.length > 0)
    			data.delGridData01 = removedRowItems01;

    		var saveType01 = fnAjaxAction2("mg/crqfSave.lims",JSON.stringify(data),'POST');
    		//자격증 저장
    		var data = {};
    		var data = $("#ar01InfoForm").serializeFormJSON();
    		var addedRowItems02 = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems02 = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems02 = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems02.length > 0)
     			data.addGridData02 = addedRowItems02;

    		if(editedRowItems02.length > 0)
    			data.updateGridData02 = editedRowItems02;

    		if(removedRowItems02.length > 0)
    			data.delGridData02 = removedRowItems02;

    		var saveType02 = fnAjaxAction2("mg/careSave.lims",JSON.stringify(data),'POST');


        	if(saveType != 0 || saveType01 != 0 || saveType02 != 0){
        		alert('저장이 완료되었습니다.');
        	}

        	$('#ar01InfoForm')[0].reset();
        	var rsfcSe = '${session.rsfcSe}';
        	//L30001:직원 / L30002:기술책임자 / L30003:품질책임자/L30004:소장 /L30005:퇴사자

        	if(rsfcSe == "L30001"){
        		data.userId = "${session.userId}";
        		data.userNm = "${session.userNm}";
        	}
        	fn_search_grid_data("/mg/labUserSelect.lims", "#grid_wrap", data);
        	$('#joincDt').val(fnGetToday(1,0));
        	$('#brtdDt').val(fnGetToday(0,0));
    	   	AUIGrid.setGridData("#grid_wrap01",[]);
    	   	AUIGrid.setGridData("#grid_wrap02",[]);
    	}
    });

}

function filePop(){
	var filePop = new LayerPop('subWrap', '/cm/cm0303P.lims');
	filePop.open();
}
function crqfFilePop(){
	var crqfFilePop = new LayerPop('subWrap', '/cm/cm0302P.lims');
	crqfFilePop.open();
}
</script>
<div id="subWrap">
	<article class="subConStit">
	<h6>기본정보</h6>
	<div class="tbBtnBox">
		<button id="mg01BtnSave" class="tbBtn">저장</button>
	</div>
	</article>
	<form id="ar01InfoForm">
		<input type="hidden" id="userCd" name="userCd"/>
		<input type="hidden" id="fileId" name="fileId">
		<input type="hidden" id="fileId2" name="fileId2">
		<input type="hidden" id="fileSe" name="fileSe" value="MG01">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd8p">성명</th>
	    <td>
	    	<input type="text" id="userNm" name="userNm" class="wd100p" disabled="disabled" />
	    </td>
	    <th class="wd8p">사번</th>
	    <td>
	    	<input type="text" id="userId" name="userId" class="wd100p" disabled="disabled" />
	    </td>
	    <th class="wd8p">부서</th>
	    <td>
	    	<input type="text" id="deptname" name="deptname" class="wd100p" disabled="disabled" />
	    </td>
	    <th class="wd8p">직위</th>
	    <td>
	    	<input type="text" id="positionname" name="positionname" class="wd100p" disabled="disabled" />
	    </td>
	    </tr>
	    <tr>
	    <th>최종학력</th>
	    <td>
	    	<input type="text" id="acad" name="acad" class="wd100p"/>
	    </td>
	    <th>전공</th>
	    <td>
	    	<input type="text" id="major" name="major" class="wd100p"/>
	    </td>
	    <th>입사일</th>
	    <td>
	    	<div class="dateBox dateBox1"><input type="text" id="joincDt" name="joincDt" class="inputCheck"></div>
	    </td>
	    <th>생년월일</th>
	    <td>
	    	<div class="dateBox dateBox2"><input type="text" id="brtdDt" name="brtdDt" class="inputCheck"></div>
	    </td>
	    </tr>
	    <tr>
	  	<th>성별</th>
	  	<td>
	  		<input type="radio" id="sexMw" name="sexMw" value="M"checked> 남자
		 	<input type="radio" id="sexMw" name="sexMw" value="W"> 여자
	  	</td>
	  	<th>인증번호</th>
	    <td>
	    	<input type="text" id="cfNo" name="cfNo" class="wd100p"/>
	    </td>
	    <c:if test="${auditYn eq 'N'}">
	    <th>직책</th>
	  	<td colspan="3">
	  		<input type="radio" id="code" name="code" value = "L30001"class="inputCheck"> 직원
		 	<input type="radio" id="code" name="code" value = "L30002" checked class="inputCheck"> 기술책임자
			<input type="radio" id="code" name="code" value = "L30003" class="inputCheck"> 품질책임자
			<input type="radio" id="code" name="code" value = "L30004" class="inputCheck"> 소장
			<input type="radio" id="code" name="code" value = "L30005" class="inputCheck"> 퇴사자
	  	</td>
	  	</c:if>
	</table>
	</form>
	<article class="subConStit">
	<h6>경력</h6>
	<div class="tbBtnBox">
		<button id="careBtnAdd" class="tbBtn">추가</button>
		<button id="careBtnDel" class="tbBtn">삭제</button>
	</div>
	</article>
	<div id="grid_wrap01" class="gridResize "></div>

	<article class="subConStit">
	<h6>자격증</h6>
	<div class="tbBtnBox">
		<button id="crqfBtnAdd" class="tbBtn">추가</button>
		<button id="crqfBtnDel" class="tbBtn">삭제</button>
	</div>
	</article>
	<div id="grid_wrap02" class="gridResize "></div>
</div>
