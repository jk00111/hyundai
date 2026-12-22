<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	initGrid();
	btnEvent();
	$('#in03Btn01').click()
	jsonComboForm("check", "NULL", null, "lawordSeachForm",
			[
			 {code:"SUBJECT",codeName:"제목"},
		     {code:"SUBCON",codeName:"제목+내용"},
			 {code:"USER_NM",codeName:"작성자"},
			 {code:"CONTENT",codeName:"내용"}
			])

	if('${session.deptCd}'=='EEQA97'||'${session.deptCd}'=='EEAAAR'||'${session.deptCd}'=='EEAABA'
		||'${session.deptCd}'=='QA700103'||'${session.deptCd}'=='QA700105'||'${session.labSeYn}'=='Y'){ //식품안전실,식품안전팀,연구소,위생안전파트,품질보증파트
		in03Btn02.style.display = '';
	}else{
		in03Btn02.style.display = 'none';
	}

});

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "subject", headerText : "제목",style:"tbLft"},
		{ dataField : "userNm", headerText : "작성자", width : 140},
		{ dataField : "createDate", headerText : "등록일", width : 140},
		{ dataField : "fileId", headerText : "fileId", width : 140, visible : false},
		{ dataField : "lawordDtaIdx", headerText : "lawordDtaIdx", width : 140, visible : false}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
    	var item = event.item;
		item.viewMode = 'view';
		fnViewPage('in/in0301i.hdwp', 'contents', item);
	});

}

function btnEvent(){
    //조회
    $('#in03Btn01').click(function() {
    	searchGrid(myGridID);
    });

    //등록
    $('#in03Btn02').click(function() {
    	fnViewPage('in/in0301i.hdwp', 'in0301mDiv', null);
    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("in/selectLawordDtaList.hdwp", "lawordSeachForm", grid);


};

//그리드 더블클릭
//function auiGridCellDoubleClickHandler(event){

//	var param = $("#lawordSeachForm").serializeFormJSON();
//	fnViewPage('in/in0301d.hdwp', 'in0301mDiv', param);
//}

</script>
<div id="in0301mDiv">
<article class="subConStit">

<h6>법령정보 자료실</h6>

<div class="tbBtnBox">
	<button id="in03Btn01" class="tbBtn">조회</button>
	<button id="in03Btn02" class="tbBtn">등록</button>
</div>

</article>
<form id="lawordSeachForm" name="lawordSeachForm">
<input type="hidden" id="fileId" name="fileId" >
<input type="hidden" id="lawordDtaIdx" name="lawordDtaIdx" >
<table class="tb02 mgT5 mgB5">
	<tr>
    <th>조회</th>
    <td colspan = "3">
    <select id="check" name="check" class="wd140"></select> &nbsp
 	   <input type="text" id="checkText" name="checkText" class="wd360"/>
    </td>
</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="w100p gridResize"></div>
</div>
