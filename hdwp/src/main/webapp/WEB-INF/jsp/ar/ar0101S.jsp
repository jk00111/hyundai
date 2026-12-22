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
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/jquery-ui.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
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

		<section id="subConUpper">

			<div class="subConUpperInner">
				<img src="../img/logo02.png">
				<article class="subConTit mgL10">
					<h3>시험의뢰 가접수</h3>

				</article>


			</div>

		</section>


		<section class="subCon">

			<div class="subConInner wd100P">

				<article class="subRightCon wd100P mgL0">

					<div class="subRightConbox">

						<article class="subConStit">

							<h6>의뢰정보</h6>

							<div class="tbBtnBox">
								<button class="tbBtn">조회</button>
								<button class="tbBtn">등록</button>
							</div>

						</article>
						<!-- 테이블 시작 -->
						<article class="mgT16 mgB16">
							<table class="tb02">

								<tbody>
									<tr>
										<th>제목</th>
										<td><input type="text" name="" id=""></td>
										<th>의뢰부서</th>
										<td colspan="5"><input type="text" name="" id=""
											placeholder="식자재 사업부 농산구매팀 농산파트"> <input type="text"
											name="" id="" placeholder="백두산 대리"></td>
									</tr>

									<tr>
										<th>업체명</th>
										<td>
											<form>
												<input type="text" name="" id="">
												<button class="tbBtn">찾기</button>
											</form>
										</td>
										<th>담당자명</th>
										<td><input type="text" name="" id=""></td>
										<th>연락쳐</th>
										<td><input type="text" name="" id=""></td>
										<th>검사목적</th>
										<td><select>
												<option value="" selected="selected">rows 선택</option>
												<option value="10">rows 10</option>
												<option value="20">rows 20</option>
												<option value="30">rows 30</option>
												<option value="40">rows 40</option>
												<option value="50">rows 50</option>
												<option value="60">rows 60</option>
												<option value="70">rows 70</option>
												<option value="80">rows 80</option>
												<option value="90">rows 90</option>
												<option value="100">rows 100</option>
										</select></td>
									</tr>

									<tr>
										<th>대표자명</th>
										<td><input type="text" name="" id=""></td>
										<th>업체전화번호</th>
										<td><input type="text" name="" id=""></td>
										<th>업체FAX</th>
										<td><input type="text" name="" id=""></td>
										<th>영업허가/신고번호</th>
										<td><input type="text" name="" id=""></td>

									</tr>

									<tr>
										<th>의뢰일자</th>
										<td>
											<div class="dateBox dateBox1">
												<input type="text" id="datepicker1" />
											</div>
										</td>
										<th>업체소재지</th>
										<td colspan="5"><input type="text" name="" id=""></td>
									</tr>

									<tr>
										<th>요청사항</th>
										<td colspan="7"><textarea name="" id="" cols="30"
												rows="3" placeholder="의뢰테이블 특이사항 필드"></textarea></td>
									</tr>

								</tbody>

							</table>

						</article>




						<article class="subConStit">

							<h6>사료정보</h6>

							<div class="tbBtnBox">
								<label class="mgR10"><input type="text"> 개</label>
								<button class="tbBtn">시료복사</button>
								<button class="tbBtn">시료추가</button>
								<button class="tbBtn">삭제</button>
							</div>

						</article>

						<!-- 테이블 시작 -->
						<article class="mgT16">


							<table class="tb01">
								<thead>
									<tr>
										<th>번호</th>
										<th>시료명</th>
										<th>시료유형</th>
										<th>시료량</th>
										<th>유통기한</th>
										<th>제조일/포장일</th>
										<th>비고</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>212</td>
										<td>신규임상</td>
										<td>신규임상과제 등록 완료</td>
										<td>신규임상</td>
										<td>신규임상과제</td>
										<td>관리자</td>
										<td>2015.12.07</td>
									</tr>

									<tr>
										<td>212</td>
										<td>신규임상</td>
										<td>신규임상과제 등록 완료</td>
										<td>신규임상</td>
										<td>신규임상과제</td>
										<td>관리자</td>
										<td>2015.12.07</td>
									</tr>

									<tr>
										<td>212</td>
										<td>신규임상</td>
										<td>신규임상과제 등록 완료</td>
										<td>신규임상</td>
										<td>신규임상과제</td>
										<td>관리자</td>
										<td>2015.12.07</td>
									</tr>

									<tr>
										<td>212</td>
										<td>신규임상</td>
										<td>신규임상과제 등록 완료</td>
										<td>신규임상</td>
										<td>신규임상과제</td>
										<td>관리자</td>
										<td>2015.12.07</td>
									</tr>
								</tbody>
							</table>
						</article>
						<!-- 테이블 끝 -->
						<article class="subConStit mgT16">

							<span class="ftSz13">시험·검사결과에 대해 당연구소의 잘못인 경우 고객피해에 대해 손해배상책임을 집니다.
	                         	                   시료 반환이나 KOLAS성적서가 필요하신 경우 요청사항에 기재 바랍니다.</span>

							<div class="tbBtnBox">
								<button class="tbBtn">저장</button>
							</div>

						</article>

					</div>
		</section>
		<!-- 컨텐츠박스 끝-->

	</div>
</body>
</html>