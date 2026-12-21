<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	fnDatePickerImg("estDt");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
	$('#estDt').val(fnGetToday(0,0));
	initGrid();
	initGrid02();
	initGrid03();
    btnEvent();
    $('#ar07EstSearch').click();

});

// 그리드 초기세팅
function initGrid(){

	var columnLayout = [
					{ dataField : "estIdx", headerText : "estIdx", width : 140 , visible : false},
					{ dataField : "estNm", headerText : "견적서명", width : 140, style : "tbLft" },
					{ dataField : "estDt", headerText : "견적일자", width : 140 },
					{ dataField : "estChrgNm", headerText : "견적신청인", width : 100 },
	            	{ dataField : "entpNm", headerText : "업체명", style : "tbLft" },
	            	{ dataField : "entpChrgTel", headerText : "연락처", width : 140, style : "tbLft" },
	            	{ dataField : "entpChrg", headerText : "담당자", width : 100 },
	            	{ dataField : "entpAddr", headerText : "소재지", width : 140, style : "tbLft" },
	            	{ dataField : "entpCeo", headerText : "대표자명", width : 100 },
	            	{ dataField : "entpTel", headerText : "전화번호", width : 140, style : "tbLft" },
	            	{ dataField : "entpRegNo", headerText : "영업허가_신고번호", width : 140, style : "tbLft" },
	            	{ dataField : "entpFax", headerText : "FAX", width : 100, style : "tbLft" }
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
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

		if(saveForm.estIdx.value !=""){
    		ar07BtnSave.style.display = "none";
    		ar07BtnModify.style.display = "";
    		ar07BtnDelete.style.display = "";
    	};
    	if(saveForm.estIdx.value ==""){
    		ar07BtnSave.style.display = "";
    		ar07BtnModify.style.display = "none";
    		ar07BtnDelete.style.display = "none";
    	};
    	var estIdx = saveForm.estIdx.value;
//    	alert(estIdx);
    	fn_search_grid_data("ar/selectestItem.lims", "#grid_wrap02",{estIdx:estIdx});
    	fn_search_grid_data("ar/selectestFee.lims", "#grid_wrap03",{estIdx:estIdx});
//		fn_search_grid("ar/selectestItem.lims", "saveForm", "#grid_wrap02");
//		fn_search_grid("ar/selectestFee.lims", "saveForm", "#grid_wrap03");
		});

	fn_Enter_Search("SeachForm", "ar07EstSearch");


}

function initGrid02(){

	//칼럼 레이아웃 작성
	var columnLayout02 = [
		{ dataField : "estIdx", headerText : "견적번호", width : 140, visible : false},
		{ dataField : "estItemSeq", headerText : "견적항목번호", width : 140, visible : false},
		{ dataField : "repsItmNm", headerText : "견적항목명", editable : false, style : "tbLft"},
		{ dataField : "estItemQty", headerText : "수량", width : 140, dataType : "numeric",formatString : "#,##0"},
		{ dataField : "estItemCost", headerText : "단가(원)", width : 140, dataType : "numeric",formatString : "#,##0"},
		{ dataField : "estSum", headerText : "합계(원)", width : 140, dataType : "numeric",formatString : "#,##0",
			expFunction : function( rowIndex, columnIndex, item, dataField ) {

				return Number( item.estItemQty * item.estItemCost );
			}
		},
		{ dataField : "estItemEtc", headerText : "비고", style : "tbLft"},
		{ dataField : "repsItmCd", headerText : "repsItmCd", width : 140, visible : false}

	];

	// 푸터 설정
	var footerObject = [ {
		labelText : "",
		positionField : "#base"
	}, {
		labelText : "합계 : ",
		positionField : "repsItmNm"
	}, {
		dataField : "estItemQty",
		positionField : "estItemQty",
		operation : "SUM",
		formatString : "#,##0"
	}, {
		dataField : "estItemCost",
		positionField : "estItemCost",
		operation : "SUM",
		postfix : " 원",
		formatString : "#,##0"
	}, {
		dataField : "estSum",
		positionField : "estSum",
		operation : "SUM",
		postfix : " 원",
		formatString : "#,##0",
		labelFunction:function(value, columnValues, footerValues){
	//		var newValue = footerValues[2] * footerValues[3]
		//	return newValue;
			saveForm.totalItem.value = footerValues[4]
		}
	}];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
		selectionMode : "multipleCells",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		showAutoNoDataMessage : false,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		showFooter : true
    });
    AUIGrid.setFooter(myGridID02, footerObject);
}

