<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initSearch();
	initEvent();

	fn_search_grid("qa/selectListAuint.hdwp","qa02SearchForm", "#grid_wrap");

});

function initSearch(){
	fnDatePickerImg("createDateStr");
	fnDatePickerImg("createDateEnd");
	$('#qa02SearchForm').find('#createDateStr').val(fnGetToday(1,0));
	$('#qa02SearchForm').find('#createDateEnd').val(fnGetToday(-1,0));
	var choiceList = [{code:"questSubject",codeName:"제목"},
	                  {code:"questContent",codeName:"질의내용"},
	                  {code:"createNm",codeName:"등록자"}
					 ];
	jsonComboForm("choice", "NON", null, "qa02SearchForm", choiceList);
}

function initGrid(banKndLst){
	var columnLayout = [
						{ dataField : "notiYn", headerText : "notiYn", width : 140, visible : false},
	                    { dataField : "auintIdx",      headerText : "유권해석IDX", visible : false} ,
	                    { dataField : "questSubject",  headerText : "질의제목" , width:"80%",style:"tbLft",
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
	        					},
	        			} ,
	                    { dataField : "createNm",      headerText : "작성자"},
	                    { dataField : "createDate",    headerText : "작성일"}
	                    /* { dataField : "fileId",        headerText : "첨부파일ID"} ,
	                    { dataField : "ministry",      headerText : "처리기관"} ,
	                    { dataField : "ministryChrg",  headerText : "처리기관_담당자"} ,
	                    { dataField : "questContent",  headerText : "질의내용"} ,
	                    { dataField : "answerContent", headerText : "답변내용"} ,
	                    { dataField : "createId",      headerText : "생성자ID"} ,
	                    { dataField : "createDate",    headerText : "생성일"} ,
	                    { dataField : "updateId",      headerText : "수정자ID"} ,
	                    { dataField : "updateDate",    headerText : "수정일"} , */
	                   ];
	AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
		var item = event.item;
		item.viewMode = 'view';
		fnViewPage('qa/qa0201I.hdwp', 'contents', item);
	});

}

function initEvent(){
	//조회
    $('#qa02Btn01').click(function() {
    	fn_search_grid("qa/selectListAuint.hdwp","qa02SearchForm", "#grid_wrap");
    });
  	//등록
    $('#qa02Btn02').click(function() {
    	fnViewPage('qa/qa0201I.hdwp', 'contents', null);
    });
}

</script>
<div>
<article class="subConStit">
	<h6>유권해석 조회</h6>
	<div class="tbBtnBox">
		<button id="qa02Btn01" class="tbBtn">조회</button>
		<button id="qa02Btn02" class="tbBtn">등록</button>
	</div>
</article>

<form id="qa02SearchForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
			<th>선택</th>
			<td>
				<select id="choice" name="choice" class="wd120">
				</select>
				<input type="text" id="choiceTx" name="choiceTx" class="wd400"/>
			</td>
		</tr>
	</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize sub_blue_01 w100p"></div>
</div>