<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	$("#detailDiv").hide();
	initGrid();
    btnEvent();

});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "entp", headerText : "구분", width : 140 ,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "ENTP1") {
	            				return "업체";
	            			} else if(value == "ENTP2") {
	            				return "사업장";
	            			} else if(value == "ENTP3") {
	            				return "협력사";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "entpNm", headerText : "업체명", width : 140 },
	            	{ dataField : "entpChrgTel", headerText : "연락처", width : 140 },
	            	{ dataField : "entpChrg", headerText : "담당자"},
	            	{ dataField : "entpAddr", headerText : "소재지", width : 140 },
	            	{ dataField : "entpCeo", headerText : "대표자명", width : 140 },
	            	{ dataField : "entpTel", headerText : "전화번호"},
	            	{ dataField : "entpRegNo", headerText : "영업허가_신고번호"},
	            	{ dataField : "entpFax", headerText : "FAX"},
	            	{ dataField : "useYn", headerText : "사용여부", width : 140,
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
		height:gridHeight("grid_wrap")
    });
	AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {

		var selectedItems = event.selectedItems;
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
		if(saveForm.entp.value !="ENTP1"){
			sm07BtnSave.style.display = "none"
		}else if(saveForm.entp.value =="ENTP1"){
			sm07BtnSave.style.display = ""
		}
		$("#detailDiv").show();
	});

}

function btnEvent(){
    //검색
    $('#sm07BtnSearch').click(function() {
    	searchGrid(myGridID);
    });

    //신규
    $('#sm07BtnNew').click(function() {
    	$("#detailDiv").show();
    	$('#saveForm')[0].reset();

    });

    //저장
    $('#sm07BtnSave').click(function() {
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction("sm/entpSave.lims", data);
        	if(saveType > 0){
        		alert('저장이 완료되었습니다.');
    	}
        	$('#saveForm')[0].reset();
    	}
    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	var obj = $(this);
	fn_search_grid("sm/entpSelect.lims", "SeachForm", grid, obj);
};

</script>
<div id="Sm07Div">
	<article class="subConStit">

	<h6>업체목록</h6>

	<div class="tbBtnBox">
		<button id="sm07BtnSearch" class="tbBtn">조회</button>
		<button id="sm07BtnNew" class="tbBtn">신규</button>
	</div>

	</article>
	<form id="SeachForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>업체명</th>
	    <td>
	    <input type="text" id="entpNm" name="entpNm" class="wd50p"/>
	    </td>
	  	</tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<article class="subConStit">
		<h6>업체정보</h6>
		</article>

		<form id="saveForm" onsubmit="return false;">
		<input type="hidden" id="entpIdx" name="entpIdx" />
		<input type="hidden" id="entp" name="entp" />
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="ensTh">업체명</th>
	    <td>
	    	<input type="text" id="entpNm" name="entpNm" class="inputCheck wd100p"/>
	    </td>
	    <th>연락처</th>
	    <td>
	    	<input type="text" id="entpChrgTel" name="entpChrgTel" class="wd100p"/>
	    </td>
	    <th>담당자</th>
	    <td>
	    	<input type="text" id="entpChrg" name="entpChrg" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>소재지</th>
	    <td>
	    	<input type="text" id="entpAddr" name="entpAddr" class="wd100p"/>
	    </td>
	    <th>대표자명</th>
	    <td>
	    	<input type="text" id="entpCeo" name="entpCeo" class="wd100p"/>
	    </td>
	    <th>전화번호</th>
	    <td>
	    	<input type="text" id="entpTel" name="entpTel" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>FAX</th>
	    <td>
	    	<input type="text" id="entpFax" name="entpFax" class="wd100p"/>
	    </td>
	    <th>영업허가_신고번호</th>
	    <td>
	    	<input type="text" id="entpRegNo" name="entpRegNo" class="wd100p"/>
	    </td>
	    <th>사용여부</th>
	    <td>
			<select id="useYn" name="useYn" class="wd100p">
	    		<option name = "useYn" id = "useYn" value = "Y">사용</option>
	    		<option name = "useYn" id = "useYn" value = "N">사용안함</option>
			</select>
		</td>
	    </tr>
		</table>
		</form>
		<article class="subConStit">
		<div class="tbBtnBox">
			<button type="submit" id="sm07BtnSave" class="tbBtn">저장</button>
		</div>
		</article>
	</div>
</div>