function initGrid03(){
	//var estFeeSeList = [{"code":"L32001", "codeName":"전처리비용"}
	//,{"code":"L32002", "codeName":"엑세서리추가"}
	//,{"code":"L32003", "codeName":"시료보관기간연장"}]

	var estFeeSeList = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"L32"});
	//칼럼 레이아웃 작성
	var columnLayout03 = [
		{ dataField : "estIdx", headerText : "견적번호", width : 140 ,editable : false, visible : false},
		{ dataField : "estFeeSeq", headerText : "항목수수료번호", width : 140 ,editable : false, visible : false},
		{ dataField : "estFeeSe", headerText : "견적항목명", width : 340, style : "tbLft",
			labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				var retStr = "";
				for(var i in estFeeSeList) {
					if(estFeeSeList[i]["code"] == value) {
						retStr = estFeeSeList[i]["codeName"];
						break;
					}
				}
				return retStr == "" ? value : retStr;
		},
		editRenderer : {
			type : "DropDownListRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			list : estFeeSeList,
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
		}
	},
		{ dataField : "estFeeCost", headerText : "단가(원)", width : 140, dataType : "numeric",formatString : "#,##0"},
		{ dataField : "estFeeEtc", headerText : "비고", style : "tbLft"}

	];

	// 푸터 설정
	var footerObject = [ {
		labelText : "",
		positionField : "#base"
	}, {
		labelText : "합계 : ",
		positionField : "estFeeSe"
	}, {
		dataField : "estFeeCost",
		positionField : "estFeeCost",
		operation : "SUM",
		postfix : " 원",
		formatString : "#,##0",
		labelFunction:function(value, columnValues, footerValues){

			saveForm.totalFee.value = footerValues[2]
		}
	}];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
		selectionMode : "multipleCells",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		showAutoNoDataMessage : false,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		showFooter : true
    });
    AUIGrid.setFooter(myGridID03, footerObject);
}

