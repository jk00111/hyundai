<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	fnDatePickerImg("strDt");
	fnDatePickerImg("endDt");
	$('#ap04SeachForm').find('#strDt').val(fnGetToday(1,0));
	$('#ap04SeachForm').find('#endDt').val(fnGetToday(-1,0));

	var choiceList = [{code:"subject",codeName:"제목"},
	                  {code:"apprSe",codeName:"구분"}
					 ];
	jsonComboForm("choice", "CHOICE", null, "ap04SeachForm", choiceList);
	initGrid();
	btnEvent();
	$('#ap04Btn01').click();
});

function initGrid(){
	var columnLayout = [
						{ dataField : "apprId",        headerText : "결재ID", visible : false} ,
						{ dataField : "keyId",        headerText : "업무KeyIdx", visible : false} ,
						{ dataField : "keyIdNm",        headerText : "업무KeyIdx명", visible : false} ,
						{ dataField : "apprSe",        headerText : "구분", visible : false} ,
						{ dataField : "apprSeNm",        headerText : "구분"} ,
						{ dataField : "apprStep",        headerText : "결재단계",
							renderer : {
								type : "BarRenderer",
								min : 0,
								max : 100,
								showLabel: false
							},
							expFunction : function(rowIndex, columnIndex, item, dataField) {
								return Number(item.apprDegree/item.maxApprNo * 100);
							},
							showLabel: false
						},
						{ dataField : "degree",        headerText : "진행단계",
							labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
								var apprDegree = (item.apprDegree == null)?0:item.apprDegree;
								var maxApprNo = (item.maxApprNo == null)?0:item.maxApprNo;
								return apprDegree+' / '+maxApprNo
							}
						},
						{ dataField : "subject",  headerText : "제목", width:"60%",style:"tbLft"} ,//질의제목
						{ dataField : "rafter",        headerText : "기안자", visible : false} ,
						{ dataField : "rafterNm",        headerText : "기안자"} ,
						{ dataField : "apprDate",        headerText : "기안일자"} ,
						{ dataField : "apprDegree",        headerText : "현재진행차수", visible : false},
						{ dataField : "maxApprNo",        headerText : "총단계", visible : false}
	                   ];
	AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
		triggerSelectionChangeOnCell:true,
		//showRowCheckColumn : true,// 체크박스 표시 설정
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
	AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
		$('#ap04Btn03').click();
	});
}

function btnEvent(){

	//조회
	$('#ap04Btn01').click(function() {
		fn_search_grid("ap/selectListApprReject.hdwp","ap04SeachForm", "#grid_wrap");
	});

	//삭제
	$('#ap04Btn02').click(function() {
		if(!confirm('삭제하시겠습니까.')){
    		return;
    	}
		var item = getSelectedItem(AUIGrid.getSelectedItems("#grid_wrap"));
		delete item._$uid;
		//alert(JSON.stringify(item));
		var retVal = fnAjaxAction2("ap/delAppr.hdwp", JSON.stringify(item), 'POST');
		if(retVal == 1){
			alert('삭제되었습니다.');
			fn_search_grid("ap/selectListApprReject.hdwp","ap04SeachForm", "#grid_wrap");
		}else{
			alert('실패');
		}
    });

	//상세보기
	$('#ap04Btn03').click(function() {
		var item = getSelectedItem(AUIGrid.getSelectedItems("#grid_wrap"));
		if(item != null){
			detailPop(item);
		}
    });
}

function detailPop(item){
	var url = null;
	switch(item.apprSe){
		case "IN04" : // 교육자료
			url = "ap/pop/ap0901p";
			break;
		case "IN06" : // 대외기관
			url = "ap/pop/ap0902p";
			break;
		case "SC01" : // 체크리스트
			url = "ap/pop/ap0903p";
			break;
		case "SC02" : // 일일점검
			url = "ap/pop/ap0904p";
			break;
		case "QA01" : // 질의답변
			url = "ap/pop/ap0905p";
			break;
		case "LM01" : // 표시사항
			url = "ap/pop/ap0906p";
			break;
		default : break;
	}
	item.detailUrl = url;
	item.btnFlag = 'N';
	//alert($.param(item));
	gfncShowWindow("ap/ap09p.hdwp?"+$.param(item),"상세보기",1000,800,"scrollbars=yes", null);

}
</script>
<div id="subWrap">
	<article class="subConStit">

	<h6>반송함</h6>

	<div class="tbBtnBox">
		<button id="ap04Btn01" class="tbBtn">조회</button>
		<button id="ap04Btn02" class="tbBtn">삭제</button>
		<button id="ap04Btn03" class="tbBtn" style="display:none">상세보기</button>
	</div>

	</article>

	<form id="ap04SeachForm">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>기간</th>
	    <td>
	   		<div class="dateBox dateBox1"><input type="text" id="strDt" name="strDt" class="wd120" /></div>
			<span class="mgL5 mgR5"> ~ </span>
			<div class="dateBox dateBox2"><input type="text" id="endDt" name="endDt" class="wd120" /></div>
	    </td>
	    <th>선택</th>
			<td colspan="5">
				<select id="choice" name="choice" >
				</select>
				<input type="text" id="choiceTx" name="choiceTx" />
			</td>
	  	</tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize w100p"></div>
</div>