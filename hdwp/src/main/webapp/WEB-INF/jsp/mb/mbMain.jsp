<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="Author" content="RyuJiHyun">
<meta name="Keywords" content="">
<meta name="Description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>Main</title>

<link rel="stylesheet" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/basicM.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/theme.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
<%-- <script type="text/javascript" src="<c:url value='/js/basicM.js'/>"></script> --%>

<script type="text/javascript" >
$(document).ready(function() {
	initBtnEvent();
});
function initBtnEvent () {
	$('#mbBtn01').click(function () {
		if('${session.labSeYn}' != 'Y' && fnIsEmpty('${session.brofc}')) {
			alert("사용자정보에 점 정보를 먼저 등록해주세요");
			return;
		}
		location.href = 'mbSub01I.hdwp';
	});
	$('#mbBtn02').click(function () {
		if('${session.labSeYn}' != 'Y' && fnIsEmpty('${session.brofc}')) {
			alert("사용자정보에 점 정보를 먼저 등록해주세요");
			return;
		}
		location.href = 'mbSub01S.hdwp';
	});
}
/**
 * @설명 : 입력값이 Null이거나 빈값인지 체크한다.
 */
function fnIsEmpty(inVal) {
	if (new String(inVal).valueOf() == "undefined")
		return true;
	if (inVal == null)
		return true;

	var v_ChkStr = new String(inVal);

	if (v_ChkStr == null)
		return true;
	if (v_ChkStr.toString().length == 0)
		return true;
	return false;
}
</script>
</head>
<body>

<div id="wrap">

<header class="mainHeader">
<span>체크리스트</span>
<!--
<div class="disIb fR mgR10">
<button id="btnTest" class="tbBtn">버튼1</button>
<button class="tbBtn">버튼2</button>
<button class="tbBtn">버튼3</button>
</div>
 -->
</header>
<section class="mainLst">
  <ul class="mainNav">
    <li id="mbBtn01">체크리스트 등록</li>
    <li id="mbBtn02">체크리스트 조회</li>
  </ul>

  <div class="logoMb psA psB0 psMd psCt mgT330"> <span class="psR psT40 ftSz18">체크리스트 점검</span> </div>

</section>



</div>
 </body>
</html>