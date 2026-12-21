<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>실험실정보관리시스템</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/main.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/jquery-ui.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/underscore-min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.form.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.matchHeight.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/main.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.extend.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.pop.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
 <!--[if lt IE 9]>
	<script src="js/html5shiv.js"></script>
  	<script src="js/PIE.js"></script>
  	<script src="js/respond.min.js"></script>
  	<script src="https://css3-mediaqueries-js.googlecode.com/svn/trunk/css3-mediaqueries.js"></script>
  	<script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE8.js"></script>
  	<script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE9.js"></script>
<![endif]-->

</head>
<script>
popup_open();
popup_open_becauseThreeDaysPast();
</script>

<body id="mainBody">
<div id="wrap">

<!-- header1 S -->
<header id="topHeader">
<div class="topHeaderUpper">
<span class="sstTit">현대백화점그룹 실험실정보관리시스템</span>
<nav class="topGnb psMd">
<ul>
	<li> <span class="topGnbDesc"><!-- ${userVO.rsfcSe} --> ${userVO.deptNm} ${userVO.userNm}</span>  </li>
	<c:if test="${userVO.roleNo eq 1}">
	<li id="masterMn"> <div class="topGnbIco topGnbIco02"></div> <p class="topGnbDesc">마스터관리</p>  </li>
  	<li id="sysMn"> <div class="topGnbIco topGnbIco02"></div> <p class="topGnbDesc">설정</p>  </li>
  	</c:if>
  	<li id="logout"> <div class="topGnbIco topGnbIco03"></div> <p class="topGnbDesc">나가기</p>  </li>
</ul>
</nav>
</div>

</header>
<!-- header1 E -->

<!-- header2 S -->
<header id="mainHeader">
<div class="topHeaderLowerOuter">

<div class="topHeaderLower">
<nav>
<a href="main.lims">
<img class="psMd" src="<c:url value='/img/logo.png'/>" alt="">
</a>
<ul id="lnb" class="lnb">
</ul>
<ul class="lnbToggle">
<li> <div class="lnbToggleIco"> </div> </li>
</ul>
</nav>
</div>

<div class="lnbSubBg"></div>
<div class="lnbToggleDdm">
<div class="lnbToggleDdmInner">
<ul id="toggleLnb" class="toggleLnb">
</ul>
</div>
</div>
</div>

</header>
<!-- header2 E -->


