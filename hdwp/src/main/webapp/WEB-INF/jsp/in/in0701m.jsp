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
	fnDatePickerImg("datepicker3");
	fnDatePickerImg("datepicker4");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
	$('#datepicker3').val(fnGetToday(1,0));
	$('#datepicker4').val(fnGetToday(0,0));
	$('#in07Btn01').click()
	jsonComboForm("check", "NULL", null, "impisSeachForm",
			[
			 {code:"SUBJECT",codeName:"제목"},
		     {code:"SUBCON",codeName:"제목+내용"},
			 {code:"USER_NM",codeName:"작성자"},
			 {code:"MINISTRY",codeName:"소관부처"}
			])
	if('${session.labSeYn}'=='Y'){
		in07Btn02.style.display = '';
	}else if('${session.labSeYn}'=='N'){
		in07Btn02.style.display = 'none';
	};
});

//그리드 초기세팅
function initGrid(){
	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "ministry", headerText : "소관부처", width : 120 },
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
		{ dataField : "origin", headerText : "원산지", width : 200},
		{ dataField : "items", headerText : "품목", width : 200},
		{ dataField : "clause", headerText : "항목", width : 200},
		{ dataField : "location", headerText : "제조업소(소재지)", width : 200},
		{ dataField : "ntfcDate", headerText : "공고일", width : 100},
		{ dataField : "createDate", headerText : "등록일", width : 100},
		//{ dataField : "userNm", headerText : "작성자", width : 70},
		//{ dataField : "impisNonIdx", headerText : "impisNonIdx", width : 140, visible : false},
		//{ dataField : "tempYn", headerText : "임시저장", width : 60,
    	//	labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    	//		if(value == "Y") {
    	//			return "YES";
    	//		} else if(value == "N") {
    	//			return "NO";
    	//		}
    	//		return value;
    	//	}},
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
		fnViewPage('in/in0701i.hdwp', 'contents', item);
	});

}

function btnEvent(){
    //조회
    $('#in07Btn01').click(function() {
    	searchGrid(myGridID);
    });
    //등록
    $('#in07Btn02').click(function() {
      	fnViewPage('in/in0701i.hdwp', 'contents', null);

    });

  //EXCEL
	$("#in07Btn03").click(function(){
		AUIGrid.setProperty("#grid_wrap", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap", false, {});
	});

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("in/selectImpisNonList.hdwp", "impisSeachForm", grid);
};

</script>
<div>
<article class="subConStit">

<h6>수입부적합 조회</h6>

<div class="tbBtnBox">
	<button id="in07Btn01" class="tbBtn">조회</button>
	<button id="in07Btn02" class="tbBtn">등록</button>
	<button id="in07Btn03" class="tbBtn">엑셀</button>

</div>

</article>
<form id="impisSeachForm">
	<input type="hidden" id="sessionId" name="sessionId" value="${session.userId}">
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td colspan = "3">
    <select id="check" name="check" class="wd140"></select> &nbsp
    <input type="text" id="checkText" name="checkText" class="wd360"/>
    </td>
    <tr>
    <th class="wd10p">공고일자</th>
    <td>
		 <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     <span class="mgL5 mgR5"> ~ </span>
	     <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	</td>
	<th class="wd10p">등록일</th>
    <td>
 		 <div class="dateBox dateBox1"><input type="text" id="datepicker3" name="datepicker3"/></div>
	     <span class="mgL5 mgR5"> ~ </span>
	     <div class="dateBox dateBox2"><input type="text" id="datepicker4" name="datepicker4"/></div>
	</td>
  	</tr>
  	<tr>
    <th class="wd10p">품목</th>
    <td>
		 <input type="text" id="items" name="items" class="wd100p"/>
	</td>
	<th class="wd10p">항목</th>
    <td>
 		 <input type="text" id="clause" name="clause" class="wd100p"/>
	</td>
  	</tr>
  	<tr>
    <th class="wd10p">원산지</th>
    <td>
		 <input type="text" id="origin" name="origin" class="wd100p"/>
	</td>
	<th class="wd10p">제조업소<br>(소재지)</th>
    <td>
 		 <input type="text" id="location" name="location" class="wd100p"/>
	</td>
  	</tr>
</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize w100p"></div>
</div>