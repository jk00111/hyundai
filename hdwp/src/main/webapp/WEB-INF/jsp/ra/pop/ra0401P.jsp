<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>상세보기</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initEvent();
});

function initEvent() {
	//저장
	$('#ra0401Btn01').click(function (){
		var data = $("#reqCmtForm").serializeFormJSON();
		var retVal = fnAjaxAction2("updateReqCmt.hdwp", JSON.stringify(data), 'POST');
		alert('저장되었습니다.');
		window.close();
	});

	//닫기
	$('#ra0401Btn02').click(function (){
		window.close();
	});

}


</script>
</head>
<body>

	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>분석의견</h6>
		</article>
		<form id="reqCmtForm" name="reqCmtForm" onsubmit="return false;">
			<input type="hidden" id="reqNo"     name="reqNo"     value="<c:out value='${reqNo}'/>"  >
			<input type="hidden" id="cmtSe"     name="cmtSe"     value="<c:out value='${cmtSe}'/>"  >

			<table class="tb02 mgT10 mgB20">
				<tr>
					<th>코멘트(담당 연구원)</th>
					<td>
						<textarea id="chrgCmt" name="chrgCmt" disabled="disabled" style="min-height:100px;"><c:out value='${reqCmtVO.chrgCmt}'/></textarea>
					</td>
				</tr>
				<tr>
					<th>코멘트(품질 책임자)</th>
					<td>
						<textarea id="qultCmt" name="qultCmt" disabled="disabled" style="min-height:100px;"><c:out value='${reqCmtVO.qultCmt}'/></textarea>
					</td>
				</tr>
				<tr>
					<th>코멘트(연구소장)</th>
					<td>
						<textarea id="chifCmt" name="chifCmt" disabled="disabled" style="min-height:100px;"><c:out value='${reqCmtVO.chifCmt}'/></textarea>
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
				<button type="button" id="ra0401Btn01" class="tbBtn">저장</button>
				<button type="button" id="ra0401Btn02" class="tbBtn">닫기</button>
				</div>
			</article>
	</div>

</body>