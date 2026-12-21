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

	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));

	initGrid();
	initGrid02();
    btnEvent();
    initFile();

  //진행상태
    var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"L33"});
    jsonComboForm("state", "L33001", null,"SearchForm", stateLst);
    $('#im05BtnSearch').click();
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
					{ dataField : "intmMngNo", headerText : "장비관리번호", width : 100},
	            	{ dataField : "intmNm", headerText : "장비명", width : 200 },
	            	{ dataField : "chngId", headerText : "승인요청자", width : 100 },
	            	{ dataField : "chngDate", headerText : "승인요청일", width : 140 },
	            	{ dataField : "chckDt", headerText : "중간점검일자"},
	            	{ dataField : "chckNextDt", headerText : "예정일자"},
	            	{ dataField : "skilId", headerText : "기술책임자"},
	            	{ dataField : "skilCnfmDate", headerText : "승인일"},
	            	{ dataField : "intmIdx", headerText : "장비id",visible : false},
	            	{ dataField : "chckSeq", headerText : "중간점검id",visible : false},
	            	{ dataField : "fileId", headerText : "파일id",visible : false},
	            	{ dataField : "state", headerText : "진행상태",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "L33001") {
	            				return "요청";
	            			} else if(value == "L33002") {
	            				return "확인";
	            			}
	            			return value;
	            		}}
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

		var chckSeq = saveForm.chckSeq.value;
    	fn_search_grid_data("im/chckRstSelect.lims", "#grid_wrap02",{chckSeq:chckSeq});

    	FileObj.reset();
    	    initFile();
    });

  //엔터조회 이벤트
	fn_Enter_Search("SearchForm", "im05BtnSearch");

}

function initGrid02(){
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
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		editable : false,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

}

function btnEvent(){
    //조회
    $('#im05BtnSearch').click(function() {
    	//fn_search_grid("im/chckApprSelect.lims","SearchForm", "#grid_wrap");
    	var data = $("#SearchForm").serializeFormJSON();
    	fn_search_grid_data("/im/chckApprSelect.lims", "#grid_wrap", data);
    });

    //승인
    $('#im05BtnAppr').click(function() {
    	if(saveForm.intmIdx.value==""){
    		alert("장비를 선택해주세요.");
    		return;
    	}
    	var data = $("#saveForm").serializeFormJSON();
    	//var saveType = fnAjaxAction("im/skilChckApprSave.lims", data);
    	var saveType = fnAjaxAction2("im/skilChckApprSave.lims", JSON.stringify(data), 'POST');
    	if(saveType > 0){
    		alert('승인이 완료되었습니다.');
		}
    	$('#im05BtnSearch').click();
    	AUIGrid.setGridData("#grid_wrap02",[]);
    	FileObj.reset();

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

	<h6>장비중간점검 결재목록</h6>

	<div class="tbBtnBox">
		<button id="im05BtnSearch" class="tbBtn">조회</button>
		<button id="im05BtnAppr" class="tbBtn">승인</button>
	</div>

	</article>
	<form id="SearchForm" name="SearchForm">
	<input type="hidden" id="createId" name="createId" value="${session.userId}" />
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd12p">장비관리번호</th>
	    <td>
	    	<input type="text" id="intmMngNo" name="intmMngNo" class="wd100p"/>
	    </td>
	     <th class="wd12p">장비명</th>
	    <td colspan="3">
	    	<input type="text" id="intmNm" name="intmNm" class="wd100p"/>
	    </td>
	  	</tr>
	  	<tr>
	    <th>기술책임자</th>
	    <td>
	    	<input type="text" id="skilId" name="skilId" class="wd100p"/>
	    </td>
	    <th>승인 요청일</th>
	    <td>
	    	<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	    </td>
	    <th class="wd10p">진행상태</th>
	    <td>
	    	<select id="state" name="state" class="wd100p"> </select>
	    </td>

	    </tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<article class="subConStit">
		<h6>장비 중간점검 결과</h6>
		</article>
		<div id="grid_wrap02" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<form id="saveForm">
		<input type="hidden" id="fileId" name="fileId">
		<input type="hidden" id="fileSe" name="fileSe" value="IM05">
		<input type="hidden" id="intmIdx" name="intmIdx" />
		<input type="hidden" id="chckSeq" name="chckSeq" />
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<table class="tb02 mgT5">
		<tr>

	    <th>첨부파일</th>
			<td >
			<div id="fileManageDiv">
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>

			</div>
			</td>
	    </tr>

		</table>
		</form>
	</div>
</div>
