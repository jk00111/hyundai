<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {

	var spclCmtDefault = "시험결과에 적합성 진술을 요청하는 경우, 적합성 진술 범위와 의사 결정 규칙에 대해 의견 작성 부탁드립니다. \n별도 의사결정규칙을 제시하지 않은 경우 연구소에서 의사결정규칙을 협의하여 결정하도록 하겠습니다. ";


//$('#saveForm').find('#spclCmt').val(spclCmtDefault);

	$('#searchForm').find('#reqDeptCd').prop('readonly', true);
	$('#searchForm').find('#reqUserId').prop('readonly', true);
	$('#saveForm').find('#reqDeptNm').prop('readonly', true);
	$('#saveForm').find('#userNm').prop('readonly', true);
	//연구소만 확정버튼 활성화
	var labSeYn = '${session.labSeYn}';
	if("Y" != labSeYn){
		ra02BtnReq.style.display = "none"
	}else{
		$('#searchForm').find('#reqDeptCd').prop('readonly', false);
		$('#searchForm').find('#reqUserId').prop('readonly', false);
		$('#searchForm').find('#reqDeptCd').val("");
		$('#searchForm').find('#reqUserId').val("");
	}

	initGrid();
	initGrid02();
	initGrid03();
	btnEvent();
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	fnDatePickerImg("reqDt");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(-1,0));
	$('#reqDt').val(fnGetToday(0,0));

	var vrtlStateLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P29"});
	jsonComboForm("vrtlState", "NULL", null,"searchForm", vrtlStateLst);
	$('#ra02Btn01').click();
	ra02BtnDelete.style.display = "none"

});

// 그리드 초기세팅
function initGrid(){
	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "vrtlReqIdx", headerText : "vrtlReqIdx" , width : 100, visible : false},
		{ dataField : "reqUserId", headerText : "reqUserId" , width : 140, visible : false},
		{ dataField : "reqNo", headerText : "의뢰번호" , width : 120},
		{ dataField : "reqTitle", headerText : "제목", style:"tbLft"},
		{ dataField : "reqDt", headerText : "등록일", width : 120},
		{ dataField : "reqDeptNm", headerText : "의뢰부서", width : 160, style : "tbLft"},
		{ dataField : "userNm", headerText : "의뢰담당자", width : 100},
		{ dataField : "entpNm", headerText : "업체명", width : 140, style : "tbLft"},
		{ dataField : "vrtlState", headerText : "진행상태", width : 100,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "P29001")
    				return "업체가접수";
    			else if(value == "P29002")
    				return "담당가접수";
    			else if(value == "P29003")
    				return "가접수삭제";
    			else if(value == "P29004")
    				return "시험의뢰";
    			return value;
    		}
		}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

    AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {

		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0)
			return;

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("saveForm", rowInfo.item);


		var selectedItems = event.selectedItems;
		var rowInfo = selectedItems[0];
		fn_search_grid_data("ra/sampleGridList.hdwp", "#grid_wrap02", $('#saveForm').serializeFormJSON());
		AUIGrid.setGridData("#grid_wrap03",[]);
		if(saveForm.reqNo.value ==""){
			ra02BtnModify.style.display ='';
			ra02BtnSave.style.display ='none';
			ra02BtnDelete.style.display ='';
		} else if(saveForm.reqNo.value !="") {
			ra02BtnModify.style.display ='none';
			ra02BtnSave.style.display ='none';
			ra02BtnDelete.style.display ='none';
		};
    });
}
function prdLstPop (rowIndex) {
	var returnVal = gfncShowWindow("/lm/lm0101P.hdwp?etc="+rowIndex,"자사유형관리",1300,450,null,"saveForm");
}
//시료유형 반영
function popLm01Reteun(returnVal) {
	var gId = "#grid_wrap02";
	var rData = {prdlstNm:returnVal.prdlstNm, prdlstCd:returnVal.prdlstCd};

	if(!fnIsEmpty($.trim(returnVal.etc)) && returnVal.etc === "ALL") {
		var item = AUIGrid.getCheckedRowItems(gId);
		for(var i in item)
			AUIGrid.updateRow(gId, rData, item[i].rowIndex);
		AUIGrid.setAllCheckedRows(gId, false);
	} else
		AUIGrid.updateRow(gId, rData, "selectedIndex");
}

