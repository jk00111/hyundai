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
				<h6>분석의견</h6>
			</article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<input type="hidden" id="apprId"    name="apprId"     value="<c:out value='${apprId}'/>"  >
				<input type="hidden" id="apprId"    name="apprSeq"     value="<c:out value='${apprSeq}'/>"  >
				<input type="hidden" id="apprNo"    name="apprNo"     value="<c:out value='${apprNo}'/>"  >
				<input type="hidden" id="reqNo"     name="reqNo"     value="<c:out value='${reqNo}'/>"  >
				<input type="hidden" id="cmtSe"     name="cmtSe"     value="<c:out value='${cmtSe}'/>"  >
				<input type="hidden" id="reqJdg"    name="reqJdg"     value="<c:out value='${reqJdg}'/>"  >
				<input type="hidden" id="apprDtlCount" name="apprDtlCount" value="<c:out value='${apprDtlCount}'/>" >
				<input type="hidden" id="rsfcSe" name="rsfcSe" value="<c:out value='${rsfcSe}'/>" >

				<table class="tb02 mgT10 mgB20">
					<tr>
						<th>코멘트</th>
						<td>
							<textarea id="chrgCmt" name="chrgCmt" style="min-height:100px;"><c:out value='${reqCmtVO.chrgCmt}'/></textarea>
						</td>
					</tr>
					<tr>
						<th>코멘트(품질 책임자)</th>
						<td>
							<textarea id="qultCmt" name="qultCmt" style="min-height:100px;"><c:out value='${reqCmtVO.qultCmt}'/></textarea>
						</td>
					</tr>
					<tr>
						<th>코멘트(연구소장)</th>
						<td>
							<textarea id="chifCmt" name="chifCmt" style="min-height:100px;"><c:out value='${reqCmtVO.chifCmt}'/></textarea>
						</td>
					</tr>
					<tr>
						<th>조치사항</th>
						<td>
							<textarea id="managtCmt" name="managtCmt" style="min-height:100px;"><c:out value='${reqCmtVO.managtCmt}'/></textarea>
						</td>
					</tr>
				</table>
			</form>

			<article class="subConStit">
				<div class="tbBtnBox">
					<c:if test="${cmtSe ne 6}">
						<button type="button" id="pop01Btn" class="tbBtn">저장</button>
						<button type="button" id="pop03Btn" class="tbBtn">코멘트 저장</button>
					</c:if>
					<input type="reset" id="pop04Btn" value="닫기">
				</div>
			</article>

		</div>
		<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">

$(document).ready(function() {
	$('.popContent').css('left',"250px");
	var cmtSeVal = $('#searchForm').find('#cmtSe').val();
	var rsfcSe = $('#searchForm').find('#rsfcSe').val();
	var showId = null;
	//alert(cmtSeVal);
	$('#pop01Btn').hide();
	switch(cmtSeVal){
		case "1": // 담당
			showId = "chrgCmt";
			$('#pop01Btn').show();
			$('#pop01Btn').html('결과취합확인');
			break;
		case "2": // 최종 : 소장, 최종-1 : 품책
			//alert(rsfcSe);
			var apprNo = parseInt($.trim($('#searchForm').find('#apprNo').val()));
			var apprDtlCount = parseInt($.trim($('#searchForm').find('#apprDtlCount').val()));
			showId = (rsfcSe==='L30004')?"chifCmt":(rsfcSe==='L30003')?"qultCmt":"chrgCmt";
			break;
		case "3": // 소장
			showId = "chifCmt";
			break;
		case "4": // 조치사항
			showId = "managtCmt";
			break;
		case "5": // 반려
			var apprNo = parseInt($.trim($('#searchForm').find('#apprNo').val()));
			var apprDtlCount = parseInt($.trim($('#searchForm').find('#apprDtlCount').val()));
			showId = (rsfcSe==='L30004')?"chifCmt":(rsfcSe==='L30003')?"qultCmt":"chrgCmt";
			//alert("apprNo:"+apprNo + "apprDtlCount:" + apprDtlCount + "showId:" + showId);
			$('#pop01Btn').show();
			$('#pop01Btn').html('반려');
			break;
		case "7": // 승인
			//alert(rsfcSe);
			var apprNo = parseInt($.trim($('#searchForm').find('#apprNo').val()));
			var apprDtlCount = parseInt($.trim($('#searchForm').find('#apprDtlCount').val()));
			showId = (rsfcSe==='L30004')?"chifCmt":(rsfcSe==='L30003')?"qultCmt":"chrgCmt";
			$('#pop01Btn').show();
			$('#pop01Btn').html('승인');
			break;
		case "6": // 단순조회
			showId = "not";
		default:break;
	}
	$('#searchForm').find('textarea').not('#'+showId).prop('disabled','disabled');

	popEvent(cmtSeVal);
});



function popEvent(cmtSeVal) {
	//저장
	$('#pop01Btn').click(function() {
		var data = $('#searchForm').serializeFormJSON();
		var result = fnAjaxAction2("/ar12/saveReqCmtAppr.lims", JSON.stringify(data), 'POST');
		if(result.message == 'SUCESS'){
			var sCmtSe = Number($("#cmtSe").val());
			switch (sCmtSe) {
			case 7:
				alert("승인완료되었습니다.");
				fnAuditTrail( "","","",JSON.stringify(data),"분석결과결재>승인","");
				break;
			case 5:
				alert("반려되었습니다.");
				fnAuditTrail( "","","",JSON.stringify(data),"분석결과결재>반려","");
				break;
			case 1:
				alert("확인되었습니다.");
				fnAuditTrail( "","","",JSON.stringify(data),"점담당확인>확인","");
				break;
			default:
				break;
			}
			if(typeof popReqCmtReturn() === 'function') popReqCmtReturn();
			$('#pop04Btn').click();
		}
	});

	//코멘트 저장
	$('#pop03Btn').click(function() {
		var data = $('#searchForm').serializeFormJSON();
		var result = fnAjaxAction2("/ar12/saveReqCmt.lims", JSON.stringify(data), 'POST');
		if(result.message == 'SUCESS'){
			alert("코멘트가 저장 되었습니다.");
		}

	});
}

</script>
<!-- 팝업 wrap 끝 -->
</section>



