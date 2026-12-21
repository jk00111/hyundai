<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
.search-icon-header {
	background-image: url(../../../img/search.png);
	background-repeat: no-repeat;
	background-color: #eee;
	background-position: right;
}

.search-icon-header:hover {
	background-image: url(../../../img/search.png);
	background-repeat: no-repeat;
	background-color: #dadada;
	background-position: right;
}
</style>
<script type="text/javascript">
$(document).ready(function() {

	initGrid();
	btnEvent();


	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#reqDtStr').val(fnGetToday(2,0));
	$('#reqDtEnd').val(fnGetToday(-1,0));

	var data = { "preCode":"labDept", "exCode1":"testMth",
		     "list":[{"preCode":"L01"}, {"preCode":"L02"}, {"preCode":"L03"},
		             {"preCode":"L09"}, {"preCode":"L25"}, {"preCode":"L26"},
		             {"preCode":"L27"}, {"preCode":"L28"}, {"preCode":"L11"},
		             {"preCode":"L29"}, {"preCode":"L34"}
                  ]
          };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');
	initSearch(codeList);
	$('#ar0801Btn').click();
	$('#smpNo').focus();
});

function initGrid(){

	var dsusPop    = new LayerPop('popDiv', '/cm/cm1103P.lims');
	var dsusPopFuc = function(rowIndex, columnIndex, value, item) {
		dsusPop.open();
	}

	var columnLayout = [
						{ dataField : "reqNo", headerText : "의뢰번호",editable:false},
						{ dataField : "smpNo", headerText : "시료번호",editable:false},
						{ dataField : "reqSe1Nm", headerText : "대분류",editable:false},
						{ dataField : "reqSe2Nm", headerText : "중분류",editable:false},
						{ dataField : "reqSe3Nm", headerText : "소분류",editable:false},
						{ dataField : "reqTitle", headerText : "제목", width : 140 ,editable:false,style:"tbLft"},
						{ dataField : "smpNm", headerText : "시료명",editable:false,style:"tbLft"},
						{ dataField : "smpDsusSen", headerText : "시료반환구분",editable:false,style:"tbLft"},
						{ dataField : "smpJdgNm", headerText : "적/부",editable:false, width:65},
						{ dataField : "dsusNm", headerText : "처리자", headerStyle:'search-icon-header'
							,renderer : searchIconRenderer(dsusPopFuc)},
						{ dataField : "dsusId", headerText : "폐기자id", visible : false},
						{ dataField : "dsusDt", headerText : "처리일",dataType : "date",editable:false,
							formatString : "yyyy-mm-dd"},
						{ dataField : "returnNm", headerText : "반환자",editable:true},
						{ dataField : "reqDt", headerText : "의뢰일",editable:false},
						{ dataField : "reqDeptNm", headerText : "의뢰부서",editable:false,style:"tbLft"},
						{ dataField : "reqDeptCd", headerText : "의뢰부서id", visible : false,editable:false},
						{ dataField : "reqUserNm", headerText : "의뢰담당자",editable:false},
						{ dataField : "apprDate", headerText : "완료일",dataType : "date",editable:false,
							formatString : "yyyy-mm-dd"},
						{ dataField : "entpNm", headerText : "의뢰업체명",editable:false,style:"tbLft"},
						{ dataField : "dspsChrg", headerText : "처리담당자",editable:false,style:"tbLft"}
	                   ];

	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	editable:true, //수정여부
    	softRemoveRowMode:false,
		showRowCheckColumn : true,// 체크박스 표시 설정
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		height :400
    });

	//그리드 팝업 일괄입력용
	AUIGrid.bind("#grid_wrap", "headerClick", function(event){
		if(_.contains(headerIconFields, event.dataField)){
			if(AUIGrid.getCheckedRowItems("#grid_wrap") == 0){
				alert('일괄 반영할 시료 행을 체크하세요.');
			}else{
				dsusPop.open({submitAllYn:'Y'});
			}
		}
	});
	var headerIconFields = ['dsusNm'];
}

function btnEvent(){
	//조회
	$('#ar0801Btn').click(function() {
		fn_search_grid("/ar/selectListSmpDsus.lims","searchForm", "#grid_wrap");
	});

	 //저장
    $('#ar0801BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
    		return;
		var gridData = AUIGrid.getEditedRowItems("#grid_wrap");

		if(gridData.length == 0){
			alert('추가되거나 수정된 시료가 없습니다.');
			return;
		}
		var data = {gridData:gridData};
    	var saveType = fnAjaxAction2("ar/arSmpDsusSave.lims",JSON.stringify(data),'POST');
        	if(saveType > 0)
       			alert('저장이 완료되었습니다.');
        	$('#ar0801Btn').click();
       });
}
function initSearch(codeList) {
	var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
	var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
	var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03

	jsonComboForm("reqSe1", "ALL", null, "searchForm", reqSe1Lst);
	jsonComboForm("reqSe2", "ALL", null, "searchForm", reqSe2Lst);
	jsonComboForm("reqSe3", "ALL", null, "searchForm", reqSe3Lst);
}

