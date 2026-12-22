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
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.login.js'/>"></script>
<script type="text/javascript">
var message = '${message}';
if(!fnIsEmpty(message) && message == 'noUser'){
	alert('사용자 정보가 없습니다.');
}
//추가(h-art에서 바로 접속시에도 1회/3개월 비밀번호 변경)
var userId = '${userId}';
var password = '${password}';
if(!fnIsEmpty(message) && message == 'PASSWROD_CHANGE'){
	alert('비밀번호를 변경해주세요.');
	gfncShowWindow("/accTermsPop.hdwp?userId="+userId, "이용약관확인", 810, 600, "scrollbars=yes", null);
}
//추가 끝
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
<!--[if lt IE 9]>
  <script src="js/html5shiv.js"></script>
  <script src="js/PIE.js"></script>
  <script src="js/respond.min.js"></script>
  <script src="https://css3-mediaqueries-js.googlecode.com/svn/trunk/css3-mediaqueries.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE8.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE9.js"></script>
  <![endif]-->
<title>통합위생관리시스템</title>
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
		<img class="loginLogo mgL17 mgB12" src="img/loginLogo02.png">
		<article class="loginBoxArea">
			<!-- 탭 메뉴 부분 시작 -->
			<div id="tab" class="tab tab01">
				<ul>
					<li id="tab_menu1" class="port_back tab_menu tab_menu1">H.LIMS 로그인</li>
					<li id="tab_menu2" class="tab_menu tab_menu2">시험의뢰</li>
				</ul>
			</div>
			<!-- 탭 메뉴 부분 끝 -->

			<!-- 탭 컨텐츠 부분 시작 -->
			<article class="tab_list">
				<div class="tab_sub1 tab_sub">
					<dl class="loginTit">
						<dt class="loginTitDt01">
							<h3>MEMBER LOGIN</h3>
						</dt>
						<dt class="loginTitDt02">
							<h3>체크리스트 모바일 로그인</h3>
						</dt>
						<dd>아이디와 비밀번호를 넣고 로그인 해주세요</dd>
					</dl>

					<form id="loginForm01" name="loginForm01" class="loginForm loginForm01" action="">
						<input type="hidden" name="logMessage" id="logMessage"/>
						<input type="text" name="userId" id="userId" Placeholder="Id">
						<input type="password" Placeholder="Password" maxlength="100" name="password" id="password" class="password">
						<input type="checkbox" id="idsave" class="mgMnL15"><label for="idsave" class="chcLab"><span>ID 저장하기</span></label>
						<button type="button" onclick="loginChk();" class="mgT13">LOG-IN</button>
					</form>

				</div>
				<div class="tab_sub2 tab_sub">
					<dl class="loginTit">
						<dt>
							<h3>MEMBER LOGIN</h3>
						</dt>
							<dd>이름과 전화번호 끝 4자리를 넣고 로그인 해주세요</dd>
						</dl>

						<form id="loginForm02" name="loginForm02" class="loginForm loginForm02" action="">
							<input type="hidden" name="logMessage" id="logMessage"/>
							<input type="text" name="userNm" id="userNm" Placeholder="이름을 입력해주세요"/>
							<input type="password" name="mobileTel" id="mobileTel" class="pwMobile"
								Placeholder="전화번호 끝 4자리를 입력해주세요 (예:1234)">
							<button type="button" onclick="loginChk2();">LOG-IN</button>
						</form>
					</div>
				</article>
				<!-- 탭 컨텐츠 부분 끝 -->

			</article>

			<footer class="loginFooter">
			COPYRIGHT@ 2016 HYUNDAI GREENFOOD ALL RIGHTS RESERVED
				<div style="text-align:left; font-size: 12px; font-family:'NanumGothic'">● 담당자 연락처</div>
				<div style="text-align:left; font-size: 12px; font-family:'NanumGothic'">- 현대그린푸드 식품안전실 이은이 책임연구원 (031 - 525 - 2160)</div>
				<div style="text-align:left; font-size: 12px; font-family:'NanumGothic'">- 아이디는 사번, 초기비밀번호는 '0000'입니다.</div>
				<div style="text-align:left; font-size: 12px; font-family:'NanumGothic'">- 1280 X 1024 해상도에 최적화 되어 있습니다.</div>
				<div style="text-align:left">
					<a class="loginAlink" href="https://support.microsoft.com/ko-kr/help/17621/internet-explorer-downloads" target="_blank">
					 - 익스플로러 10이상 사용을 권장합니다.</a>
				</div>
			</footer>
		</section>

	</div>

</body>
</html>