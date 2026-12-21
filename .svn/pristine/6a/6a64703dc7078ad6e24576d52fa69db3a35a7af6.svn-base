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
				<h6>결과입력 진행상황</h6>
			</article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<input type="hidden" id="reqNo"    name="reqNo"     value="<c:out value='${arItmVO.reqNo}'/>"  >
				<input type="hidden" id="brofcId"  name="brofcId"   value="<c:out value='${arItmVO.brofcId}'/>"  >
				<input type="hidden" id="rstId"    name="labDeptCd" value="<c:out value='${labDeptCd}'/>"  >
				<input type="hidden" id="rstId"    name="rstId"     value="<c:out value='${userId}'/>"  >
				<input type="hidden" id="rstNm"    name="rstNm"     value="<c:out value='${userNm}'/>"  >
				<input type="hidden" id="popNum"   name="popNum"    value="<c:out value='${arItmVO.popNum}'/>"  >

			</form>

			<div id="popGrid_wrap" class="gridResize wd100P"></div>

			<article class="subConStit">
				<div class="tbBtnBox">
					<c:if test="${arItmVO.popNum == 1}">
						<button type="button" id="pop01Btn" class="tbBtn">결재상신</button>
					</c:if>
					<c:if test="${arItmVO.popNum == 2}">
						<button type="button" id="pop02Btn" class="tbBtn">분석취소</button>
					</c:if>
					<input type="reset" id="pop03Btn" value="닫기">
				</div>
			</article>

		</div>
		<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">

$(document).ready(function() {
	$('.popContent').css('left',"250px");
	popGrid();
	popEvent();
	fn_search_grid("/ar09/selectListRstIntStats.lims", "searchForm", "#popGrid_wrap");
});

function popGrid(){
	var columnLayout = [
						{ dataField : "reqNo",         headerText : "의뢰번호", visible : false} ,
						{ dataField : "rstId",         headerText : "담당자Id", visible : false} ,
						{ dataField : "rstNm",         headerText : "담당자"} ,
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
						}
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
		selectionMode : "multipleCells"
	});
}

function popEvent() {

	// 결과입력확인
	$('#pop01Btn').click(function() {
		var data = $('#searchForm').serializeFormJSON();
		var result = fnAjaxAction2("/ar09/updateRstIntCheck.lims", JSON.stringify(data), 'POST');
		if(result.message == "NOT END ITMJDG"){
			alert('해당 의뢰건의 시험항목 중 결과값/판정이 입력되지 않은 건이 있습니다.');
			$('#pop03Btn').click();
		}else if(result.message == "SUCESS"){
			alert('결과확인 되었습니다.');
			fn_search_grid("/ar09/selectListRstIntStats.lims", "searchForm", "#popGrid_wrap");
		}else if(result.message == "REQ_SUM"){
			alert('해당 의뢰 진행상황이 결과취합으로 변경되었습니다.');
			if(typeof popRstStateReturn() === 'function') popRstStateReturn();
			$('#pop03Btn').click();
		}else if(result.message == "REQ_APPR"){
			alert('해당 의뢰 진행상황이 결재요청으로 변경되었습니다.');
			if(typeof popRstStateReturn() === 'function') popRstStateReturn();
			$('#pop03Btn').click();
		}else if(result.message == "NOT CMT"){
			alert('부적합인 시료가 있으므로 분석의견(조치사항)을 입력해주세요.');
			$('#pop03Btn').click();
		}
		//audit
		fnAuditTrail( "","","",JSON.stringify(data),"결과입력>결과입력확인","");
	});

	// 반려
	$('#pop02Btn').click(function() {
		var rstNm = $('#searchForm').find('#rstNm').val();
		if(confirm(' '+rstNm+'님이 입력한 결과값이 초기화되고 분석항목설정 상태로 변경됩니다. 취소하시겠습니까.')){
			var data = $('#searchForm').serializeFormJSON();

			var result = fnAjaxAction2("/ar09/rstIntReJect.lims", JSON.stringify(data), 'POST');
			if(result.message == "SUCESS"){
				alert('분석취소되었습니다.');
				fn_search_grid("/ar09/selectListRstIntStats.lims", "searchForm", "#popGrid_wrap");
			}else if(result.message == "ALL REJECT"){
				alert('해당의뢰가 분석항목설정으로 변경되었습니다.');
				if(typeof popRstStateReturn() === 'function') popRstStateReturn();
				$('#pop03Btn').click();
			}


		}
		//audit
		fnAuditTrail( "","","",JSON.stringify(data),"결과입력>반려","");
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



