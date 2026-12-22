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

	$('#inFoForm').find('input:checkBox').click(function(){
		if($(this).prop('checked')){
			$(this).val('Y');
		}else{
			$(this).val('N');
		}
	});

	//저장
	$('#btn01').click(function (){
		var data = $("#inFoForm").serializeFormJSON();
		if(formValidationCheck("inFoForm")){
			//return false;
		}else if(data.newPassword != data.checkPassword){
			alert("새 비밀번호를 확인란과 동일하게 입력해주세요.");
			return false;
		}else{
			var retVal = fnAjaxAction2("/updateAccTerms.hdwp", JSON.stringify(data), 'POST');
			if(retVal == 'notMatchPw'){
				alert('비밀번호가 잘못 입력되었습니다.');
			}else if(retVal = 'success'){
				alert('비밀번호가 변경되었습니다.');
				window.close();
			}
		}
	});

	//닫기
	$('#btn02').click(function (){
		window.close();
	});

}


</script>
</head>
<body>

	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>비밀번호변경</h6>
		</article>
		<form id="inFoForm" name="inFoForm" onsubmit="return false;">
			<input type="hidden" id="userId" name="userId" value='<c:out value="${userId}" />'>
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th class="ensTh">기존 비밀번호</th>
					<td>
						<input type="password" id="configPassword" name="configPassword" class="wd100p inputCheck">
					</td>
				</tr>
				<tr>
					<th class="ensTh">새 비밀번호</th>
					<td>
						<input type="password" id="newPassword" name="newPassword" class="wd100p inputCheck">
					</td>
				</tr>
				<tr>
					<th class="ensTh">비밀번호 확인</th>
					<td>
						<input type="password" id="checkPassword" name="checkPassword" class="wd100p inputCheck">
					</td>
				</tr>
			</table>
		</form>
		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button" id="btn01" class="tbBtn">저장</button>
				<button type="button" id="btn02" class="tbBtn">닫기</button>
			</div>
		</article>
	</div>

</body>