function btnEvent(){
	 var itemPop = new LayerPop('subWrap', '/cm13/cm1301P.lims');
	// var itemPop2 = new LayerPop('subWrap', '/cm/cm0901P.lims');
	 var returnVal = new LayerPop('subWrap', '/cm/cm1001P.lims');
	 var itemPop3 = new LayerPop('subWrap', '/ar/ar0701P.lims');
    //조회
    $('#ar07EstSearch').click(function() {
    	searchGrid(myGridID);
    });

    //신규
    $('#sm07BtnNew').click(function() {
    	$('#saveForm')[0].reset();
    	AUIGrid.setGridData("#grid_wrap02",[]);
    	AUIGrid.setGridData("#grid_wrap03",[]);
        ar07BtnModify.style.display="none";
        ar07BtnDelete.style.display="none";
        ar07BtnSave.style.display = "";
    });

    //저장
    $('#ar07BtnSave').click(function() {

    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		estTotal = saveForm.totalFee.value + saveForm.totalItem.value ;

    		var data = $("#saveForm").serializeFormJSON();
        	var estIdx = fnAjaxAction2("ar/estSave.lims",JSON.stringify(data),'POST');
        //	if(estIdx != ""){
        //		alert('저장이 완료되었습니다.' + estIdx);
    	//}
       // 	$('#saveForm')[0].reset();
    	}

    	//견적항목, 수수료 저장
    	var data = {};
 		var data = $("#saveForm").serializeFormJSON();
 		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap02");
 		var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap02");
 		var removedRowItems = AUIGrid.getRemovedItems("#grid_wrap02");

 		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap03");
 		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
 		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap03");

 		if(addedRowItems.length > 0)
 			data.addGridData = addedRowItems;

		if(editedRowItems.length > 0)
			data.updateGridData = editedRowItems;

		if(removedRowItems.length > 0)
			data.delGridData = removedRowItems;
		//
		if(addedRowItems03.length > 0)
 			data.addGridData03 = addedRowItems03;

		if(editedRowItems03.length > 0)
			data.updateGridData03 = editedRowItems03;

		if(removedRowItems03.length > 0)
			data.delGridData03 = removedRowItems03;

 		  	data.estIdx = estIdx;
 		var selectedApprList = AUIGrid.getGridData("#grid_wrap02");
 			if(selectedApprList.length > 0) {
 				var saveType = fnAjaxAction2("ar/estItemSave.lims",JSON.stringify(data),'POST');
 			}
 		var selectedApprList03 = AUIGrid.getGridData("#grid_wrap03");
 			if(selectedApprList03.length > 0) {
 				var saveType2 = fnAjaxAction2("ar/estFeeSave.lims",JSON.stringify(data),'POST');
 			}

    	if(saveType2 == 1 && saveType == 1)
   			alert('저장이 완료되었습니다.');
      	    $('#sm07BtnNew').click();
      	  $('#ar07EstSearch').click();
    });

    //수정
    $('#ar07BtnModify').click(function() {
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
        	var saveType = fnAjaxAction2("ar/estModify.lims",JSON.stringify(data),'POST');
    	}

    	//견적항목, 수수료 저장
    	var data = {};

 		var data = $("#saveForm").serializeFormJSON();
 		var addedRowItems = AUIGrid.getAddedRowItems("#grid_wrap02");
 		var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap02");
 		var removedRowItems = AUIGrid.getRemovedItems("#grid_wrap02");

 		var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap03");
 		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
 		var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap03");

 		if(addedRowItems.length > 0)
 			data.addGridData = addedRowItems;

		if(editedRowItems.length > 0)
			data.updateGridData = editedRowItems;

		if(removedRowItems.length > 0)
			data.delGridData = removedRowItems;
		//
		if(addedRowItems03.length > 0)
 			data.addGridData03 = addedRowItems03;

		if(editedRowItems03.length > 0)
			data.updateGridData03 = editedRowItems03;

		if(removedRowItems03.length > 0)
			data.delGridData03 = removedRowItems03;

 				var saveType2 = fnAjaxAction2("ar/estItemModify.lims",JSON.stringify(data),'POST');
 				var saveType3 = fnAjaxAction2("ar/estFeeModify.lims",JSON.stringify(data),'POST');

    	if(saveType > 0)
   			alert('저장이 완료되었습니다.');
      	    $('#sm07BtnNew').click();
    });

	 //업체 찾기
	 $('#ar07BtnSearch').click(function () {
		// gfncShowWindow("ar/ar0701P.lims","업체관리",600,610,null,"saveForm");
		// return false;
		 itemPop3.open();
		 return false;
	 });

	 //항목 수수료 추가
	 $('#ar07btnAdd').click(function () {
		 AUIGrid.addRow("#grid_wrap03", {"estIdx":saveForm.estIdx.value,"estItemSeq":""}, 'last');

	 });
	 //견적항목 추가
	 $('#ar07btnAdd2').click(function () {
		 itemPop.open();
	 });

	//항목 수수료 삭제
	$('#ar07btnDel').click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap03");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}
		AUIGrid.removeCheckedRows("#grid_wrap03");
	});

	//견적항목 삭제
	$('#ar07btnDel2').click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}
		AUIGrid.removeCheckedRows("#grid_wrap02");
	});

	 //견적목록 삭제
    $('#ar07BtnDelete').click(function() {
    	if(!confirm("삭제하시겠습니까?"))
    		return;
    	var data = $("#saveForm").serializeFormJSON();

   		var saveType = fnAjaxAction2("ar/arEstDelete.lims",JSON.stringify(data),'POST');
       	if(saveType == 1)
      			alert('삭제가 완료되었습니다.');
       	    $('#sm07BtnNew').click();
       	    $('#ar07EstSearch').click();
     });
	 //견적서 RD
	 $("#ar07RdView").click(function(){
		 var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
		 if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 견적서를 선택해주세요.');
    	 } else {
    		var width = "100";
    		var height = "100";
    		var estIdx = selectedItems[0].item.estIdx;
    		var data = "?estIdx=" + estIdx;
    		var pop = window.open("cm/rdEstView.lims" +data , "arEstRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
    	 }
	 });
}

function popResultSubmit(returnVal){
	AUIGrid.addRow("#grid_wrap02", returnVal, 'last');
//	fn_form_bind("saveForm",returnVal);
}

function getReturnValue(returnValue){
	//alert(JSON.stringify(returnValue));
	$('#saveForm').find('#entpNm').val(returnValue.entpNm);
	$('#saveForm').find('#entpAddr').val(returnValue.entpAddr);
	$('#saveForm').find('#entpChrg').val(returnValue.entpChrg);
	$('#saveForm').find('#entpCeo').val(returnValue.entpCeo);
	$('#saveForm').find('#entpTel').val(returnValue.entpTel);
	$('#saveForm').find('#entpRegNo').val(returnValue.entpRegNo);
	$('#saveForm').find('#entpFax').val(returnValue.entpFax);
	$('#saveForm').find('#entpChrgTel').val(returnValue.entpChrgTel);
}
// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("ar/estSelect.lims", "SeachForm", grid);
};