//시료 그리드 유형 팝업반영(식약처 식품유형)
function popLm01Reteun_s(returnVal){
	var gId = "#grid_wrap02";
	var rData = {prdlstNm:returnVal.prdlstNm, prdlstCd:returnVal.prdlstCd};

	if(!fnIsEmpty($.trim(returnVal.etc)) && returnVal.etc === "ALL") {
		var item = AUIGrid.getCheckedRowItems(gId);
		for(var i in item)
			AUIGrid.updateRow(gId, rData, item[i].rowIndex);
		AUIGrid.setAllCheckedRows(gId, false);
	} else
		AUIGrid.updateRow(gId, rData, "selectedIndex");
}

//그리드 초기세팅
function initGrid02(){
	//자사 유형 펑션
	var prdlstCdPopFuc = function(rowIndex, columnIndex, value, item) {
		prdLstPop(rowIndex);
	}
	//파일첨부
	var filePopFuc = function(rowIndex, columnIndex, value, item) {
		var fileId = saveForm.fileId.value==0?"":saveForm.fileId.value;
		var returnVal = gfncShowWindow("ra/ra0201P.hdwp?fileId="+fileId,"파일첨부",750,410,null,"saveForm");
	}

	//칼럼 레이아웃 작성
	var columnLayout02 = [
		{ dataField : "vrtlReqSampleSeq", headerText : "시료번호", width : 140, visible : false},
		{ dataField : "vrtlReqIdx", headerText : "vrtlReqIdx", visible : false},
		{ dataField : "sampleNm", headerText : "시료명",  width : 300, style : "tbLft"},
		{ dataField : "prdlstCd", headerText : "시료유형코드", width : 140, visible : false},
		{ dataField : "prdlstNm", headerText : '시료유형<span class="search-icon-header"></span>', width : 140, editable: false,
        	renderer : {
        		type : "IconRenderer",
    			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
    			iconHeight : 16,
    			iconPosition : "aisle",
    			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
    				"default" : "../../../images/search.png" // default
    			},
    			onclick :prdlstCdPopFuc
        	}
        } , //자사유형명
		{ dataField : "sampleQy", headerText : "시료량(g)", width : 100
        	, dataType : "numeric"
        	, editRenderer : {type : "InputEditRenderer",onlyNumeric : true}

		},
		{ dataField : "packDt", headerText : "제조일/포장일", width : 140
			, dataType : "date"
			, formatString : "yyyy-mm-dd"
			, editRenderer : calendarRenderer
		},
		{ dataField : "shlifeDt", headerText : "소비기한", width : 140, dataType : "date"
			, formatString : "yyyy-mm-dd"
			, editRenderer : calendarRenderer
		},
		{ dataField : "fileId", headerText : "첨부파일", width : 70,
        	renderer : {
      			type : "IconRenderer",
      			iconWidth : 16,
      			iconHeight : 16,
      			iconPosition : "aisleRight",
      			iconTableRef :  {
      				"default" : "../../../images/add_file.png"
      			},
      			onclick : function(rowIndex, columnIndex, value, item) {
      				filePopFuc();
      			}
        	},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(fnIsEmpty(item.fileIdChk) || item.fileIdChk == 0) {
    				return "N";
    			}
    			return "Y";
    		}
    	},
    	{ dataField : "fileIdChk", headerText : "첨부파일유무", visible : false},
    	{ dataField : "wisCd", headerText : "WIS코드"},
		{ dataField : "sampleRm", headerText : "비고", style : "tbLft"}
	];
	 // 실제로 #grid_wrap 에 그리드 생성
    var myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		showAutoNoDataMessage : false,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

    AUIGrid.bind(myGridID02, "headerClick", function(event){
		if(event.dataField === "prdlstNm"){
			if(AUIGrid.getCheckedRowItems(myGridID02) == 0)
				alert('일괄 반영할 시료 행을 체크하세요.');
			else
				prdLstPop("ALL");

			return false;
		}
	});

    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
    });

    AUIGrid.bind("#grid_wrap02", "cellClick", function( event ) {
 		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
	    fn_search_grid_data("ra/selectListItmRst2.hdwp", "#grid_wrap03" , {reqNo:items.reqNo, smpNo:items.smpNo});
 	});
}

