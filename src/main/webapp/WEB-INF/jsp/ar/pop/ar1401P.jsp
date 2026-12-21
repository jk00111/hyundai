<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>성적서 발행</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.pop.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.extend.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	popEvent();
});

function popEvent() {
	//발행
	$('#pop01Btn').click(function() {
		var reqNo = '${reqNo}';
		var pubRea = document.getElementById('pubRea').value;
		if(pubRea == null || pubRea == ''){
			alert('발행사유를 입력해주세요.');
			return false;
		}
		var data = $("#popForm").serializeFormJSON();
		var save = fnAjaxAction2("/ar/ar1401PSave.lims", JSON.stringify(data), 'POST');
		if(save > 0) {
			window.close();
    		rdArView(reqNo);
		}else{
			alert('에러가 발생했습니다.');
		}

	});

	//닫기
	$('#pop02Btn').click(function() {
		window.close();
	});
}
//성적서 발행
function rdArView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("/cm/rdArView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
}
</script>
</head>
<body>

<div id="popWrap" style="background-color: white;">
	<article class="subConStit">
		<h6>성적서 발행</h6>
	</article>
	<form id="popForm" name="popForm" onsubmit="return false;">
		<input type="hidden" id="reqNo"     name="reqNo"     value="<c:out value='${reqNo}'/>"  >

		<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd10p">발행자</th>
				<td class="wd18p">
					<c:out value='${sessionNm}' />
				</td>
				<th class="wd10p">발행일자</th>
				<td class="wd18p">
					<c:out value='${today}' />
				</td>
			</tr>
			<tr>
				<th>발행사유</th>
				<td colspan="3">
					<textarea id="pubRea" name="pubRea" style="min-height:100px;"></textarea>
				</td>
			</tr>
		</table>
	</form>

	<article class="subConStit">
		<div class="tbBtnBox">
			<button type="button" id="pop01Btn" class="tbBtn">발행</button>
			<input type="reset" id="pop02Btn" value="닫기">
		</div>
	</article>

</div>
<!-- 팝업 끝 -->



