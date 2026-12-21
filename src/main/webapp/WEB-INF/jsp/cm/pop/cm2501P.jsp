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
			<h6>양식장 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>

		<form id="searchForm" name="searchForm">
		<input type="hidden" id="submitAllYn" name="submitAllYn" value="<c:out value='${submitAllYn}'/>" >
		<table class="tb02 mgT10 mgB20">
		<tr>
			<th class="wd20p">양식장명</th>
			<td>
				<input type="text" id="farmFishNm" name="farmFishNm" class="wd80p"/>
			</td>
			<th class="wd20p">지역</th>
			<td>
				<select id="farmFishArea" name="farmFishArea" class="wd80p"></select>
			</td>
			<th class="wd20p">구분</th>
			<td>
				<select id="farmFishSe" name="farmFishSe" class="wd80p"></select>
			</td>
	    </tr>
		</table>
		</form>

		<article class="subConStit">
			<h6>양식장 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn"  class="tbBtn">선택</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {

	ajaxComboForm("farmFishArea", "P26", "null", "ALLNAME", "searchForm");
	ajaxComboForm("farmFishSe",   "P27", "null", "ALLNAME", "searchForm");

	initGrid();
	initEvent();
});


function initGrid(){
	var columnLayout = [
	                    { dataField : "farmFishCd",    headerText : "양식장코드"} ,
	                    { dataField : "farmFishAreaNm",  headerText : "양식장지역"} , //양식장직역_P26
	                    { dataField : "farmFishSeNm",    headerText : "양식장구분"} , //양식장구분_P27
	                    { dataField : "farmFishNm",    headerText : "양식장명"} ,
	                    { dataField : "addrs",         headerText : "양식장주소"} ,
	                    { dataField : "etc",           headerText : "비고"}
	];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
		selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
		noDataMessage:"조회 목록이 없습니다."
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop02Btn').click();
	});
}
function initEvent(){
	var submitAllYn = $('#searchForm').find('#submitAllYn').val();
	//조회
	$('#pop01Btn').click(function() {
		var data = $("#SearchForm").serializeFormJSON();
    	fn_search_grid("/cm/selectListFarmFish.lims", "searchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {
				  farmFishCd:selectedItems[0].item.farmFishCd
				, farmFishNm:selectedItems[0].item.farmFishNm
			};

			getReturnValueFish(returnValue, submitAllYn);

			$('#pop03Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>