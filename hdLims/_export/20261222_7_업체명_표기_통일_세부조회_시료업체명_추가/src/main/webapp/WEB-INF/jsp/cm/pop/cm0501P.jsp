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
			<h6>의뢰목록 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd9p">의뢰번호</th>
			<td>
				<input type="text" id="reqNo" name="reqNo" class="wd60p"/>
			</td>
			<th class="wd8p">의뢰일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
			</td>
			<th class="wd8p">의뢰업체명</th>
			<td>
				<input type="text" id="entpNm" name="entpNm" class="wd60p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">제목</th>
			<td colspan="5">
				<input type="text" id="reqTitle" name="reqTitle" class="wd60p"/>
			</td>

				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>의뢰목록</h6>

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
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#SearchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#SearchForm').find('#reqDtEnd').val(fnGetToday(-1,0));
//	ajaxComboForm("reqDept", "L05", "null", "CHOICE", "SearchForm");
}

function initGrid(){
	var columnLayout = [
	                    { dataField : "reqVrtlYn",     headerText : "구분", width : "7%",
	                    	labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "Y") {
		            				return "포탈의뢰";
		            			} else if(value == "N") {
		            				return "림스의뢰";
		            			}
		            			return value;
		            		}
	                    } , //구분
	                    { dataField : "reqNo",         headerText : "의뢰번호", width : "7%",} ,
	                    { dataField : "reqTitle",      headerText : "의뢰제목", style:'tbLft'} ,
	                    { dataField : "reqDt",         headerText : "의뢰일자", width : "7%",} ,
	                    { dataField : "reqDeptNm",     headerText : "의뢰부서", width : "12%",} ,
	                    { dataField : "reqUserNm",     headerText : "의뢰담당자", width : "7%",} ,
	                    { dataField : "entpNm",        headerText : "의뢰업체명", width : "7%",}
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
		var data = $("#SearchForm").serializeFormJSON();
		data.srcMenuCd = '010100';
    	//fn_search_grid_data("/ar01/selectListReq.lims", "#popGrid_wrap", data);
		fn_search_grid_data("/ar09/selectListInputReq.lims", "#popGrid_wrap", data);
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {reqTitle:selectedItems[0].item.reqTitle
					,reqNo:selectedItems[0].item.reqNo};

				getReturnValueReCheck(returnValue);

			$('#pop03Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