function initGrid03(codeList){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "reqNo",         headerText : "의뢰번호", editable:false, visible : false} ,
		{ dataField : "smpNo",         headerText : "시료번호", editable:false, visible : false} ,
		{ dataField : "itmSeq",        headerText : "항목순번", editable:false, visible : false} ,
		{ dataField : "repsItmCd",     headerText : "대표시험항목코드", visible : false} ,
		{ dataField : "repsItmNm",     headerText : "항목명", editable:false, style : "tbLft"} , //대표시험항목명
		{ dataField : "dtlItmYn",      headerText : "상세시험험항목존재여부YN_N없음", visible : false} ,
		{ dataField : "itmCd",         headerText : "시험항목코드" , visible : false} ,
		{ dataField : "itmNm",         headerText : "세부항목", editable:false, style : "tbLft"} , //시험항목명
		{ dataField : "labCd",         headerText : "시험분야", editable:false	, style : "tbLft"},
		{ dataField : "rstId",         headerText : "담당자", visible : false} , //결과등록자ID
		{ dataField : "rstNm",         headerText : "담당자", editable:false},
		{ dataField : "testMthIdx",    headerText : "시험방법", style : "tbLft"}  //실험방법IDX
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

}

function btnEvent(){
    //조회
    $('#ra02Btn01').click(function() {
    	searchGrid(myGridID);
    });
  	//시료복사
	$('#ra02Btn02').click(function(){
		var check =  AUIGrid.getCheckedRowItems("#grid_wrap02");
		var data = [];
		var rowCnt = sample.value;
		var selectedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");
    	if(selectedItems <= 0){
    		alert('복사할 시료를 선택하세요.');
    	}else{
    		for(var i=0; i<rowCnt; i++) {
    			var rowItem = check[0].item;
    			rowItem.sampleNm = selectedItems[0].item.sampleNm;
    			rowItem.prdlstNm = selectedItems[0].item.prdlstNm;
    			rowItem.sampleQy = selectedItems[0].item.sampleQy;
    			rowItem.shlifeDt = selectedItems[0].item.shlifeDt;
    			rowItem.packDt = selectedItems[0].item.packDt;
    			rowItem.sampleRm = selectedItems[0].item.sampleRm;
    			rowItem.wisCd = selectedItems[0].item.wisCd;
    	   		data.push(rowItem);
        	}
    	}
		AUIGrid.addRow("#grid_wrap02", data, 'last');
	});
	//시료삭제
	$('#ra02Btn04').click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}
		AUIGrid.removeCheckedRows("#grid_wrap02");
	});

	//시료추가
	$('#ra02Btn03').click(function(){
		var data = [];
		var rowCnt = sample.value;
			for(var i=0; i<rowCnt; i++) {
				data.push({
					"vrtlReqSampleSeq" : "",
					"sampleNm" : "",
					"prdlstNm" : " ",
					"sampleQy" : "",
					"shlifeDt" : "",
					"packDt" : "",
					"sampleRm" : "",
					"fileId" : "",
					"fileIdChk" : "",
					"wisCd" : ""
				});
			}
		AUIGrid.addRow("#grid_wrap02", data, 'last');
	});

	//저장
    $('#ra02BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
		var selectedApprList = AUIGrid.getGridData("#grid_wrap02");
    	if(selectedApprList.length < 1) {
    		alert("시료가 등록되지 않았습니다.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
     		var data = {};
     		var data = $("#saveForm").serializeFormJSON();
     		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems.length > 0)
     			data.addGridData = addedRowItems;
			if(editedRowItems.length > 0)
				data.updateGridData = editedRowItems;
			if(removedRowItems.length > 0)
				data.delGridData = removedRowItems;

     			if(!fnIsEmpty(data))  {
     				var chckCol = ["sampleNm"];
     				if(gridValidationCheck("#grid_wrap02", chckCol))
     					return;
     			}
     	//	alert("33::"+JSON.stringify(data));
    		var saveType = fnAjaxAction2("ra/vrtlReqSave.hdwp",JSON.stringify(data),'POST');
        	if(saveType == 1)
       			alert('저장이 완료되었습니다.');
        	$('#ra02BtnAdd').click();
        	$('#ra02Btn01').click();
        	ra02BtnModify.style.display ='none';
    		}
    });

  //수정
    $('#ra02BtnModify').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{

     		var data = {};
     		var data = $("#saveForm").serializeFormJSON();
     		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap02");
     		var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap02");
     		var removedRowItems = AUIGrid.getRemovedItems("#grid_wrap02");

     		if(addedRowItems.length > 0)
     			data.addGridDataInsert = addedRowItems;
			if(editedRowItems.length > 0)
				data.updateGridData = editedRowItems;
			if(removedRowItems.length > 0)
				data.delGridData = removedRowItems;

     			if(!fnIsEmpty(data))  {
     				var chckCol = ["sampleNm"];
     				if(gridValidationCheck("#grid_wrap02", chckCol))
     					return;
     			}
    		var saveType = fnAjaxAction2("ra/vrtlReqModify.hdwp",JSON.stringify(data),'POST');
        	if(saveType == 1)
        	//	alert(JSON.stringify(data));
       			alert('저장이 완료되었습니다.');
        	$('#ra02BtnAdd').click();
        	$('#ra02Btn01').click();
        	ra02BtnModify.style.display ='none';
    		}
    });

  //의뢰목록삭제
    $('#ra02BtnDelete').click(function() {
    	if(!confirm("삭제하시겠습니까?"))
    		return;
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
     		var data = $("#saveForm").serializeFormJSON();

    		var saveType = fnAjaxAction2("ra/vrtlReqDelete.hdwp",JSON.stringify(data),'POST');
        	if(saveType == 1)
       			alert('삭제가 완료되었습니다.');
        	$('#ra02BtnAdd').click();
        	$('#ra02Btn01').click();
        	ra02BtnModify.style.display ='none';
    		}
    });
  //시험의뢰
	 $('#ra02BtnReq').click(function() {
		 if(!confirm("시험의뢰 하시겠습니까?"))
	    		return;
			var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
	    	if(selectedItems <= 0){
	    		alert('가접수를 선택하세요.');
	    		return;
	    	}
	    	if(saveForm.reqNo.value !=""){
	    		alert('이미 시험의뢰된 가접수 입니다.');
	    		return;
	    	};
	    	if(saveForm.vrtlState.value =="P29003"){
	    		alert('가접수 삭제된 건 입니다.');
	    		return;
	    	};
	    	if(formValidationCheck("saveForm")){
	    		return;
	    	}else{
	     		var data = {};
	     		var data = $("#saveForm").serializeFormJSON();

	     			data.addGridData = AUIGrid.getGridData("#grid_wrap02");

	    		var reqNo = fnAjaxAction2("ra/vrtlReqSaveSampleReal.hdwp",JSON.stringify(data),'POST');

	        	if(reqNo != "")
	       			alert('시험의뢰가 완료되었습니다.\n 시험의뢰번호: '+ reqNo);



	        	//의뢰번호 업데이트
	        	saveForm.reqNo.value = reqNo;
	        	var data = $("#saveForm").serializeFormJSON();
	        	var saveType = fnAjaxAction2("ra/reqNoSave.hdwp",JSON.stringify(data),'POST');

	        	$('#ra02BtnAdd').click();
	        	$('#ra02Btn01').click();
	        	ra02BtnModify.style.display ='none';
	    		}
	 });
  //조회
	$('#ra02Btn01').click(function(){
		searchGrid(myGridID);
	});

	//추가
	$('#ra02BtnAdd').click(function(){
		$('#saveForm')[0].reset();
		$('#searchForm')[0].reset();
		$('#datepicker1').val(fnGetToday(1,0));
		$('#datepicker2').val(fnGetToday(0,0));
		$('#reqDt').val(fnGetToday(0,0));

		var spclCmtDefault = "적합성진술이 포함될 경우, 적합성 진술범위와 의사결정 규칙에 대해 의견 작성 부탁드립니다. \n"
	        + "의견이 없을 경우, 적합성 진술 및 의사결정이 요구되지 않은 것으로 간주합니다. \n";

		$('#saveForm').find('#spclCmt').val(spclCmtDefault);

		AUIGrid.setGridData("#grid_wrap02",[]);
		ra02BtnModify.style.display ='none';
		ra02BtnSave.style.display ='';
		ra02BtnDelete.style.display ='none';
		$('html,body').animate({scrollTop:'630'},500);
		$('#saveForm').find('#reqUserId').val('${session.userId}')
	});
}