<!-- middle S -->
<div id="middleContent">

	<!-- Main S -->
	<section id="mainConOuter">
		<div class="mainConInner">

			<article class="mainConBox mainConBox01 mainVsl">

				<div class="mainVslTitArea mgT45 mgL26">
                	<span class="mainVslTit mainVslTit01">Green Partner for the Good Life </span><br/>
               		<span class="mainVslTit mainVslTit02">고객을 행복하게, 세상을 풍요롭게</span>
                        <p class="mgT5">
                            위생사고 제로, 안전한 식품을 위한<br/>안전관리시스템
                        </p>
               	</div>

                <img class="mainVslItem01" src="img/mainVslItem01.png" alt="">
                <img class="mainVslItem02" src="img/mainVslItem02.png" alt="">
                <img class="mainVslItem03" src="img/mainVslItem03.png" alt="">
                <img class="mainVslItem04" src="img/mainVslItem04.png" alt="">

			</article>

			<article class="mainConBox mainConBox01 mainLstNumArea">
				<div class="mainConUpper mainConUpper02">
					<span>현대그린푸드 식품위생연구소</span>
				</div>

				<ul class="mainLstNum">
					<li onclick="javascript:menuMove('010100');">
						<div class="descBall"></div>
						<span>의뢰접수</span>
						<div class="mainLstNumBox">
							<c:out value="${countMap.todayReqCnt}" />
						</div>
					</li>
					<li onclick="javascript:menuMove('020600');">
						<div class="descBall"></div>
						<span>분석진행</span>
						<div class="mainLstNumBox">
							<c:out value="${countMap.analysisCnt}" />
						</div>
					</li>
					<li onclick="javascript:menuMove('010900');">
						<div class="descBall"></div>
						<span>결과지연</span>
						<div class="mainLstNumBox">
							<c:out value="${countMap.rstLazyCnt}" />
						</div>
					</li>
					<li onclick="javascript:menuMove('030600');">
						<div class="descBall"></div>
						<span>성적서발송</span>
						<div class="mainLstNumBox">
							<c:out value="${countMap.todayReqCompletCnt}" />
						</div>
					</li>
					<li onclick="javascript:menuMove('020600');">
						<div class="descBall"></div>
						<span>분석결재반려</span>
						<div class="mainLstNumBox">
							<c:out value="${countMap.analysisRjtCnt}" />
						</div>
					</li>
				</ul>
			</article>

		    <article class="mainConBox mainConBox01 mainConBar">
                ${userVO.deptNm} ${userVO.userNm}님이 로그인 하셨습니다. &nbsp;&nbsp;
                <c:if test="${userVO.outYn eq 'Y'}">
                <span id="substStop" style="cursor: pointer;">업무대행자 : ${userVO.substNm} [업무대행종료]</span>
				</c:if>
            	<form id="substForm" class="mainConBarSchArea" onsubmit="return false;">
                	<input type="search" class="mainConBarSch" placeholder="업무대행자 search">
                    <button id="substBtn" class="mainConBarSchBtn"><img src="img/mainConBarSchIco.png" alt=""></button>
                </form>
          	</article>

          	<article class="mainConBox mainConBox01 mainConTabIcoArea">

          		<!-- 탭 메뉴 부분 시작 -->
                <div id="tab" class="tab tab01">
                	<ul>
                		<li id="tab_menu1" class="port_back tab_menu">
                			<div class="arrow05"></div>
                        	시험분석
                		</li>
                		<li id="tab_menu2" class="tab_menu">
                        	<div class="arrow05"></div>
                            운영관리
                        </li>
                	</ul>
                	<div class="mainConIcoNum">
						<c:out value="${countMap.reqIngCnt + countMap.reqCastCnt + countMap.itmSkilApprCnt + countMap.itmQultApprCnt
										+ countMap.rstIntCnt + countMap.rstSumCnt + countMap.rstApprCnt}" />
					</div>
					<div class="mainConIcoNum2">
						<c:out value="${countMap.intmApprCnt + countMap.omCnfmReqCnt + countMap.strinCnfmReqCnt + countMap.mdumCnfmReqCnt
										+ countMap.intmChckCnt + countMap.rsfcApprCnt + countMap.cmskApprCnt + countMap.edmnApprCnt }" />
					</div>
                </div>
                <!-- 탭 메뉴 부분 끝a -->

                <!-- 탭 컨텐츠 부분 시작 -->
                <article class="tab_list">
                	<div class="tab_sub1 tab_sub">
						<div class="mainConIcoArea">
							<ul>
								<li onclick="javascript:menuMove('010100');">
									<div class="mainConIco mainConIco1">
										<c:if test="${countMap.reqIngCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.reqIngCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">의뢰접수</div>
								</li>
								<li onclick="javascript:menuMove('010200');">
									<div class="mainConIco mainConIco2">
										<c:if test="${countMap.reqCastCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.reqCastCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">분석항목설정</div>
								</li>
								<li onclick="javascript:menuMove('010301');">
									<div class="mainConIco mainConIco3">
										<c:if test="${countMap.itmSkilApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.itmSkilApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">분석항목승인<br><span>(기술책임자)</span></div>
								</li>
								<li onclick="javascript:menuMove('010302');">
									<div class="mainConIco mainConIco4">
										<c:if test="${countMap.itmQultApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.itmQultApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">분석항목승인<br><span>(품질책임자)</span></div>
								</li>
								<li onclick="javascript:menuMove('020600');">
									<div class="mainConIco mainConIco5">
										<c:if test="${countMap.rstIntCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.rstIntCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">결과입력</div>
								</li>
								<li onclick="javascript:menuMove('020800');">
									<div class="mainConIco mainConIco6">
										<c:if test="${countMap.rstSumCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.rstSumCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">점담당확인</div>
								</li>
								<li onclick="javascript:menuMove('020900');">
									<div class="mainConIco mainConIco7">
										<c:if test="${countMap.rstApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.rstApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">결과최종승인</div>
								</li>
								<li onclick="javascript:menuMove('h-art');">
									<div class="mainConIco mainConIco8">
										<input type="hidden" name="menuSe" value="ART" />
									</div>
									<div class="mainConIcoTxt">H-ART</div>
								</li>
							</ul>
						</div>
					</div>

					<div class="tab_sub2 tab_sub">
						<div class="mainConIcoArea">
							<ul>
								<li onclick="javascript:menuMove('040500');">
									<div class="mainConIco mainConIcoSc1">
										<c:if test="${countMap.intmApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.intmApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">장비점검결재</div>
								</li>
								<li onclick="javascript:menuMove('050400');">
									<div class="mainConIco mainConIcoSc2">
										<c:if test="${countMap.omCnfmReqCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.omCnfmReqCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">발주구매요청</div>
								</li>
								<li onclick="javascript:menuMove('060300');">
									<div class="mainConIco mainConIcoSc3">
										<c:if test="${countMap.strinCnfmReqCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.strinCnfmReqCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">표준균주</div>
								</li>
								<li onclick="javascript:menuMove('060600');">
									<div class="mainConIco mainConIcoSc4">
										<c:if test="${countMap.mdumCnfmReqCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.mdumCnfmReqCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">미생물배지</div>
								</li>
								<li onclick="javascript:menuMove('040400');">
									<div class="mainConIco mainConIcoSc5">
										<c:if test="${countMap.intmChckCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.intmChckCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">장비중간점검</div> <!-- mainConIcoTxtOvr mgMnL6 -->
								</li>
								<li onclick="javascript:menuMove('080700');">
									<div class="mainConIco mainConIcoSc6">
										<c:if test="${countMap.rsfcApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.rsfcApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">자격인증</div>
								</li>
								<li onclick="javascript:menuMove('080300');">
									<div class="mainConIco mainConIcoSc7">
										<c:if test="${countMap.cmskApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.cmskApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">비교숙련도</div>
								</li>
								<li onclick="javascript:menuMove('080500');">
									<div class="mainConIco mainConIcoSc8">
										<c:if test="${countMap.edmnApprCnt ne 0}">
											<div class="mainConIcoNum">
												<c:out value="${countMap.edmnApprCnt}" />
											</div>
										</c:if>
									</div>
									<div class="mainConIcoTxt">교육관리</div>
								</li>
							</ul>
						</div>
					</div>

                </article>
                <!-- 탭 컨텐츠 부분 끝 -->
          	</article>

			<article onclick="javascript:menuMove('040100');" class="mainConBox mainConBox01 mainConBan mainConBan01">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco01"></div>
						<dl>
							<br><dt>장비관리</dt>
							<dd></dd>
						</dl>
				</div>
				<div class="mainConBanLin mainConBanLin01">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<article onclick="javascript:menuMove('050300');" class="mainConBox mainConBox01 mainConBan mainConBan02">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco02"></div>
					<dl>
						<br><dt>구매요청</dt>
						<dd></dd>
							</dl>
				</div>
				<div class="mainConBanLin mainConBanLin02">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<article onclick="javascript:menuMove('070100');" class="mainConBox mainConBox01 mainConBan mainConBan03">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco03"></div>
					<dl>
						<br><dt>품질문서관리</dt>
						<dd></dd>
					</dl>
				</div>
				<div class="mainConBanLin mainConBanLin03">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<article onclick="javascript:menuMove('080100');" class="mainConBox mainConBox01 mainConBan mainConBan04">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco04"></div>
					<dl>
						<br><dt>연구원관리</dt>
						<dd></dd>
					</dl>
				</div>
				<div class="mainConBanLin mainConBanLin04">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<article onclick="javascript:menuMove('061000');" class="mainConBox mainConBox01 mainConBan mainConBan05">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco05"></div>
					<dl>
						<br><dt>표준품관리</dt>
						<dd></dd>
					</dl>
				</div>
				<div class="mainConBanLin mainConBanLin05">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<article onclick="javascript:menuMove('080400');" class="mainConBox mainConBox01 mainConBan mainConBan06">
				<div class="mainConBanCon">
					<div class="mainConBanIco mainConBanIco06"></div>
						<dl>
						<br><dt>교육관리</dt>
						<dd></dd>
					</dl>
				</div>
				<div class="mainConBanLin mainConBanLin06">
					view more <img src="img/banMoreIco.png" alt="">
				</div>
			</article>

			<!-- 최근 의뢰 목록 -->
			<article class="mainConBox mainConBox03 hei290">
				<div class="mainConUpper">
					<h5 class="pdL20">
						최근의뢰목록
					</h5>
					<div class="mainConMore" onclick="javascript:menuMove('030701');">
						<span>more</span>
						<img src="img/mainBnArrow.png" alt="">
					</div>
				</div>
				<div class="mainConLower mainConLower02">
					<div id="mainGrid01" class="gridResize"></div>
				</div>
			</article>
			<!-- 최근 의뢰 목록 끝 -->


			<!-- 최근 부적합 목록 -->
			<article class="mainConBox mainConBox04 mgL4 mgB4 hei290">
				<div class="mainConUpper">
					<h5 class="pdL20">
						최근부적합목록
					</h5>
					<div class="mainConMore" onclick="javascript:menuMove('030702');">
						<span>more</span>
						<img src="img/mainBnArrow.png" alt="">
					</div>
				</div>
				<div class="mainConLower mainConLower02 ">
					<div id="mainGrid02" class="gridResize"></div>
				</div>
			</article>
			<!-- 최근 부적합 목록 끝 -->

		</div>
	</section>
	<!-- Main E -->

	<!-- menu location S -->
	<section id="subConUpper">
		<div class="subConUpperInner">
		<article class="subConTit">
			<h3 id="nav01"></h3>
		</article>

		<nav class="path">
		<ul>
		<li><a href="main.lims"><img src="<c:url value='/img/pathHome.png'/>" class="psT30">&nbsp;Home&nbsp;</a></li><span>&nbsp;>&nbsp;</span>
		<li><a href="#" id="nav02">수검현황 조회</a></li>
		</ul>
		</nav>
		</div>
	</section>
	<!-- menu location E -->

	<!-- left menu, right Content S -->
	<section class="subCon">
		<div class="subConInner">
		<article id="subLeft" class="subLeft open">
		<div id="subLeftToggle" class="subLeftToggle"><span>메뉴닫기</span></div>
		<nav class="subLeftMenu">
		</nav>
		</article>

		<article class="subRightCon">

		<div class="subRightConbox" id="contents">

		</div>

		</article>

		</div>

		<!-- RDMS VIWER -->
		<form id="frmBinder" name="frmBinder" onsubmit="return false;">
			<input type="hidden" name="vParam" id="vParam" value="" >
			<input type="hidden" name="gridData" id="gridData" value="" >
		</form>
		<iframe id="ifrmexcel" name="ifrmexcel"  width="0" height="0" style="display: none;"></iframe>
		<!-- RDMS VIWER END-->

	</section>
	<!-- left menu, right Content E -->

	<!-- 팝업 배경 시작 -->
	<div class="popup_bg"></div>
	<div id="bigPopDiv"></div>

</div>

<!-- middle E -->


<!-- footer S -->
<footer id="footer">

<div class="footerInner">
<div class="copyright">COPYRIGHT@ 2016 HYUNDAI GREENFOOD ALL RIGHTS RESERVED</div>

<div class="moveTop"> <img class="psCtMd" src="<c:url value='/img/topMoveArrow.png'/>" alt=""> </div>
</div>
</footer>
<!-- footer E -->

</div>
</body>