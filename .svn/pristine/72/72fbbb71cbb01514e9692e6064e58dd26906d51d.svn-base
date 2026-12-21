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
			<h6>견적목록 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
		<th class="wd10p">업체명</th>
	    <td>
	    	<input type="text" id="entpNm" name="entpNm"/>
	    </td>
	    <th class="wd10p">견적서명</th>
	    <td>
	   		<input type="text" id="estNm" name="estNm"/>
	    </td>
	    <th class="wd10p">등록일</th>
    	<td>
			<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
  	    </td>
				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>견적목록</h6>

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

	initSearch();
	initGrid();
	initEvent();
});

function initSearch(){
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
}

function initGrid(){
	var columnLayout = [
						{ dataField : "estIdx", headerText : "estIdx", width : 140 , visible : false},
						{ dataField : "estNm", headerText : "견적서명", width : 140 },
						{ dataField : "estDt", headerText : "견적일자", width : 140 },
						{ dataField : "estChrgNm", headerText : "견적신청인", width : 100 },
		            	{ dataField : "entpNm", headerText : "업체명"},
		            	{ dataField : "entpChrgTel", headerText : "연락처", width : 140 },
		            	{ dataField : "entpChrg", headerText : "담당자", width : 100 },
		            	{ dataField : "entpAddr", headerText : "소재지", width : 140 },
		            	{ dataField : "entpCeo", headerText : "대표자명", width : 100 },
		            	{ dataField : "entpTel", headerText : "전화번호", width : 140 },
		            	{ dataField : "entpRegNo", headerText : "영업허가_신고번호", width : 140 },
		            	{ dataField : "entpFax", headerText : "FAX", width : 100 },
		            	{ dataField : "estSum", headerText : "합계", width : 100 , visible : false}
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
function initEvent(){

	//조회
	$('#pop01Btn').click(function() {
    	fn_search_grid("ar/estSelect.lims","SearchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {estIdx:selectedItems[0].item.estIdx
					,estNm:selectedItems[0].item.estNm
					,estSum:selectedItems[0].item.estSum};

				getReturnValueEst(returnValue);

			$('#pop03Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



