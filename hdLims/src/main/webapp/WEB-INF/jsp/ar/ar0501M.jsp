<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {


	initGrid();
	initGrid02();
	btnEvent();


	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#reqDtStr').val(fnGetToday(2,0));
	$('#reqDtEnd').val(fnGetToday(-1,0));
	fnDatePickerImg("reqDtStr2");
	fnDatePickerImg("reqDtEnd2");
	$('#reqDtStr2').val(fnGetToday(2,0));
	$('#reqDtEnd2').val(fnGetToday(-1,0));


	$('#ar0501Btn').click();
	 var reqStateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"L09"});
	  	 jsonComboForm("reqState", null, "ALLNAME", "searchForm", reqStateLst);
});

function initGrid(){

	var columnLayout = [
						{ dataField : "reqDt", headerText : "의뢰일자", editable: false},
						{ dataField : "reqNo", headerText : "의뢰번호", editable: false},
						{ dataField : "reqSe1Nm", headerText : "대분류", editable: false},
						{ dataField : "reqSe2Nm", headerText : "중분류", editable: false},
						{ dataField : "reqSe3Nm", headerText : "소분류", editable: false},
						{ dataField : "reqTitle", headerText : "제목", width : 140 , editable: false ,style:"tbLft"},
						{ dataField : "reqState", headerText : "진행상태", editable: false},
						{ dataField : "reqStateCd", headerText : "진행상태코드", visible: false},
						{ dataField : "reqFeeSe", headerText : "납입구분", editable: false},
						{ dataField : "entpNm", headerText : "의뢰업체명", editable: false,style:"tbLft"},
						{ dataField : "reqFee", headerText : "수수료(원)", editable: false, dataType : "numeric", style:"tbRgt",},
						{ dataField : "reqFeePay", headerText : "입금액(원)", dataType : "numeric", style:"tbRgt",
							editRenderer : {
								type : "InputEditRenderer",
								onlyNumeric : true,
								validator : function(oldValue, newValue, item, dataField, fromClipboard) {
			            			var isValid = true;
			            			if(item.reqFee < newValue)
			            				isValid = false;
			            			return {"validate" : isValid, "message":"수수료보다 입금액이 높을 수 없습니다" };
			    				}
							}
						},
						{ dataField : "reqFeePayNo", headerText : "미납금액(원)", editable: false, dataType : "numeric", style:"tbRgt",
							expFunction : function( rowIndex, columnIndex, item, dataField ) {
								return Number( item.reqFee - item.reqFeePay );
							}
						},
						{ dataField : "PayYesNo", headerText : "납부확인", editable: false,
			            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
			            			if(item.reqFee != "" && (item.reqFee == item.reqFeePay)) {
			            				return "완납";
			            			}else if(item.reqFee != item.reqFeePay) {
			            				return "미납";
			            			}else if(item.reqFee == "") {
			            				return "";
			            			}
			            			return value;
			            		}
						},
						{ dataField : "reqDeptNm", headerText : "의뢰부서", editable: false ,style:"tbLft"},
						{ dataField : "reqUserNm", headerText : "의뢰담당자", editable: false},
						{ dataField : "reportSe", headerText : "성적서양식", editable: false},
						{ dataField : "reReqIdx", headerText : "재검의뢰번호", editable: false}
	                   ];

	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleCells",
    	editable:true,
    	softRemoveRowMode:false,
    	softRemovePolicy : "exceptNew",
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"


    });

	AUIGrid.bind("#grid_wrap", "cellDoubleClick", function(event) {

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}

		if(items.reqStateCd == "L09010") {
			fnViewPage("/ar/ar0101I.lims", 'contents', {reqNo:items.reqNo});
			//left menu
			setLeftMenu("010100");
			$('#nav02').text("의뢰접수");
		}
	});

	fn_Enter_Search("searchForm", "ar0501Btn02");


}
function initGrid02(){
	var columnLayout = [
						{ dataField : "dpstDt", headerText : "입금일자", editable: false ,width : 200 },
						{ dataField : "dpstrNm", headerText : "입금자명", editable: false ,width : 200 },
						{ dataField : "dpstAmt", headerText : "입금액", editable: false ,width : 200 , dataType : "numeric", style:"tbRgt"}
	                   ];

	AUIGrid.create("#grid_wrap02", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}

function btnEvent(){
	//조회
	$('#ar0501Btn').click(function() {
		fn_search_grid("/ar/selectListArSeqFee.lims","searchForm", "#grid_wrap");
	});

	//입금목록 조회
	$('#ar0501Btn02').click(function() {
		fn_search_grid("/ar/selectAccountList.lims","searchForm2", "#grid_wrap02");
	});

	 //저장
    $('#ar0501BtnSave').click(function() {
    	var gData = AUIGrid.getGridData("#grid_wrap");
    	for(var i in gData) {
			if(gData[i].reqFee < gData[i].reqFeePay) {
				alert("수수료보다 입금액이 높을 수 없습니다");
				return;
			}
    	}
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_wrap");
		if(editedRowItems.length <= 0){
			alert("수정할 입금목록이 없습니다.");
			return;
		}
		if(!confirm("저장하시겠습니까?"))
    		return;

		var data = {};
		var data = $("#saveForm").serializeFormJSON();
		data.updateGridData = editedRowItems;

		var saveType = fnAjaxAction2("ar/updateArSeqFee.lims",JSON.stringify(data),'POST');

    	if(saveType != 0){
    		alert('저장이 완료되었습니다.');
    	}
    	$('#ar0501Btn').click();
     });
}


</script>
<div id="ar05Div">
	<article class="subConStit">
	<h6>수수료입금확인</h6>
	<div class="tbBtnBox">
		<button id="ar0501Btn" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="searchForm" name="searchForm" onsubmit="return false;">
			<table class="tb02 mgT10 mgB10">
				<tr>
					<th class="wd8p">의뢰번호</th>
					<td>
						<input type="text" id="reqNo" name="reqNo" >
					</td>
					<th class="wd7p">제목</th>
					<td>
						<input type="text" id="reqTitle" name="reqTitle" >
					</td>
					<th class="wd10p">의뢰일자</th>
					<td>
						<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
					    <span class="mgL5 mgR5"> ~ </span>
					    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
					</td>
				</tr>
				<tr>
					<th>의뢰부서</th>
					<td>
						<input type="text" id="reqDeptNm" name="reqDeptNm" >
					</td>
					<th>의뢰업체명</th>
					<td>
						<input type="text" id="entpNm" name="entpNm" >
					</td>
					<th>진행상태</th>
					<td>
						<select id="reqState" name="reqState" class="wd40p"> </select>
					</td>

				</tr>
			</table>
		</form>
	<article class="subConStit">
	<h6>의뢰목록</h6>
	<div class="tbBtnBox">
		<button id="ar0501BtnSave" class="tbBtn">저장</button>
	</div>
	</article>
	<div id="grid_wrap" class="gridResize wd100P"></div>

	<article class="subConStit">
	<h6>입금목록</h6>
	<div class="tbBtnBox">
		<button id="ar0501Btn02" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="searchForm2" name="searchForm2" onsubmit="return false;">
			<table class="tb02 mgT10 mgB10">
				<tr>
					<th>입금자명</th>
					<td>
						<input type="text" id="dpstrNm" name="dpstrNm" >
					</td>
					<th class="wd10p">입금일자</th>
					<td>
						<div class="dateBox dateBox1"><input type="text" id="reqDtStr2" name="reqDtStr2" /></div>
					    <span class="mgL5 mgR5"> ~ </span>
					    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd2" name="reqDtEnd2" /></div>
					</td>
				</tr>
			</table>
		</form>

	<div id="grid_wrap02" class="gridResize wd100P"></div>

</div>
