<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
var smsButtonClickflag = false;
$(document).ready(function() {
	//의뢰일자 셋팅
	fnDatePickerImg("reqDt");
	$('#reqDt').val(fnGetToday(0,0));

	fnDatePickerImg("reqDtDl");
	$('#reqDtDl').val(fnGetToday(0,0));

	//유형 콤보셋팅 (식약처 기준)

	//구분 콤보셋팅
	var reqSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P25"});
	jsonComboForm("reqSe", "${lm01VO.reqSe}", null,"saveForm", reqSeLst);

	//버튼 이벤트
	im0101IbtnEvent();

	//제품 그리드 버튼 이벤트
	btnEvent();

	// 제품 그리드 초기화
	initProductGrid();

});

function lm0101ISave () {
	var data = $("#saveForm").serializeFormJSON();
	var addedRowItems = AUIGrid.getAddedRowItems("#grid_product");
	if(addedRowItems.length > 0){
		data.addGridList = addedRowItems;
	}
	data.reqState = 'P17001';

	let msg = "저장하시겠습니까?";
	//SMS 정보
	data.cm06VO = smsInfoSaveData();
	console.log(data.cm06VO);
	if(data.cm06VO.saveType == "noVali"){
		return;
	}
	if(data.cm06VO.saveType != "noData"){
		msg = "·SMS 수신 사원들이 선택되었습니다.\n" + msg;
	}

	if(!confirm(msg))
		return;
// 	if(gridData.length > 0){
// 		gridData.forEach(function(element, index){
// 			addGridList.push(Object.assign(gridData[index], formData));
// 		});
// 		data.addGridList = addGridList;
// 	}

	if(!fnIsEmpty(data))  {
		var chckCol = ["produtNm"];
		if(gridValidationCheck("#grid_product", chckCol))
			return;
	}


	//진행상태:등록_의뢰
 	//	alert("33::"+JSON.stringify(data)); fnAjaxAction("lm/insertLabelReq.hdwp",data);	vrtlReqSave
	var saveType = fnAjaxAction2("lm/insertLabelReq.hdwp", JSON.stringify(data), 'POST');
	if(saveType > 0) {
		alert('저장이 완료되었습니다.');
		$('#lm0101IBtn02').click();
	}
}

