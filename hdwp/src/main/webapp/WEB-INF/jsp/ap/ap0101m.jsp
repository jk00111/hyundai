<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	fnDatePickerImg("strDt");
	fnDatePickerImg("endDt");
	$('#ap01SeachForm').find('#strDt').val(fnGetToday(1,0));
	$('#ap01SeachForm').find('#endDt').val(fnGetToday(-1,0));

	var choiceList = [{code:"subject",codeName:"제목"},
	                  {code:"apprSe",codeName:"구분"}
					 ];
	jsonComboForm("choice", "CHOICE", null, "ap01SeachForm", choiceList);
	initGrid();
	btnEvent();
	$('#ap01Btn01').click();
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
						{ dataField : "subject",  headerText : "제목", width:"40%",style:"tbLft"} ,//질의제목
						{ dataField : "rafter",        headerText : "기안자", visible : false} ,
						{ dataField : "rafterNm",        headerText : "기안자"} ,
						{ dataField : "apprDate",        headerText : "기안일자"} ,
						{ dataField : "apprDegree",        headerText : "현재진행차수", visible : false},
						{ dataField : "maxApprNo",        headerText : "총단계", visible : false}
	                   ];
	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
		showRowCheckColumn : true,// 체크박스 표시 설정
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
	AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
		$('#ap01Btn03').click();
	});
}

function btnEvent(){
	//조회
	$('#ap01Btn01').click(function() {
		fn_search_grid("ap/selectListSuspense.hdwp","ap01SeachForm", "#grid_wrap");
	});

	//결재
	$('#ap01Btn02').click(function() {

		if(!confirm('일괄결재하시겠습니까.')){
    		return;
    	}

		var checkeds = AUIGrid.getCheckedRowItems("#grid_wrap");
		var data = {list:null};
		if(checkeds <= 0){
    		alert('결재 건을 선택하세요.');
    	}else{
    		var list = [];
    		for(i in checkeds){
    			var item = checkeds[i].item;
    			delete item._$uid;
    			item.prosState = 'P04001'; //승인
    			list.push(item);
    		}
    		data.list = list;
    		data.userId = "${session.userId}";
    		data.userNm = "${session.userNm}";
    		var retVal = fnAjaxAction2("ap/saveApprState.hdwp", JSON.stringify(data), 'POST');
    		if(retVal == 1){
    			alert('일괄 승인되었습니다.');
    			fn_search_grid("ap/selectListSuspense.hdwp","ap01SeachForm", "#grid_wrap");
    		}else{
    			alert('실패');
    		}
    	}

	});

	//상세보기
	$('#ap01Btn03').click(function() {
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
		case "IN06" : // 공지사항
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
		case "IN08" : // 관리지침
			url = "ap/pop/ap0907p";
			break;
		default : break;
	}
	item.detailUrl = url;
	item.btnFlag = 'Y';
	//alert($.param(item));
	gfncShowWindow("ap/ap09p.hdwp?"+$.param(item),"상세보기",1000,800,"scrollbars=yes", null);

}

function popRuturn(){
	fn_search_grid("ap/selectListSuspense.hdwp","ap01SeachForm", "#grid_wrap");

}

</script>
<div id="subWrap">
	<article class="subConStit">

	<h6>미결함</h6>

	<div class="tbBtnBox">
		<button id="ap01Btn01" class="tbBtn">조회</button>
		<button id="ap01Btn02" class="tbBtn">일괄결재</button>
		<button id="ap01Btn03" class="tbBtn" style="display:none">상세보기</button>
	</div>

	</article>

	<form id="ap01SeachForm">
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