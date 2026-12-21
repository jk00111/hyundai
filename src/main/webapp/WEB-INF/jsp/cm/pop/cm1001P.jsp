<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd90p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>수검내용 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd8p">수검일</th>
			<td>
				<div class="dateBox dateBox1 wd40p"><input type="text" id="tkawyDtStr" name="tkawyDtStr" class="wd90p" /></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox dateBox2 wd40p"><input type="text" id="tkawyDtEnd" name="tkawyDtEnd" class="wd90p" /></div>
			</td>
			<th class="wd8p">해당점</th>
			<td>
				<select id="brofc" name="brofc" class="wd100p">
				</select>
			</td>
			<th class="wd6p">선택</th>
			<td colspan="5">
				<select id="choice" name="choice" class="wd30p">
				</select>
				<input type="text" id="choiceTx" name="choiceTx" class="wd60p"/>
			</td>
				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>수검현황 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn" class="tbBtn">선택</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {

	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"P05"});
	popGrid(brofcLst);
	popEvent();
	gridResize();
	initSearch(brofcLst);
});

function initSearch(brofcLst){
	fnDatePickerImg("tkawyDtStr");
	fnDatePickerImg("tkawyDtEnd");
	$('#SearchForm').find('#tkawyDtStr').val(fnGetToday(1,0));
	$('#SearchForm').find('#tkawyDtEnd').val(fnGetToday(-1,0));

	jsonComboForm("brofc", "ALL", null,"SearchForm", brofcLst); //점
	var choiceList = [{code:"reqDeptNm",codeName:"의뢰부서"}, {code:"reqUserNm",codeName:"의뢰자"}];
	jsonComboForm("choice", "CHOICE", null, "SearchForm", choiceList);
}

function popGrid(brofcLst){
	var columnLayout = [
	                    { dataField : "tkawyIdx",      headerText : "대외기관IDX", visible : false } ,
	                    { dataField : "tkawyDt",       headerText : "수검일자"} ,
	                    { dataField : "brofc",         headerText : "해당점",
		                      labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(brofcLst, value);
			                      }
	                    } ,
	                    { dataField : "tkawyObj",      headerText : "점검목적"} ,
	                    { dataField : "chckAt", 	   headerText : "점검구분"},
	                    { dataField : "chckCchYn",     headerText : "점검구분_지도", visible : false} ,
	                    { dataField : "chckPiuYn",     headerText : "점검구분_수거", visible : false} ,
	                    { dataField : "tkawyInstt",    headerText : "소속", visible : false} ,//수검소속_P08
	                    { dataField : "tkawyInsttNm",  headerText : "소속"} ,//수검소속_P08
	                    //{ dataField : "tkawyInsttTx",  headerText : "수검소속_텍스트"} ,
	                    { dataField : "createId",   headerText : "생성자", visible : false},
	                    { dataField : "createDate",    headerText : "등록일자"} ,
	                    { dataField : "tkawyNm",       headerText : "점검자"} ,//수검점검자명
	                    //{ dataField : "chckContent",   headerText : "점검내용"} ,
	                    //{ dataField : "managt",        headerText : "조치사항"} ,
	                    //{ dataField : "tkawyFileId",   headerText : "수거증첨부ID"} ,
	                    //{ dataField : "alertId",       headerText : "알림ID"} ,
	                    //{ dataField : "smsId",         headerText : "SMS발송ID"} ,
	                    //{ dataField : "apprId",        headerText : "결재ID"} ,
	                    //{ dataField : "tkawyState",    headerText : "진행상태_P13"}
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	showRowCheckColumn : true,// 체크박스 표시 설정
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop02Btn').click();
	});
}
function popEvent(){

	//조회
	$('#pop01Btn').click(function() {
		var data = $("#SearchForm").serializeFormJSON();
		fn_search_grid_data("io/selectListkawy.lims", "#popGrid_wrap", data);
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {tkawyIdx:selectedItems[0].item.tkawyIdx
					,tkawyObj:selectedItems[0].item.tkawyObj
					,tkawyNm:selectedItems[0].item.tkawyNm
					,tkawyInsttNm:selectedItems[0].item.tkawyInsttNm};

				getReturnValueTkawy(returnValue);
			$('#pop03Btn').click();
		}
	});
}

</script>
<!-- 팝업 wrap 끝 -->
</section>



