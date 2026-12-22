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
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/loginM.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.bxslider.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.loginM.js'/>"></script>
<!--[if lt IE 9]>
  <script src="js/html5shiv.js"></script>
  <script src="js/PIE.js"></script>
  <script src="js/respond.min.js"></script>
  <script src="https://css3-mediaqueries-js.googlecode.com/svn/trunk/css3-mediaqueries.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE8.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE9.js"></script>
  <![endif]-->
<title>포탈 로그인</title>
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

			<img class="loginLogo mgMnL24 mgB8" src="img/loginLogo02.png">

			<article class="loginBoxArea">


				<dl class="loginTit">
					<dt>
						<h4>체크리스트 모바일 로그인</h4>
					</dt>
					<dd>아이디와 비밀번호를 넣고 로그인 해주세요</dd>
				</dl>

				<form id="loginForm01" class="loginForm loginForm01" action="">
					<input type="text" name="userId" id="userId" Placeholder="Id">
					<input type="password" Placeholder="Password" maxlength="13" name="password" id="password">
					<input type="checkbox" id="idsave"><label for="chkBox01" class="chcLab"><span>ID 저장하기</span></label>
					<button type="button" onclick="loginChk();" class="mgT13">LOG-IN</button>
				</form>


			</article>
			<!-- 탭 컨텐츠 부분 끝 -->

			</article>

			<footer class="loginFooter"> COPYRIGHT@ 2016 HYUNDAI
				GREENFOOD ALL RIGHTS RESERVED </footer>

		</section>


	</div>

</body>
</html>