//그리드 초기세팅
function initProductGrid(){
	//자사 유형 찾기 팝업
	var prdlstCdPopFuc = function(rowIndex, columnIndex, value, item) {
		prdLstPop(rowIndex);
	}

	//파일첨부
	var filePopFuc = function(rowIndex, columnIndex, value, item) {
		var fileId = value == 0 ? "" : value;
		var returnVal = gfncShowWindow("lm/pop/lm0101FP.hdwp?fileId="+fileId,"파일첨부",750,410,null,item);
	}

	//칼럼 레이아웃 작성
	var productInfoColLayout = [
		{ dataField : "produtNm", headerText : "제품명",  width : 200, style : "tbLft"},
		{ dataField : "entpNm", headerText : "업체명", width : 140,  style : "tbLft"},
		{ dataField : "reqPrdlstCd", headerText : "식품유형코드", width : 140, visible : false},
		{ dataField : "reqPrdlstNm", headerText : '식품유형<span class="search-icon-header"></span>', width : 140, editable: false,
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
      				filePopFuc(rowIndex, columnIndex, value, item);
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
		{ dataField : "productNote", headerText : "비고", style : "tbLft"}
	];
	 // 실제로 #grid_wrap 에 그리드 생성
    var productInfoGirdID = AUIGrid.create("#grid_product", productInfoColLayout, {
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

    AUIGrid.bind(productInfoGirdID, "headerClick", function(event){
		if(event.dataField === "reqPrdlstNm"){
			if(AUIGrid.getCheckedRowItems(productInfoGirdID) == 0)
				alert('일괄 반영할 제품 행을 체크하세요.');
			else
				prdLstPop("ALL");

			return false;
		}
	});
/*
    AUIGrid.bind("#grid_product", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
    });

    AUIGrid.bind("#grid_product", "cellClick", function( event ) {
 		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
	    fn_search_grid_data("ra/selectListItmRst2.hdwp", "#grid_wrap03" , {reqNo:items.reqNo, smpNo:items.smpNo});
 	});
*/
}

function btnEvent(){
  	//제품복사
	$('#productCpyBtn').click(function(){
		var check =  AUIGrid.getCheckedRowItems("#grid_product");
		var data = [];
		var rowCnt = product.value;
		var selectedItems = AUIGrid.getCheckedRowItems("#grid_product");
    	if(selectedItems <= 0){
    		alert('복사할 제품을 선택하세요.');
    	}else{
    		for(var i=0; i<rowCnt; i++) {
    			var rowItem = check[0].item;
    			rowItem.produtNm = selectedItems[0].item.produtNm;
    			rowItem.reqPrdlstNm = selectedItems[0].item.reqPrdlstNm;
    	   		data.push(rowItem);
        	}
    	}
		AUIGrid.addRow("#grid_product", data, 'last');
	});
	//제품삭제
	$('#productDelBtn').click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_product");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}
		AUIGrid.removeCheckedRows("#grid_product");
	});

	//제품추가
	$('#productAddBtn').click(function(){
		var data = [];
		var rowCnt = product.value;
			for(var i=0; i<rowCnt; i++) {
				data.push({
					"produtNm" : "",
					"reqPrdlstNm" : " ",
					"reqPrdlstCd" : " ",
					"fileId" : "",
					"fileIdChk" : "",
					"productNote" : ""
				});
			}
		AUIGrid.addRow("#grid_product", data, 'last');
	});

  	$('#smsBtn').click(function(){
  		smsButtonClickflag = true;
  		fnpopSet([3], "lm0101IDiv", "saveForm", 'edit', 1);
  	});

	//저장
    $('#ra02BtnSave').click(function() {

    	if(formValidationCheck("saveForm")){
    		return;
    	}
    });


}

function im0101IbtnEvent () {
	//저장
	$('#lm0101IBtn01').click(function(){

		if(smsButtonClickflag == false){
	  		fnpopSet([3], "lm0101IDiv", "saveForm", 'edit', 1);
		}


		var selectedApprList = AUIGrid.getGridData("#grid_product");
    	if(selectedApprList.length < 1) {
    		alert("제품이 등록되지 않았습니다.");
    		return;
    	}

		if(formValidationCheck("saveForm")){
			return;
		}

		lm0101ISave();
	});



	//목록
	$('#lm0101IBtn02').click(function(){
		fnViewPage('lm/lm0101S.hdwp', 'contents', {saveType:'saveSearch'});
	});



/* 	//유형찾기
 	$('#lm0101IBtn03').click(function(){
 		var returnVal = gfncShowWindow("lm/lm0101P.hdwp","자사유형관리",1300,450,null,"saveForm");
 	});
*/

}

function prdLstPop (rowIndex) {
	var returnVal = gfncShowWindow("/lm/lm0101P.hdwp?etc="+rowIndex,"자사유형관리",1300,450,null,"saveForm");
}

// //폼 <- 식약처 유형 팝업 리턴
// function popLm01Reteun(returnVal) {
// 	$('#reqPrdlstNm').val(returnVal.prdlstNm);
// 	$('#reqPrdlstCd').val(returnVal.prdlstCd);
// }
// //폼 <- 식약처 유형 팝업 리턴
// function popLm01Reteun_s(returnVal) {
// 	$('#reqPrdlstNm').val(returnVal.prdlstNm);
// 	$('#reqPrdlstCd').val(returnVal.prdlstCd);
// }

// 그리드 <- 첨부파일 팝업에서 호출 하는 함수
function getReturnValue (returnValue) {
	//alert(JSON.stringify(returnValue));
	AUIGrid.updateRow("#grid_product", returnValue, "selectedIndex");
}

// 그리드 <- 식품유형 팝업에서 호출 하는 함수
function popLm01Reteun(returnVal) {
	var gId = "#grid_product";
	var rData = {
			reqPrdlstNm : returnVal.prdlstNm,
			reqPrdlstCd : returnVal.prdlstCd
	};
	if(!fnIsEmpty($.trim(returnVal.etc)) && returnVal.etc === "ALL") {
		var item = AUIGrid.getCheckedRowItems(gId);
		for(var i in item)
			AUIGrid.updateRow(gId, rData, item[i].rowIndex);
		AUIGrid.setAllCheckedRows(gId, false);
	} else
		AUIGrid.updateRow(gId, rData, "selectedIndex");
}

// 그리드 <- 제품 그리드 유형 팝업반영(식약처 식품유형)
function popLm01Reteun_s(returnVal){
	var gId = "#grid_product";
	var rData = {
			reqPrdlstNm : returnVal.prdlstNm,
			reqPrdlstCd : returnVal.prdlstCd
			};
	if(!fnIsEmpty($.trim(returnVal.etc)) && returnVal.etc === "ALL") {
		var item = AUIGrid.getCheckedRowItems(gId);
		for(var i in item)
			AUIGrid.updateRow(gId, rData, item[i].rowIndex);
		AUIGrid.setAllCheckedRows(gId, false);
	} else
		AUIGrid.updateRow(gId, rData, "selectedIndex");
}


</script>
<div id="lm0101IDiv">
<article class="subConStit">
<h6>표시사항검토의뢰</h6>
</article>
<form id="saveForm">
	<!-- key -->
<!-- 	<input type="hidden" id="fileId" name="fileId" /> -->
	<input type="hidden" id="smsId" name="smsId" value="${lm01VO.smsId}"/>
	<input type="hidden" id="labelReqIdx" name="labelReqIdx"/>
	<table class="tb02 mgT5 mgB5">
		<tr>
		    <th class="wd10p ensTh">의뢰일자</th>
		    <td>
		    <div id="dateBox" class="dateBox"><input type="text" id="reqDt" name="reqDt" class="wd120 inputCheck" readonly="readonly"/></div>
		    </td>
		    <th class="wd10p ensTh">의뢰부서</th>
		    <td>
		    <input type="hidden" id="reqDeptCd" name="reqDeptCd" value="${session.deptCd}"/>
		    <input type="text" id="reqDeptNm" name="reqDeptNm" class="inputCheck wd150" readonly="readonly" value="${session.deptNm}"/>
		    </td>
		    <th class="wd10p ensTh">의뢰자</th>
		    <td>
		    <input type="hidden" id="reqUserId" name="reqUserId" value="${session.userId}"/>
		    <input type="text" id="reqUserNm" name="reqUserNm" class="inputCheck wd150" readonly="readonly" value="${session.userNm}"/>
		    </td>
	    </tr>
	    <tr>
	    	<th class="wd10p">구분</th>
	    	<td>
	    	<select id="reqSe" name="reqSe" class="inputCheck wd150"></select>
	    	</td>
	    	<th class="wd10p">검토기한</th>
		    <td>
		    <div id="dateBox" class="dateBox"><input type="text" id="reqDtDl" name="reqDtDl"></div>
		    </td>
		    <th class="wd10p">검토구분</th>
		    <td>
		    		<input type="radio" id="reviewY" name="reviewYn"  value="Y" checked>신규
		    		<input type="radio" id="reviewN" name="reviewYn"  value="N">재검토
		    </td>
	    </tr>
	</table>
</form>
<article class="subConStit">
	<h6>표시사항정보</h6>
	<span style="margin-left: 20px; font-size:11px; font-weight: bolder;"><span style="font-size:13px; color:red;">*</span> 여러개의 품목 등록 시, 각 제품별로 첨부파일 업로드 부탁드립니다. </span>
	<div class="tbBtnBox">
		<input type="text" id="product" name="product" class="wd50" value = "1"/>개
		<button id="productCpyBtn" class="tbBtn mgL5">제품복사</button>
		<button id="productAddBtn" class="tbBtn">제품추가</button>
		<button id="productDelBtn" class="tbBtn">제품삭제</button>
	</div>
</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_product" class="gridResize sub_blue_01 w100p"></div>
</div>

<!-- SMS페이지 펼침 -->
<article id="smsArtice">
	<div class="w100p" style="margin-top: 10px;">
<div id="smsBtn" class="alertBtn">문자발송</div>
<form id="smsForm" onsubmit="return false;">
				<input type="hidden" id="smsSe" name="smsSe" value="IM01"/>
				<input type="hidden" id="smsId" name="smsId"/>
			</form>
		</div>
		<div id="smsDiv"></div>
</article>
<article class="subConStit">
	<div class="tbBtnBox">
		<div id="lm0101Ibtn">
			<button type="submit" id="lm0101IBtn01" class="tbBtn">저장</button>
			<button type="submit" id="lm0101IBtn02" class="tbBtn">목록</button>
		</div>
	</div>
</article>