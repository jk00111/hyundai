<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});
	//진행사항
	var qnaStateLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P17"});
	jsonComboForm("qnaState", null, "ALLNAME","qa01SearchForm", qnaStateLst);
	initGrid(banKndLst);
	initSearch(banKndLst);
	initEvent();

	fn_search_grid("qa/selectListQna.hdwp","qa01SearchForm", "#grid_wrap");

	//삭제버튼 권한 - 연구소
	/* if('${session.labSeYn}' != 'Y')
		$('#qa01Btn03').hide(); */

});

function initSearch(banKndLst){
	var d = new Date();
	var year = d.getFullYear();
	var day = d.getDate().toString();
	var month = (d.getMonth()+1).toString();

	if (day.length == 1) {
		day = '0' + day;
	}

	if (month.length == 1) {
		month = '0' + month
	}

	fnDatePickerImg("createDateStr");
	fnDatePickerImg("createDateEnd");
//	$('#qa01SearchForm').find('#createDateStr').val(fnGetToday(18,0));
	$('#qa01SearchForm').find('#createDateStr').val((year-2) + '-' + month + '-' + day);
	$('#qa01SearchForm').find('#createDateEnd').val(fnGetToday(0,0));

	jsonComboForm("banKnd", null, "ALLNAME","qa01SearchForm", banKndLst); //점영업종류
	//jsonComboForm("brofc", "ALL", null,"cp01SearchForm", brofcLst); //점
	var choiceList = [{code:"questSubject",codeName:"제목"},
	                  {code:"questContent",codeName:"질의내용"},
	                  {code:"answerContent",codeName:"답변내용"}
					 ];
	jsonComboForm("choice", "CHOICE", null, "qa01SearchForm", choiceList);
}

function initGrid(banKndLst){
	var columnLayout = [
	                    { dataField : "qnaIdx",        headerText : "질의답변IDX", visible : false} ,
	                    { dataField : "qnaType",      headerText : "질의 유형", style : "tbLft",width:120},
	                    { dataField : "reqDeptNm",     headerText : "의뢰부서",style:"tbLft",width:160} ,
	                    { dataField : "questSubject",  headerText : "제목", width:"40%",style:"tbLft"} ,//질의제목
	                    { dataField : "banKnd",        headerText : "영업의 종류",style:"tbLft", width:130,
	                    	labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		                      	return gridComboLabel(banKndLst, value);
		                      }
	                    } , //영업종류_P07
	                    { dataField : "createDate",    headerText : "등록일"} ,
	                    { dataField : "reqUserNm",     headerText : "작성자"},
	                    { dataField : "answerUserNm",  headerText : "답변자"},
	                    { dataField : "reqUserId",     headerText : "의뢰자ID_사번", visible : false} ,
	                    { dataField : "qnaState",      headerText : "진행상태_P17", visible : false} ,
	                    { dataField : "qnaStateNm",    headerText : "진행상태"} ,
	                    { dataField : "openYn",        headerText : "공개여부",
	                    	labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "Y") {
		            				return "공개";
		            			} else if(value == "N") {
		            				return "비공개";
		            			}
		            			return value;
		            		}
	                    }  //공개여부YN_Y공개
	                    /* { dataField : "questContent",  headerText : "질의내용"} ,
	                    { dataField : "questFileId",   headerText : "질의첨부파일ID"} ,
	                    { dataField : "answerContent", headerText : "답변내용"} ,
	                    { dataField : "answerFileId",  headerText : "답변첨부파일ID"} ,
	                    { dataField : "qnaState",      headerText : "진행상태_P17"} ,
	                    { dataField : "apprId",        headerText : "결재ID"} ,
	                    { dataField : "createId",      headerText : "생성자ID"} ,
	                    { dataField : "brandMstCd",    headerText : "브랜드명"} ,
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
		//event.item
	    //alert("•dataField  : " + JSON.stringify(event.item) );
		var userId = $('#qa01SearchForm').find('#userId').val();
		var labSeYn = $('#qa01SearchForm').find('#labSeYn').val();
		if((userId != event.item.reqUserId) && labSeYn =='N' && event.item.openYn == 'N' ){
			alert("비공개 질의 건입니다.");
		}else{
			fnViewPage('qa/qa0101I.hdwp', 'contents', event.item);
		}
	});

}

function initEvent(){
	//조회
    $('#qa01Btn01').click(function() {
    	fn_search_grid("qa/selectListQna.hdwp","qa01SearchForm", "#grid_wrap");
    });
  	//등록
    $('#qa01Btn02').click(function() {
    	fnViewPage('qa/qa0101I.hdwp', 'contents', null);
    });

  	//삭제
	/* $('#qa01Btn03').click(function() {
		//선택된 그리드 가져오기
		var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
		//alert(JSON.stringify(selectedItems[0].item));
		//DEL_YN을 Y로

		//진행상태 확인
		if('${session.roleNo}' !== '1') {
			if(!fnIsEmpty($.trim(selectedItems[0].item.apprId))) {
				var apprState = fnAjaxAction("cm11/selectApprState.hdwp", {apprId:selectedItems[0].item.apprId});
				if(apprState != null && parseInt(apprState) > 0) {
					alert("결재가 완료되었거나 진행중인 질의답변입니다. 삭제하실 수 없습니다.");
					return false;
				}
			}
		}

		if(!confirm("삭제하시겠습니까?"))
    		return;

		var delType = fnAjaxAction("qa/deleteQna.hdwp",selectedItems[0].item);
		if(delType > 0) {
			alert('삭제되었습니다.');
			//AUIGrid.removeRow("#grid_wrap", "selectedIndex");
			fn_search_grid("qa/selectListQna.hdwp","qa01SearchForm", "#grid_wrap");
		}
	}); */
}

