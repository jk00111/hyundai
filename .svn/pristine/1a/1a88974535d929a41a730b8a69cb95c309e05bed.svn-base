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
				<h6>결재 상세보기</h6>
			</article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<input type="hidden" id="reqNo"    name="reqNo"     value="<c:out value='${arReqVO.reqNo}'/>"  >
				<input type="hidden" id="apprId"   name="apprId"    value="<c:out value='${arReqVO.apprId}'/>"  >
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
	fn_search_grid("/ar13/selectListRstApprDtl.lims", "searchForm", "#popGrid_wrap");
});

function popGrid(){
	var columnLayout = [
						{ dataField : "apprId",        headerText : "결재ID", visible : false} ,
						{ dataField : "apprSeq",       headerText : "결재Seq", visible : false} ,
						{ dataField : "apprNo",        headerText : "결재No", visible : false} ,
						{ dataField : "rsfcSeNm",      headerText : "직책", style : "tbLft"} ,
						{ dataField : "apprUserNm",    headerText : "승인자"} ,
						{ dataField : "substNm",       headerText : "대리자"} ,
						{ dataField : "prosStateNm",   headerText : "진행현황"},
						{ dataField : "apprDtlCount",  headerText : "결재총단계", visible : false},
						{ dataField : "apprDegree",    headerText : "결재단계",
							renderer : {
								type : "BarRenderer",
								min : 0,
								max : 100,
								style : "my-custom-bar",
								showLabel: false
							},
							expFunction : function(rowIndex, columnIndex, item, dataField) {
								return Number(item.apprDegree/Number(item.apprDtlCount) * 100);
							},
							showLabel: false
						},
						{ dataField : "degree",        headerText : "차수",
							labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
								return item.apprNo+' / '+Number(item.apprDtlCount)
							}
						},
						{ dataField : "apprDt",  headerText : "승인일자"} ,//질의제목
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:"100px"
	});
}

function popEvent() {

	// 결과입력확인
	$('#pop01Btn').click(function() {

	});
	// 반려
	$('#pop02Btn').click(function() {
		var rstNm = $('#searchForm').find('#rstNm').val();
		if(confirm('해당 의뢰의 '+rstNm+'님이 입력한 항목의 결과값/판정이 초기화됩니다. 반려하시겠습니까.')){
			var data = $('#searchForm').serializeFormJSON();

			var result = fnAjaxAction2("/ar09/rstIntReJect.lims", JSON.stringify(data), 'POST');
			if(result.message == "SUCESS"){
				alert('반려되었습니다.');
				fn_search_grid("/ar09/selectListRstIntStats.lims", "searchForm", "#popGrid_wrap");
			}else if(result.message == "ALL REJECT"){
				alert('해당 의뢰 진행상황이 실험배정반려로 변경되었습니다.');
				if(typeof popRstStateReturn() === 'function') popRstStateReturn();
				$('#pop03Btn').click();
			}


		}

	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



