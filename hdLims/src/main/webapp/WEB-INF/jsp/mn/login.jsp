<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="Author" content="RyuJiHyun">
<meta name="Keywords" content="">
<meta name="Description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/login.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.bxslider.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.login.js'/>"></script>
<script type="text/javascript">
var message = '${message}';

if(!fnIsEmpty(message) && message == 'noUser'){
	alert('사용자 정보가 없습니다.');
}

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

<title>실험실정보관리시스템</title>
</head>
<body>

	<div id="wrap">
		<div id="Slider">
			<ul class="visualSlider">
				<li><div class="visualImg visualImg01"></div></li>
				<li><div class="visualImg visualImg02"></div></li>
				<li><div class="visualImg visualImg03"></div></li>
			</ul>
		</div>

		<section class="loginWrap">

			<img class="loginLogo mgL17 mgB12" src="img/loginLogo02.png" />

			<article class="loginBoxArea">
				<div class="tab_sub1 tab_sub">
					<dl class="loginTit">
						<dt>
							<h3>H-LIMS 실험실 정보관리시스템</h3>
						</dt>
						<dd>식품위생연구소 임·직원만 접속 가능합니다</dd>
					</dl>

				    <form id="loginForm01" name="loginForm01" class="loginForm loginForm01" action="">
				    	<input type="text" name="userId" id="userId" Placeholder="Id">
				      	<input type="password" Placeholder="Password" maxlength="13" name="password" id="password">
				      	<input type="checkbox" id="idsave" class="mgMnR15"><label for="idsave" class="chcLab"><span>ID 저장하기</span></label>
				      	<button type="button" onclick="loginChk();" class="mgT13">LOG-IN</button>
				    </form>
				</div>

			</article>
			<!-- 탭 컨텐츠 부분 끝 -->

			<footer class="loginFooter"> COPYRIGHT@ 2016 HYUNDAI
				GREENFOOD ALL RIGHTS RESERVED </footer>

		</section>

	</div>

</body>
</html>