</script>
<div>
<article class="subConStit">
	<h6>질의답변 조회</h6>
	<div class="tbBtnBox">
		<button id="qa01Btn01" class="tbBtn">조회</button>
		<button id="qa01Btn02" class="tbBtn">등록</button>
		<!-- <button type="submit" id="qa01Btn03" class="tbBtn">삭제</button> -->
	</div>
</article>

<form id="qa01SearchForm">
	<input type="hidden" id="userId" name="userId" value="${userInfoVO.userId}">
	<input type="hidden" id="labSeYn" name=labSeYn  value="${userInfoVO.labSeYn}" />
	<table class="tb02 mgT5 mgB5">
		<tr>
			<th>등록일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="createDateStr" name="createDateStr" class="wd120" /></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox dateBox2"><input type="text" id="createDateEnd" name="createDateEnd" class="wd120" /></div>
			</td>
			<th>영업의 종류</th>
			<td>
				<select id="banKnd" name="banKnd" class="wd120">
				</select>
			</td>
		</tr>
		<tr>
			<th>선택</th>
			<td >
				<select id="choice" name="choice" class="wd120">
				</select>
				<input type="text" id="choiceTx" name="choiceTx" class="wd250"/>
			</td>
			<th>진행상태</th>
	    	<td>
	    		<select id="qnaState" name="qnaState" class="wd120"></select>
	    	</td>
		</tr>
		<tr>
			<th>질의 유형</th>
			<td colspan="3">
				<input type="checkbox" id="legalYn" name="legalYn"value="Y"/>법적서류
				<input type="checkbox" id="cookYn" name="cookYn"value="Y"/>조리기구
				<input type="checkbox" id="envirYn" name="envirYn"value="Y"/>환경위생
				<input type="checkbox" id="ingredYn" name="ingredYn"value="Y"/>식재료관리
				<input type="checkbox" id="originYn" name="originYn"value="Y"/>원산지
				<input type="checkbox" id="etcYn" name="etcYn"value="Y"/>기타
			</td>
		</tr>
	</table>
</form>

	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap" class="gridResize sub_blue_01 w100p"></div>
</div>