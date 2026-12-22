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
			<h6>클레임 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd8p">해당점</th>
					<td>
					<select id="brofc" name="brofc" class="wd100p">
					</select>
					</td>
				<th class="wd8p">접수일자</th>
					<td>
					<div class="dateBox dateBox1"><input type="text" id="complainDtStr" name="complainDtStr" /></div>
				     <span class="mgL5 mgR5"> ~ </span>
				     <div class="dateBox dateBox2"><input type="text" id="complainDtEnd" name="complainDtEnd" /></div>
					</td>
			<th class="wd8p">선택</th>
			<td colspan="5">
				<select id="choice" name="choice" class="wd30p">
				</select>
				<input type="text" id="choiceTx" name="choiceTx" class="wd60p"/>
			</td>
				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>클레임 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop05Btn"  class="tbBtn">선택</button>
				<input type="reset"    id="pop06Btn"  value="취소">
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
	fnDatePickerImg("complainDtStr");
	fnDatePickerImg("complainDtEnd");
	$('#SearchForm').find('#complainDtStr').val(fnGetToday(1,0));
	$('#SearchForm').find('#complainDtEnd').val(fnGetToday(-1,0));

	jsonComboForm("brofc", "ALL", null,"SearchForm", brofcLst); //점
	var choiceList = [{code:"reqDeptNm",codeName:"의뢰부서"}, {code:"reqUserNm",codeName:"의뢰자"}];
	jsonComboForm("choice", "CHOICE", null, "SearchForm", choiceList);
}

function popGrid(brofcLst){
	var columnLayout = [
	                    { dataField : "complainIdx",   headerText : "컴플레인IDX", visible : false } ,
	                    { dataField : "reqDeptNm",     headerText : "의뢰부서"} ,
	                    { dataField : "reqDeptCd",     headerText : "의뢰부서", visible : false} ,
	                    { dataField : "brofc",         headerText : "해당점",
		                      labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(brofcLst, value);
			                      }
	                    },
	                    { dataField : "reqUserId",     headerText : "의뢰자ID_사번", visible : false } ,
	                    { dataField : "reqUserNm",     headerText : "접수자" } ,
	                    { dataField : "complainDt",    headerText : "접수일자"} ,//컴플레인일자
	                    { dataField : "brandMstCd",    headerText : "브랜드마스터코드", visible : false} ,
	                    { dataField : "brandNm",       headerText : "브랜드명"} ,
	                    { dataField : "prdlstNm",      headerText : "품목명"}
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	showRowCheckColumn : true,// 체크박스 표시 설정
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop05Btn').click();
	});
}
function popEvent(){

	//조회
	$('#pop01Btn').click(function() {
//		var data = $("#SearchForm").serializeFormJSON();
    	fn_search_grid("cp/selectListComplain.lims","SearchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop05Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {prdlstNm:selectedItems[0].item.prdlstNm
					,brandNm:selectedItems[0].item.brandNm
					,reqDeptNm:selectedItems[0].item.reqDeptNm
					,complainIdx:selectedItems[0].item.complainIdx};

				getReturnValueComplain(returnValue);

			$('#pop06Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