// Ajax 요청을 합니다.ssh
function searchGrid(grid) {
	fn_search_grid("ra/avVrtlReqSelect.hdwp", "searchForm", grid);
};

function getReturnValue (returnValue) {
	//alert(JSON.stringify(returnValue));
	AUIGrid.updateRow("#grid_wrap02", returnValue, "selectedIndex");
}

</script>
<div id="ra0201IDiv">
<article class="subConStit">

<h6>분석의뢰 등록</h6>

<div class="tbBtnBox">
	<button id="ra02Btn01" class="tbBtn">조회</button>
	<button id="ra02BtnAdd" class="tbBtn">신규의뢰등록</button>
	<button id="ra02BtnReq" class="tbBtn">분석의뢰확정</button>
</div>

</article>
<form id="searchForm">

<table class="tb02 mgT5 mgB5">
	<tr>
	<th class="wd9p">제목</th>
    <td>
    	<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
    </td>
    <th class="wd10p">업체명</th>
    <td colspan="3">
    	<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
    </td>
    </tr>
    <tr>
    <th class="wd7p">의뢰번호</th>
    <td>
    	<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
    </td>

    <th class="wd6p">등록일</th>
    <td>
		 <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     <span class="mgL5 mgR5"> ~ </span>
	     <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
    </td>
    <th class="wd8p">진행상태</th>
    <td>
    	<select id="vrtlState" name="vrtlState" class="wd100p"></select>
    </td>
  	</tr>
  	<tr>
    <th class="wd7p">의뢰부서</th>
    <td>
    	<input type="text" id="reqDeptCd" name="reqDeptCd" class="wd100p" value="${session.deptNm}"/>
    </td>
    <th class="wd7p">의뢰담당자</th>
    <td colspan="3">
    	<input type="text" id="reqUserId" name="reqUserId" class="wd50p" value = "${session.userNm}"/>
    </td>


