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
				<h6>결재상신일자 상세보기</h6>
			</article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<input type="hidden" id="reqNo"    name="reqNo"     value="<c:out value='${arReqVO.reqNo}'/>"  >
			</form>

			<div id="popGrid_wrap" class="gridResize wd100P"></div>

			<article class="subConStit">
				<div class="tbBtnBox">
					<input type="reset" id="pop03Btn" value="닫기">
				</div>
			</article>

		</div>
		<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">

$(document).ready(function() {
	$('.popContent').css('left',"200px");
	popGrid();
	popEvent();
	fn_search_grid("/ar15/selectListApprRgtDtl.lims", "searchForm", "#popGrid_wrap");
});

function popGrid(){
	var columnLayout = [
						{ dataField : "reqNo",        headerText : "의뢰번호", visible : false} ,
						{ dataField : "rstId",        headerText : "결과등록자ID", visible : false} ,
						{ dataField : "rstNm",      headerText : "담당자"} ,
						{ dataField : "rstCnfmYn",         headerText : "결과진행상황",
							labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
								var labl = null;
								switch(value){
									case null:
										labl = "결과입력중";
										break;
									case "N":
										labl = "결과입력중";
										break;
									case "Y":
										labl = "결과확인";
										break;
									case "R":
										labl = "반려";
										break;
									default: break;
								}
						     	return labl;
						    }
						} ,
						{ dataField : "apprRgtDate",    headerText : "결재상신일자"}
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:"100px"
	});
}

function popEvent() {


}
</script>
<!-- 팝업 wrap 끝 -->
</section>



