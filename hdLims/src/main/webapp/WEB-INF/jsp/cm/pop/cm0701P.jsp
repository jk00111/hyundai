<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd60p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>브랜드 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="searchForm" name="searchForm">
			<input type="hidden" id="submitAllYn" name="submitAllYn" value="<c:out value='${submitAllYn}'/>" >
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th class="wd20p">해당점</th>
					<td>
						<select id="brofc" name="brofc" class="wd80p"></select>
					</td>
				    <th class="wd20p">브랜드명</th>
				    <td>
				    	<input type="text" id="brandNm" name="brandNm" class="wd80p" onkeyup="enterkey();"/>
				    </td>
			    </tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>브랜드 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn"  class="tbBtn">선택</button>
				<button type="button"  id="pop04Btn"  class="tbBtn">선택브랜드삭제</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {
	$('.popContent').css('left',"200px");

	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"P05"});
	var submitAllYn = $('#searchForm').find('#submitAllYn').val();
	jsonComboForm("brofc", "${session.brofc}", "ALLNAME","searchForm", brofcLst);

	initGrid();
	initEvent(submitAllYn);
});
//엔터키 이벤트
function enterkey(){
	if(window.event.keyCode == 13){
		$('#pop01Btn').click();
	}
}

function initGrid(){
	var columnLayout = [{
		dataField : "brofc",
		headerText : "점명",
		visible : false
	},{
		dataField : "brofcNm",
		headerText : "점명",
		width: "25%"
	},{
		dataField : "brandTeamSe",
		headerText : "브랜드팀구분",
		width: "25%"
	},{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		width: "25%",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "left"
	},{
		dataField : "banKnd",
		headerText : "영업의 종류",
		width: "25%"
	}];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	rowNumHeaderText:"번호",
		noDataMessage:"브랜드가 없습니다."
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop02Btn').click();
	});
}
function initEvent(submitAllYn){

	//조회
	$('#pop01Btn').click(function() {
		var data = $("#searchForm").serializeFormJSON();

    	//fn_search_grid_data("/ar01/selectListReq.lims", "#popGrid_wrap", data);
    	fn_search_grid("/cm/selectBrandList.lims", "searchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {
				  pBrandMstCd:selectedItems[0].item.brandMstCd
				, pBrandMstNm:selectedItems[0].item.brandNm
			};

			getReturnValueBrand(returnValue, submitAllYn);

			$('#pop03Btn').click();
		}
	});

	//선택브랜드삭제
	$('#pop04Btn').click(function() {
		if(confirm('선택한 브랜드를 삭제하시겠습니까?')){
			var returnValue = {
				  pBrandMstCd:null
				, pBrandMstNm:null
			};

			getReturnValueBrand(returnValue, submitAllYn);

			$('#pop03Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