</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize sub_blue_01 w100p"></div>
</div>

<article class="subConStit">
<h6>의뢰정보</h6>
</article>

<form id="saveForm">
<input type="hidden" id="reqNo" name="reqNo" />
<input type="hidden" id="fileId" name="fileId" />
<input type="hidden" id=vrtlReqIdx name="vrtlReqIdx" />
<input type="hidden" id="reqDeptCd" name="reqDeptCd" value="${session.deptCd}" />
<input type="hidden" id="sessionId" name="sessionId" value="${session.userId}" />
<input type="hidden" id="vrtlState" name="vrtlState"  />
<table class="tb02 mgT15 mgB5">
	<tr>
     <th class="ensTh wd10p">제목</th>
    <td colspan="3">
    	<input type="text" id="reqTitle" name="reqTitle" class="wd100p inputCheck"/>
    </td>
    <th class="wd11p">의뢰부서</th>
    <td colspan="3">
    	<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd60p" value="${session.deptNm}"/>
    	<input type="text" id="userNm" name="userNm" class="wd30p" value = "${session.userNm}"/>
    	<input type="hidden" id="reqUserId" name="reqUserId" class="wd50" value = "${session.userId}"/>

    </td>
    <tr>
    <th class="wd10p">업체명</th>
    <td>
    	<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
    </td>
    <th class="wd10p">담당자명</th>
    <td>
    	<input type="text" id="entpChrg" name="entpChrg" class="wd100p"/>
    </td>
    <th class="wd10p">연락처</th>
    <td>
    	<input type="text" id="entpChrgTel" name="entpChrgTel" class="wd100p"/>
    </td>
    <th class="wd10p">등록일자</th>
    <td>
		 <div class="dateBox dateBox1"><input type="text" id="reqDt" name="reqDt"/></div>
    </td>
    <tr>
    <th class="wd10p">대표자명</th>
    <td>
    	<input type="text" id="entpCeo" name="entpCeo" class="wd100p"/>
    </td>
    <th class="wd10p">업체전화번호</th>
    <td>
    	<input type="text" id="entpTel" name="entpTel" class="wd100p"/>
    </td>
    <th class="wd10p">업체FAX</th>
    <td>
    	<input type="text" id="entpFax" name="entpFax" class="wd100p"/>
    </td>
    <th class="wd10p">영업신고번호</th>
    <td>
    	<input type="text" id="entpRegNo" name="entpRegNo" class="wd100p"/>
    </td>
    <tr>

    <th class="wd10p">업체소재지</th>
    <td colspan = "7">
    	<input type="text" id="entpAddr" name="entpAddr" class="wd100p"/>
    </td>
    <tr>
     <th class="wd10p">요청사항</th>
    <td colspan = "7">
    	<textarea rows="10" name="spclCmt" id="spclCmt" class="wd100p"></textarea>
    </td>