</script>
<div id="subWrap">
	<article class="subConStit">

	<h6>견적목록</h6>

	<div class="tbBtnBox">
		<button id="ar07RdView" class="tbBtn">견적서출력</button>
		<button id="ar07EstSearch" class="tbBtn">조회</button>
		<button id="sm07BtnNew" class="tbBtn">신규</button>
	</div>

	</article>
	<form id="SeachForm" name="SeachForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>업체명</th>
	    <td>
	    	<input type="text" id="entpNm" name="entpNm" class="wd70p"/>
	    </td>
	    <th>견적서명</th>
	    <td>
	   		<input type="text" id="estNm" name="estNm" class="wd70p"/>
	    </td>
	    <th class="wd10p">등록일</th>
    	<td>
			<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
  	    </td>
	  	</tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<article class="subConStit">
		<h6>견적정보</h6>
		<div class="tbBtnBox">
		<button id="ar07BtnSave" class="tbBtn">저장</button>
		<button id="ar07BtnDelete" class="tbBtn" style="display:none">삭제</button>
		<button id="ar07BtnModify" class="tbBtn" style="display:none">저장</button>

		</div>
		</article>

		<form id="saveForm" name="saveForm" onsubmit="return false;">
			<input type="hidden" id="userId" name="userId" value="${session.userId}" />
			<input type="hidden" id="estIdx" name="estIdx"/>
			<input type="hidden" id="totalItem" name="totalItem"/>
			<input type="hidden" id="totalFee" name="totalFee"/>
		<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="ensTh">업체명</th>
	    <td>
	    	<input type="text" id="entpNm" name="entpNm" class="inputCheck wd50p"/>
	    	<button id="ar07BtnSearch" class="tbBtn">찾기</button>
	    </td>
	    <th class = "wd15p">연락처</th>
	    <td>
	    	<input type="text" id="entpChrgTel" name="entpChrgTel" class="wd60p"/>
	    </td>
	    <th>담당자</th>
	    <td>
	    	<input type="text" id="entpChrg" name="entpChrg" class="wd60p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>소재지</th>
	    <td>
	    	<input type="text" id="entpAddr" name="entpAddr" class="wd100p"/>
	    </td>
	    <th>대표자명</th>
	    <td>
	    	<input type="text" id="entpCeo" name="entpCeo" class="wd60p"/>
	    </td>
	    <th>전화번호</th>
	    <td>
	    	<input type="text" id="entpTel" name="entpTel" class="wd60p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>FAX</th>
	    <td>
	    	<input type="text" id="entpFax" name="entpFax" class="wd50p"/>
	    </td>
	    <th>영업허가_신고번호</th>
	    <td colspan="3">
	    	<input type="text" id="entpRegNo" name="entpRegNo" class="wd25p"/>
	    </td>
	    </tr>
	    <tr>
	    <th class="ensTh">견적서 명</th>
	    <td>
	    	<input type="text" id="estNm" name="estNm" class="wd50p inputCheck"/>
	    </td>
	    <th class="wd10p ensTh">견적일자</th>
    	<td>
			<div class="dateBox dateBox1"><input type="text" id="estDt" name="estDt" class="inputCheck"/></div>
		</td>
		<th class="ensTh">견적신청인</th>
	    <td>
	    	<input type="text" id="estChrgNm" name="estChrgNm" class="wd60p inputCheck"/>
	    </td>
	    </tr>
	    <tr>
	    <th>비고</th>
	    <td colspan = "5">
	    	<input type="text" id="etc" name="etc" class="wd80p"/>
	    </td>
	    </tr>
		</table>
		</form>
	</div>
	<article class="subConStit">

	<h6>견적항목목록</h6>

	<div class="tbBtnBox">
		<button id="ar07btnAdd2" class="tbBtn">항목추가</button>
		<button id="ar07btnDel2" class="tbBtn">삭제</button>
	</div>

	</article>

	<div id="grid_wrap02" class="gridResize "></div>

	<article class="subConStit">

	<h6>항목수수료목록</h6>

	<div class="tbBtnBox">
		<button id="ar07btnAdd" class="tbBtn">항목수수료추가</button>
		<button id="ar07btnDel" class="tbBtn">삭제</button>
	</div>

	</article>

	<div id="grid_wrap03" class="gridResize "></div>
</div>
