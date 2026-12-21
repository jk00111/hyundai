<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	$('#ar0601Btn').click();
});

function initGrid(){
	var columnLayout = [
	                    { dataField : "testitmCd",     headerText : "시험항목코드", visible : false},
	                    { dataField : "korNm",         headerText : "한글명" ,editable: false} ,
	                    { dataField : "engNm",         headerText : "영문명",editable: false} ,
	                    { dataField : "abrv",          headerText : "약어",editable: false} ,
	                    { dataField : "itmFee",        headerText : "항목수수료",editable: true} ,
	                    { dataField : "testitmNm",     headerText : "시험항목명", visible : false} ,
	                    { dataField : "useYn",         headerText : "사용여부", visible : false} ,
	                    { dataField : "ncknm",         headerText : "이명", visible : false} ,
	                    { dataField : "testitmLclasCd",headerText : "시험항목대분류코드", visible : false} ,
	                    { dataField : "testitmMlsfcCd",headerText : "시험항목중분류코드", visible : false} ,
	                    { dataField : "lKorNm",        headerText : "대분류한글명", visible : false} ,
	                    { dataField : "mKorNm",        headerText : "중분류한글명", visible : false} ,
	                    { dataField : "remnMttrDfn",   headerText : "잔류물질정의", visible : false}
	                   ];

	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	editable : true,
    	showRowCheckColumn : true,// 체크박스 표시 설정
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
	fn_Enter_Search("searchForm", "ar0601Btn");
}

function btnEvent(){

	//조회
	$('#ar0601Btn').click(function() {

		fn_search_grid("/cm13/selectListAnalysis.lims","searchForm", "#grid_wrap");
	});

	 //저장
    $('#ar0601BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
    	var data = $("#saveForm").serializeFormJSON();
    	var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap");
    	if(editedRowItems.length > 0)
			data.updateGridData = editedRowItems;

    		var saveType = fnAjaxAction2("ar/itmFeeSave.lims",JSON.stringify(data),'POST');
        	if(saveType == 1)
       			alert('저장이 완료되었습니다.');
        	    $('#ar0601Btn').click();
        });
}

</script>
<div id="Sm07Div">
	<article class="subConStit">

	<h6>수수료관리</h6>

	<div class="tbBtnBox">
		<button id="ar0601Btn" class="tbBtn">조회</button>
		<button id="ar0601BtnSave" class="tbBtn">저장</button>
	</div>

	</article>
	<form id="searchForm" name="searchForm" onsubmit="return false;">
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th>시험항목그룹</th>
					<td>
						<select id="testitmLclasCd" name="testitmLclasCd">
							<option value=''>전체</option>
							<c:forEach var="item" items="${itmGrpLst}" varStatus="status">
								<option value='<c:out value='${item.code}'/>'><c:out value='${item.codeName}'/></option>
							</c:forEach>
						</select>
					</td>
					<th>시험항목명</th>
					<td>
						<input type="text" id="korNm" name="korNm" >
					</td>
				</tr>
			</table>
		</form>

	<div id="grid_wrap" class="gridResize wd100P"></div>
</div>
