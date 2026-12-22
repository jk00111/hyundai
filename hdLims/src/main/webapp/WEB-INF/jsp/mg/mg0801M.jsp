<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	initGrid();
	initGrid02();
    btnEvent();
    fn_search_grid("mg/rsfcMstSelect.lims","", "#grid_wrap");
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "rsfcSe", headerText : "직책구분",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "L23001") {
	            				return "KOLAS 국제공인 시험기관";
	            			} else if(value == "L23002") {
	            				return "KOLAS 국가공인 검사기관";
	            			} else if(value == "L23003") {
	            				return "식약처 식품 등 시험·검사기관";
	            			} else if(value == "L23004") {
	            				return "식약처 축산물 시험·검사기관";
	            			} else if(value == "L23005") {
	            				return "직원";
	            			} else if(value == "L23006") {
	            				return "시험원";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "rsfcNm", headerText : "직책명", width : 350 },
	            	{ dataField : "rsfcPdNm", headerText : "정/부", width : 200 },
	            	{ dataField : "rsfcCd", headerText : "직무코드", visible : false}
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
	  	fn_search_grid_data("/mg/rsfcDtlSelect.lims", "#grid_wrap02", data);
    });
}

function initGrid02(){
	var columnLayout = [
						{ dataField : "rgst1No", headerText : "ISO/IEC 17025 요건번호", width : 160},
		            	{ dataField : "rqst2No", headerText : "ISO/IEC 17020 요건번호", width : 160 },
		            	{ dataField : "content", headerText : "직무내용"},
		            	{ dataField : "lstApprNm", headerText : "최종결재권자", width : 80 },
		            	{ dataField : "rsfcDoc", headerText : "직무수행 관련문서", width : 140 },
		            	{ dataField : "rsfcCd", headerText : "직무코드게시판", width : 140 , visible : false},
		            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 }
		//            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 , visible : false}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap02"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
    });
}

function btnEvent(){

    //추가
    $('#btnNew').click(function() {
    $('#saveForm')[0].reset();
    AUIGrid.setGridData("#grid_wrap02",[]);
	fn_search_grid("mg/rsfcMstSelect.lims", "", "#grid_wrap");
    });

    //저장
    $('#BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(saveForm.rsfcCd.value==""){
    		alert("직무목록을 선택해주세요.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var saveType = fnAjaxAction2("mg/rsfcDtlSave.lims",JSON.stringify(data),'POST');
        	if(saveType > 0){
        		alert('저장이 완료되었습니다.');
        	}
    	}
    	$('#btnNew').click();
    	fn_search_grid("mg/rsfcMstSelect.lims", "", "#grid_wrap");
    });

}
</script>
<div id="mg08Div">
	<article class="subConStit">
	<h6>직무목록</h6>
	</article>
	<div id="grid_wrap" class="gridResize "></div>
	<article class="subConStit">
		<h6>직무내역</h6>
			<div class="tbBtnBox">
				<button id="btnNew" class="tbBtn">추가</button>
			</div>
		</article>
		<div id="grid_wrap02" class="gridResize "></div>
	<div class="sub_blue_01 " id="detailDiv">
		<article class="subConStit">
		<h6>직무 내역 상세</h6>
		<div class="tbBtnBox">
			<button id="BtnSave" class="tbBtn">저장</button>
		</div>
		</article>
		<form id="saveForm">
			<input type="hidden" id="createId" name="createId" value="${session.userId}" />
			<input type="hidden" id="rsfcCd" name="rsfcCd"/>
			<input type="hidden" id="rsfcSeq" name="rsfcSeq"/>
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd19p">ISO/IEC 17025 요건번호</th>
	    <td>
	    	<input type="text" id="rgst1No" name="rgst1No" class="wd100p"/>
	    </td>
	    <th rowspan="4" class="wd10p">직무내용</th>
	    <td rowspan="4">
	    	<textarea id="content" name="content"></textarea>
	    </td>
	    </tr>
	    <tr>
	    <th>ISO/IEC 17020 요건번호</th>
	    <td>
	    	<input type="text" id="rqst2No" name="rqst2No" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>최종결재권자</th>
	    <td>
	    	<input type="text" id="lstApprNm" name="lstApprNm" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>직무수행관련문서</th>
	    <td>
	    	<input type="text" id="rsfcDoc" name="rsfcDoc" class="wd100p"/>
	    </td>
	    </tr>
		</table>
		</form>
	</div>
</div>
