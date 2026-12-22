<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDatePickerImg("createDate1");
	fnDatePickerImg("createDate2");
	fnDatePickerImg("ntfcDate1");
	fnDatePickerImg("ntfcDate2");
	fnDatePickerImg("exeDate1");
	fnDatePickerImg("exeDate2");
	$('#ntfcDate1').val(fnGetToday(1,0));
	$('#ntfcDate2').val(fnGetToday(0,0));
	$('#createDate1').val(fnGetToday(1,0));
	$('#createDate2').val(fnGetToday(0,0));
	$('#exeDate1').val(fnGetToday(1,0));
	$('#exeDate2').val(fnGetToday(0,0));
	$('#in02Btn01').click()
	checkBox()
	jsonComboForm("check", "NULL", null, "lawordSeachForm",
			[
			 {code:"SUBJECT",codeName:"제목"},
		     {code:"SUBCON",codeName:"제목+내용"},
			 {code:"MINISTRY",codeName:"소관부처"},
			 {code:"NTFC_NO",codeName:"고시/공고번호"}
			])

	if('${session.deptCd}'=='EEQA97'||'${session.deptCd}'=='EEAAAR'||'${session.deptCd}'=='EEAABA'
			||'${session.deptCd}'=='QA700103'||'${session.deptCd}'=='QA700105'||'${session.labSeYn}'=='Y'){ //식품안전실,식품안전팀,연구소,위생안전파트,품질보증파트
		in02Btn02.style.display = '';
	}else{
		in02Btn02.style.display = 'none';
	}
});

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "ministry", headerText : "소관부처" , width : 140,style:"tbLft"},
		{ dataField : "subject", headerText : "제목",style:"tbLft",
			renderer : {
			type : "TemplateRenderer"
			},
				labelFunction : function(rowIndex, columnIndex, value, headerText, item) {
					var template;
					if(item.notiYn == 'Y'){
						template = '<span class="my-icon-subject"></span>'+ value;
					}else if(item.notiYn == 'N'){
						template = '<span style="margin-top: 2px;display: inline-block;">' + value + '</span>';
					}
				return template;
			}
		},
		{ dataField : "ntfcNo", headerText : "고시/공고번호", width : 140, style:"tbLft"},
		{ dataField : "ntfcDate", headerText : "고시/공고일", width : 100},
		{ dataField : "lawInfoIdx", headerText : "lawInfoIdx", width : 140, visible : false},
		{ dataField : "fileId", headerText : "fileId", width : 140, visible : false},
		{ dataField : "smsId", headerText : "smsId", width : 140, visible : false},
		{ dataField : "alertId", headerText : "alertId", width : 140, visible : false},
		{ dataField : "tempYn", headerText : "임시저장", width : 140, visible : false},
		{ dataField : "createId", headerText : "작성자id", width : 140, visible : false},
		{ dataField : "userNm", headerText : "작성자", width : 80},
		{ dataField : "notiYn", headerText : "notiYn", width : 140, visible : false}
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
		fnViewPage('in/in0201i.hdwp', 'contents', item);
	});
}

function btnEvent(){
    //조회
    $('#in02Btn01').click(function() {
    	searchGrid(myGridID);
    });

    //등록
    $('#in02Btn02').click(function() {
     	fnViewPage('in/in0201i.hdwp', 'contents', null);
    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	var data = $('#lawordSeachForm').serializeFormJSON();
	var keywords = data.keyword.split('#');
	if(!fnIsEmpty(keywords)){
		data.keywords = keywords;
	}
	fn_search_grid_data("in/selectLawordList.hdwp", grid, data);
	//fn_search_grid("in/selectLawordList.hdwp", "lawordSeachForm", grid);
};

function checkBox(){
	if($('#createDate').prop('checked')){
		$('#createDate').val('Y');
	}
	if($('#ntfcDate').prop('checked')){
		$('#ntfcDate').val('Y');
	}
	if($('#lawSe1').prop('checked')){
		$('#lawSe1').val('Y');
	}
	if($('#lawSe2').prop('checked')){
		$('#lawSe2').val('Y');
	}
	if($('#lawSe3').prop('checked')){
		$('#lawSe3').val('Y');
	}
	if($('#lawSe4').prop('checked')){
		$('#lawSe4').val('Y');
	}
	//엔터조회 이벤트
	fn_Enter_Search("lawordSeachForm", "in02Btn01");
}

</script>
<div id="in0201mDiv">
<article class="subConStit">

<h6>법령정보</h6>

<div class="tbBtnBox">
	<button id="in02Btn01" class="tbBtn">조회</button>
	<button id="in02Btn02" class="tbBtn">등록</button>
</div>

</article>
<form id="lawordSeachForm" name="lawordSeachForm">
<input type="hidden" id="sessionId" name="sessionId" value="${session.userId}">
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td colspan = "3">
    <select id="check" name="check" class="wd140"></select> &nbsp
 	   <input type="text" id="checkText" name="checkText" class="wd360"/>
 	   <input type="checkbox" id="lawSe1" name="lawSe1" value = "P01001"> 입법예고
 	   <input type="checkbox" id="lawSe2" name="lawSe2" value = "P01002"> 행정예고
 	   <input type="checkbox" id="lawSe3" name="lawSe3" value = "P01003"> 제·개정
    </td>
    <tr>
    <th class="wd10p">키워드</th>
    <td>
    	<input type="checkbox" id="key" name="key"/>
    	<input type="text" id="keyword" name="keyword" class="wd70p"/> (#키워드)
	</td>
	<th class="wd10p">시행일</th>
    <td>
		<input type="checkbox" id="exeDate" name="exeDate"/>
		<div class="dateBox dateBox1"><input type="text" id="exeDate1" name="exeDate1"/></div>
		 <span class="mgL5 mgR5"> ~ </span>
	    <div class="dateBox dateBox2"><input type="text" id="exeDate2" name="exeDate2"/></div>
	<tr>
	<th class="wd10p">등록일</th>
    <td>
		<input type="checkbox" id="createDate" name="createDate"/>
		<div class="dateBox dateBox1"><input type="text" id="createDate1" name="createDate1"/></div>
	    <span class="mgL5 mgR5"> ~ </span>
	    <div class="dateBox dateBox2"><input type="text" id="createDate2" name="createDate2"/></div>
	</td>
	<th class="wd10p">고시/공고일</th>
    <td>
		<input type="checkbox" id="ntfcDate" name="ntfcDate"/>
		<div class="dateBox dateBox1"><input type="text" id="ntfcDate1" name="ntfcDate1"/></div>
	    <span class="mgL5 mgR5"> ~ </span>
	    <div class="dateBox dateBox2"><input type="text" id="ntfcDate2" name="ntfcDate2"/></div>
	</td>
  	</tr>
</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize w100p"></div>
</div>
