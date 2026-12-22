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
<link rel="stylesheet" href="<c:url value='/css/jquery-ui.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/basicM.js'/>"></script>

<!--[if lt IE 9]>
<script src="js/html5shiv.js"></script>
<script src="js/PIE.js"></script>
<script src="js/respond.min.js"></script>
<script src="https://css3-mediaqueries-js.googlecode.com/svn/trunk/css3-mediaqueries.js"></script>
<script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE8.js"></script>
<script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE9.js"></script>
<![endif]-->
</head>
<body>
<!-- 팝업 배경 시작 -->
<div class="popup_bg"></div>
<!-- 팝업 배경 끝 -->
<!-- 팝업 wrap 시작 -->
<section class="popupWrap">
    <!-- 팝업 시작 -->
    <!-- 팝업 세로는 자동지정이지만, 가로는 지정해줘야한다. wd00의 00은 픽셀 사이즈 1~100은 1단위, 1000은 10단위-->
    <!-- popup01은 popup-button01에 맞추는등, 숫자를 맞춰준다 -->
    <div class="popup popup01 wd100p">

                            <!-- 팝업 내부 컨텐츠 시작 -->
                                <h6>POPUP01</h6>

                                <table class="tb01 mgT10 mgB10">
                                    <thead>
                                        <tr>
                                            <th class="wd40">번호</th>

                                            <th class="wd90">작성자</th>
                                            <th class="wd90">작성일</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>212</td>
                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                    </tbody>
                                </table>

<article class="mgCt">
<button class="tbBtn">등록</button>
<input type="reset" value="취소">
</article>

                            <!-- 팝업 내부 컨텐츠 끝 -->

    </div>
    <!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->


<!-- 팝업 wrap 시작 -->
<section class="popupWrap">
    <!-- 팝업 시작 -->
    <!-- 팝업 세로는 자동지정이지만, 가로는 지정해줘야한다. wd00의 00은 픽셀 사이즈 1~100은 1단위, 1000은 10단위-->
    <!-- popup01은 popup-button01에 맞추는등, 숫자를 맞춰준다 -->
    <div class="popup popup02 wd100p">

                            <!-- 팝업 내부 컨텐츠 시작 -->
                                <h6>POPUP02</h6>

                                <table class="tb01 mgT10">
                                    <thead>
                                        <tr>
                                            <th class="wd40">번호</th>

                                            <th class="wd90">작성자</th>
                                            <th class="wd90">작성일</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>212</td>
                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                        <tr>
                                            <td>212</td>

                                            <td>관리자</td>
                                            <td>2015.12.07</td>
                                        </tr>
                                    </tbody>
                                </table>


                            <!-- 팝업 내부 컨텐츠 끝 -->

    </div>
    <!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->


<div id="wrap">

<header class="mainHeader psR">
<span>점검안내</span>

<div class="disIb fR mgR10">
<button class="tbBtn">버튼1</button>
<button class="tbBtn">버튼2</button>
<button class="tbBtn">버튼3</button>
</div>
</header>


<section class="mainLst">

<article class="mainConArea">

<h6>기본정보</h6>

<table class="tb02 mgT10 mgB10">
  <tr>
    <th>기간설정</th>
    <td>운영3팀
    </td>
    <th>진행상황</th>
    <td>현대그린푸드
    </td>
  </tr>

  <tr>
 <th>선택</th>
    <td colspan="3">
    (주)현대그린푸드본사
</td>
    </tr>
  <tr>

      <th>해당점</th>
    <td colspan="3">
    <input type="text" name="" id=""><button class="mgL5 tbBtn popup-button popup-button01">버튼</button>
    </td>
  </tr>

    <tr>
 <th>선택</th>
    <td colspan="3">
                                    <div class="dateBox dateBox1">
                                        <input type="text" id="datepicker1" />
                                    </div>
                                         </td>
    </tr>
  <tr>

  <tr>
 <th>선택</th>
    <td colspan="3">
</td>
    </tr>
  <tr>

    <tr>
 <th>선택</th>
    <td colspan="3">
    <textarea name="" id="" cols="10" rows="2" class="hei60 mgT3"></textarea>
</td>
    </tr>
</table>

<button class="tbBtn hei30 lh30 wd100p mgB10">상세보기</button>

<h6>기본정보</h6>

<table class="tb02 mgT10 mgB10">
  <tr>
    <th>기간설정</th>
    <td>
    <form>
<label><input type="radio" name="radio" id=""> 상</label>
<label><input type="radio" name="radio" id=""> 중</label>
<label><input type="radio" name="radio" id=""> 하</label>
</form>
    </td>
  </tr>

  <tr>
 <th>선택</th>
    <td colspan="3">
<button class="tbBtn popup-button popup-button01">팝업열기</button>
</td>
    </tr>
  <tr>

      <th>해당점</th>
    <td>
    <button class="tbBtn popup-button popup-button02">팝업열기</button>

    </td>
  </tr>

</table>

<h6>기본정보</h6>

<table class="tb02 mgT10 mgB10">
  <tr>
    <th>기간설정</th>
    <td>
    No
    </td>
  </tr>

    <tr>
    <th>기간설정</th>
    <td>
    선반대, 작업대 내 / 외부 이물질, 먼지
    </td>
  </tr>

  <tr>
 <th>선택</th>
    <td colspan="3">
<img src="../img/loginPassIco_on.png" alt="" widht="30" height="30">
</td>
    </tr>
  <tr>

      <th>해당점</th>
    <td>
<img src="../img/loginPassIco_on.png" alt="" widht="30" height="30">

    </td>
  </tr>

</table>

</article>

</section>



</div>

 </body>
</html>