//폐기자 팝업 리턴
function getReturnValueLab(returnValue, submitAllYn){
	data = {};
	data.dsusId = returnValue.userCd;
	data.dsusNm = returnValue.userNm;
	if(submitAllYn != 'Y'){
		AUIGrid.updateRow('#grid_wrap', data, "selectedIndex");
	}else{
		_(AUIGrid.getCheckedRowItems('#grid_wrap')).map(function(value){
			AUIGrid.updateRow('#grid_wrap', data, value.rowIndex);
		});
	}
	//폐기일자 계산
		var checks = AUIGrid.getCheckedRowItems("#grid_wrap");

		for(var i in checks){
			var apprDate = checks[i].item.apprDate;

			if(checks[i].item.smpJdgNm=='적합'){
				apprDate = date_add(apprDate,7);
			}else if(checks[i].item.smpJdgNm=='부적합'){
				apprDate = date_add(apprDate,7);
			}
		data.dsusDt = apprDate
		_(AUIGrid.getCheckedRowItems('#grid_wrap')).map(function(value){
		AUIGrid.updateRow('#grid_wrap', data, checks[i].rowIndex);
		});
	}
}

function date_add(sDate,nDays){ // 날짜계산
	var yy = parseInt(sDate.substr(0,4),10);
	var mm = parseInt(sDate.substr(5,2),10);
	var dd = parseInt(sDate.substr(8),10);

	d = new Date(yy,mm - 1, dd+ nDays);

	yy = d.getFullYear();
	mm = d.getMonth()+1; mm=(mm<10)?'0'+mm:mm;
	dd = d.getDate(); dd = (dd<10)?'0'+dd:dd;
	return yy+'-'+mm+'-'+dd;
}

$('input#smpNo').bind("change keyup input", function(){
	var value = $(this).val();
	if(value.length == 7) {
		fn_search_grid_data("/ar/smpBarcode.lims", "#grid_wrap", {smpNo:value});
	}
});

</script>
<div id="ar08Div">
	<article class="subConStit">
		<h6>폐기관리</h6>
		<div class="tbBtnBox">
			<button id="ar0801Btn" class="tbBtn">조회</button>
		</div>
	</article>
	<form id="searchForm" name="searchForm" onsubmit="return false;">
		<table class="tb02 mgT10 mgB10">
			<tr>
				<th class="wd8p">의뢰번호</th>
				<td class="wd10p"><input type="text" id="reqNo" name="reqNo"
					class="wd100p"></td>
				<th class="wd7p">제목</th>
				<td><input type="text" id="reqTitle" name="reqTitle">
				</td>
				<th class="wd8p">의뢰구분</th>
				<td colspan="3"><select id="reqSe1" name="reqSe1"></select> <select
					id="reqSe2" name="reqSe2"></select> <select id="reqSe3"
					name="reqSe3"></select></td>
			</tr>
			<tr>
				<th>시료번호</th>
				<td><input type="text" id="smpNo" name="smpNo" class="wd100p">
				</td>
				<th>시료명</th>
				<td><input type="text" id="smpNm" name="smpNm"></td>
				<th>의뢰일자</th>
				<td class="wd28p">
					<div class="dateBox dateBox1">
						<input type="text" id="reqDtStr" name="reqDtStr" />
					</div> <span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox dateBox2">
						<input type="text" id="reqDtEnd" name="reqDtEnd" />
					</div>
				</td>
				<th class="wd8p">폐기여부</th>
				<td class="wd18p"><input type="radio" id="dsusA" name="dsusYn"
					value="A"> 전체 <input type="radio" id="dsusY" name="dsusYn"
					value="Y"> 폐기 <input type="radio" id="dsusN" name="dsusYn"
					value="N" checked> 대기
			</tr>
			<tr>
				<th>처리담당자</th>
				<td><input type="text" id="dspsChrg" name="dspsChrg" class="wd100p">
				</td>
				<th></th>
				<td></td>
				<th></th>
				<td></td>
				<th></th>
				<td></td>
			</tr>
		</table>
	</form>
	<article class="subConStit">
		<h6>시료목록</h6>
		<div class="tbBtnBox">
			<button id="ar0801BtnSave" class="tbBtn">저장</button>
		</div>
	</article>
	<div id="grid_wrap" class="gridResize wd100P"></div>
	<div id="popDiv"></div>
</div>