</table>
</form>
		1. 시험결과에 적합성 진술을 요청하는 경우, 적합성 진술범위와 의사결정규칙에 대해 의견 작성 부탁드립니다.<br>
		2. 별도 의사결정규칙을 제시하지 않는 경우, 연구소에서 의사결정규칙을 협의하여 결정하도록 하겠습니다.<br>
		3. '성적서 양식' 선택에서 kOLAS 성적서를 선택하지 않을시, 인정분야 및 범위 내에서 KS Q ISO/IEC 17025 및 인정기준에 따라 <br>
		     &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;성적서가 발급되지 않으며, 해당 성적서는 KOLAS 인정 및 KS Q ISO/IEC 17025와 관련된 효력이 발생 되지 않습니다.<br>
<article class="subConStit">
<h6>시료정보</h6>
<div class="tbBtnBox">
	<input type="text" id="sample" name="sample" class="wd50" value = "1"/>개
	<button id="ra02Btn02" class="tbBtn mgL5">시료복사</button>
	<button id="ra02Btn03" class="tbBtn">시료추가</button>
	<button id="ra02Btn04" class="tbBtn">시료삭제</button>
</div>

</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>

<article class="subConStit">
<div class="tbBtnBox">
	<button type="button" id="lm0101Abtn07" class="oneBtn">
		<span style="font-weight: bold; font-size: 20px">+</span>
	</button>
	<button type="button" id="lm0101Abtn08" class="oneBtn">
		<span style="font-weight: bold; font-size: 25px">-</span>
	</button>
	<button id="ra02BtnSave" class="tbBtn">의뢰 저장</button>
	<button id="ra02BtnModify" class="tbBtn" style="display:none">수정사항 저장</button>
	<button id="ra02BtnDelete" class="tbBtn">의뢰 삭제</button>
</div>
</article>


<article class="subConStit">
<h6>항목정보</h6>

</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다.. -->
<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>

	<span class="ftSz13">시험·검사결과에 대해 당연구소의 잘못인 경우 고객피해에 대해 손해배상책임을 집니다.<br>시료 반환이나 KOLAS성적서가 필요하신 경우 요청사항에 기재 바랍니다.
	<br>시험 항목 및 시험방법에 대해서 접수일 익일에 확인하실 수 있으며, 변경사항 발생 시 문의 바랍니다.<br>
	</span>

