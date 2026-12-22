<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	//목록으로 돌아갈때 날짜 조회조건 유지되도록 수정 220419
	if('${in01VO.datepicker1}' != '' || '${in01VO.datepicker2}' != ''){
		$('#datepicker1').val('${in01VO.datepicker1}');
		$('#datepicker2').val('${in01VO.datepicker2}');
	}else{
		$('#datepicker1').val(fnGetToday(1,0));
		$('#datepicker2').val(fnGetToday(0,0));
	}

	jsonComboForm("check", "NULL", null, "issueSeachForm",
			[
			 {code:"SUBJECT",codeName:"제목"},
		     {code:"SUBCON",codeName:"제목+내용"},
			 {code:"USER_NM",codeName:"작성자"},
			 {code:"CONTENT",codeName:"내용"}
			])
	$('#in01Btn01').click()
});

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "subject", headerText : "제목",style:"tbLft"},
		{ dataField : "bigDivNm", headerText : "대분류", width : 140, style:"tbLft"},
		{ dataField : "smallDivNm", headerText : "소분류", width : 140, style:"tbLft"},
		{ dataField : "notiYn", headerText : "조치사항 유무", width : 140},
		{ dataField : "createDate", headerText : "등록일", width : 140},
		{ dataField : "userNm", headerText : "작성자", width : 140},
		{ dataField : "sityIssueIdx", headerText : "sityIssueIdx", width : 140, visible : false},
		{ dataField : "fileId", headerText : "fileId", width : 140, visible : false}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    //AUIGrid.bind(myGridID, "cellDoubleClick", auiGridCellDoubleClickHandler);

    AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
    	var item = event.item;
		item.viewMode = 'view';
		//목록으로 돌아갈때 날짜 조회조건 유지되도록 수정 220419
		item.datepicker1 = document.getElementById('datepicker1').value;
		item.datepicker2 = document.getElementById('datepicker2').value;
		fnViewPage('in/in0101i.hdwp', 'contents', item);
	});
	//엔터조회 이벤트
	fn_Enter_Search("issueSeachForm", "in01Btn01");
}

// 그리드 더블클릭
//function auiGridCellDoubleClickHandler(event){

//	var param = $("#issueSeachForm").serializeFormJSON();
//	fnViewPage('in/in0101d.hdwp', 'in0101mDiv', param);
//}

function btnEvent(){
    //조회
    $('#in01Btn01').click(function() {
    	searchGrid(myGridID);

    });
    //등록
    $('#in01Btn02').click(function() {
      	fnViewPage('in/in0101i.hdwp', 'contents', null);

    });
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("in/selectIssueList.hdwp", "issueSeachForm", grid);
};



</script>
<div id="in0101mDiv">
<article class="subConStit">

<h6>위생이슈</h6>

<div class="tbBtnBox">
	<button id="in01Btn01" class="tbBtn">조회</button>
	<button id="in01Btn02" class="tbBtn">등록</button>
</div>

</article>
<form id="issueSeachForm" name="issueSeachForm">
<input type="hidden" id="sityIssueIdx" name="sityIssueIdx" >
<input type="hidden" id="fileId" name="fileId" >
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td>
    <select id="check" name="check" class="wd30p"></select> &nbsp
    <input type="text" id="checkText" name="checkText" class="wd60p"/>
    </td>
    <th class="wd10p">등록일</th>
    <td>
		 <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     <span class="mgL5 mgR5"> ~ </span>
	     <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>

    </td>
  	</tr>
  		<tr>
		   	<th class="wd10p">대분류</th>
		    <td colspan="3">
		  		<input type="checkbox" id="mediaYn" name="mediaYn"value="Y"/>언론사
		  		<input type="checkbox" id="partYn" name="partYn"  value="Y"/>관계부처
		  		<input type="checkbox" id="localYn" name="localYn"  value="Y"/>지자체
		    </td>
	   	</tr>
	   	<tr>
	   		<th class="wd10p">소분류</th>
		    <td colspan="3">
		    	<input type="checkbox" id="issueYn" name="issueYn"  value="Y"/>이슈
		  		<input type="checkbox" id="scheduleYn" name="scheduleYn"  value="Y"/>단속일정
		  		<input type="checkbox" id="resultYn" name="resultYn"  value="Y"/>단속결과
		  		<input type="checkbox" id="etcYn" name="etcYn"  value="Y"/>기타
		    </td>
	   	</tr>
	   	<tr>
	   		<th class="wd10p">조치사항 유무</th>
	   		 <td colspan="3">
	   			<input type="radio" id="notiYn1" name="notiYn" value="Y" />Y
			    <input type="radio" id="notiYn2" name="notiYn" value="N"/>N
			    <input type="radio" id="notiYn3" name="notiYn" value="" checked/>전체
		    </td>
	   	</tr>

</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize w100p"></div>
</div>
