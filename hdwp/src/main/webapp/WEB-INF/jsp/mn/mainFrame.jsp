<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE HTML>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
    <title>통합위생관리시스템</title>

    <%-- <link rel="shortcut icon" href="<c:url value='/img/favicon.ico'/>" /> --%>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/main.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/jquery-ui.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>"/>

    <link href="<c:url value='/css/fullcalendar/fullcalendar.min.css' />" rel='stylesheet'>
    <link rel="stylesheet" media="print" href="<c:url value='/css/fullcalendar/fullcalendar.print.min.css' />">

    <script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/main.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.form.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.message.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.matchHeight.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/hdwp.jqeury.plugin.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/smartEditor2/js/HuskyEZCreator.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/fullcalendar/moment.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/moment.min.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/fullcalendar/fullcalendar.min.js'/>"></script>

    <style>
        /* 커스텀 칼럼 스타일 정의 */
        .aui-grid-user-custom-column {
            background: #ffffee;
            font-weight: bold;
        }

        #calendar {
            margin: 10px;
            font-family: "Lucida Grande", Helvetica, Arial, Verdana, sans-serif;
            font-size: 11px;
        }

        .fc-fri {
            font-color: blue;
        }

        .expired {
            color : red; !important
        }
    </style>
    <script type="text/javascript">
        var delta = 300;
        var timer = null;

        $(document).ready(function () {
            //현재 날짜 구하기
            function currentDate() {
                var date = new Date();
                var today = new Date(Date.parse(date));
                var yy = today.getFullYear();
                var mm = today.getMonth() + 1;
                var dd = today.getDate()
                mm = mm < 10 ? "0" + mm : mm;
                dd = dd < 10 ? "0" + dd : dd;
                return yy + "-" + mm + "-" + dd;
            }

            function createCalendar(id, data) {
                $('#' + id).fullCalendar({
                    height: 180,
                    navLinks: true,
                    lang: 'ko',
                    defaultDate: currentDate(),
                    editable: false,
                    eventLimit: true, // allow "more" link when too many events
                    events: data,
                    eventRender: function (event, element) {
                        if (event.etc === 'X') {
                            element.attr('title', '제목: ' + event.tooltitle);
                        } else {
                            element.attr('title', '제목: ' + event.tooltitle + '\n비고: ' + event.etc);
                        }
                    },
                    eventClick: function (event, jsEvent, view) {
                        if (event.url) {
                            fn_bbs_view(event.url + 'lawInfoIdx=' + event.lawInfoIdx + '&viewMode=view&createId=' + event.createId, 'IN02');
                            return false;
                        }
                    }
                });
            }

            fn_mainMenu();
            mainSubChange(true);
            mainEvent();

            $('#infoAlert').bbsPage({
                url: "selectListInfoAlert.hdwp",
                item: "infoAlert",
                pageNum: 6
            });

            $('#etcAlert').bbsPage({
                url: "selectListEtcAlert.hdwp",
                item: "etcAlert",
                pageNum: 6
            });

            $('#saniExpDtAlert').bbsPage({
                url: "selectSaniGradeExpDtAlert.hdwp",
                item: "saniExpDtAlert",
                pageNum: 6
            });

            popup_open();
            edc_popup_open();

            var listUrl = "/selectLawordListMain.hdwp";
            ajaxJsonAsyncParam(listUrl, null, function (data) {
                for (var i = 0; i < data.length; i++) {
                    data[i]["url"] = "fn_bbs_view('in/in0201i.hdwp?lawInfoIdx='+event.lawInfoIdx+'&viewMode=view&createId='+event.createId,'IN02')";
                }
                createCalendar('calendar', JSON.parse(data));
            });
        });

        function popup_open() {
            var json = fnAjaxAction("/selectPopList.hdwp");
            if (json != null && json.length > 0) {
                for (var idx in json) {
                    var lawInfoIdx = json[idx];
                    var windowNmae = "lawInfoPop" + lawInfoIdx;
                    if (getCookie("popup" + lawInfoIdx) != "done") {
                        gfncShowWindowPrint("in/pop/in0201p.hdwp?" + "lawInfoIdx=" + lawInfoIdx, windowNmae);
                    }
                }
            }
        }

        function edc_popup_open() {
            var json = fnAjaxAction("/selectEdcPopList.hdwp");
            if (json != null && json.length > 0) {
                for (var idx in json) {
                    var edcDtaIdx = json[idx];
                    var windowNmae = "edcInfoPop" + edcDtaIdx;
                    if (getCookie("popup" + edcDtaIdx) != "done") {
                        gfncShowWindowPrint("in/pop/in0401p.hdwp?" + "edcDtaIdx=" + edcDtaIdx, windowNmae);
                    }
                }
            }
        }

        function getCookie(name) {
            var nameOfCookie = name + "=";
            var x = 0;
            while (x <= document.cookie.length) {
                var y = (x + nameOfCookie.length);
                if (document.cookie.substring(x, y) == nameOfCookie) {
                    if ((endOfCookie = document.cookie.indexOf(";", y)) == -1)
                        endOfCookie = document.cookie.length;
                    return unescape(document.cookie.substring(y, endOfCookie));
                }
                x = document.cookie.indexOf(" ", x) + 1;
                if (x == 0)
                    break;
            }
            return "";
        }

        function mainEvent() {
            $("#sysMn").click(function () { //설정
                sysPageMove();
            });

            $("#limsPop").click(function () {
                window.open("http://limspt.hyundaigreenfood.com/", "_blank");
            });

            $("#pluralOffices").click(function () { //겸직
                var pluralUserId = $(this).find('#pluralUserId').val();
                pluralOffices(pluralUserId);
            });

            $('#pwChgtBtn').click(function () { // 비밀번호 변경
                var userId = $('#pluralOffices').find('#pluralUserId').val();
                gfncShowWindow("/pwChgPop.hdwp?userId=" + userId, "비밀번호변경", 600, 300, "scrollbars=yes", null);
            });

            $("#logout").click(function () {
                if (!confirm("로그아웃 하시겠습니까?")) {
                    return false;
                }
                logout();
            });

            //more + count 알릶 url 이동
            $(".mainConMore, .mainConIco").on("click", function () {
                var menuSe = $(this).find('input').val();
                var url = "";
                var title = "";
                var menuCd = "";
                switch (menuSe) {
                    //게시판 S
                    case "IN02":
                        title = "법령정보";
                        menuCd = "010201";
                        url = "in/in0201m.hdwp";
                        break;
                    case "IN01":
                        title = "위생이슈";
                        menuCd = "010100";
                        url = "in/in0101m.hdwp";
                        break;
                    case "IN05":
                        title = "수입검사강화";
                        menuCd = "010501";
                        url = "in/in0501m.hdwp";
                        break;
                    case "QA02":
                        title = "유권해석";
                        menuCd = "060200";
                        url = "qa/qa0201M.hdwp";
                        break;
                    //게시판 E
                    //Count 알람 S
                    case "SC01":
                        title = "체크리스트";
                        menuCd = "020100";
                        url = "sc/sc0101M.hdwp?countAlertYn=Y&saveType=saveSearch";
                        break;
                    case "SC02":
                        title = "일일점검";
                        menuCd = "020200";
                        url = "sc/sc0201M.hdwp?countAlertYn=Y&saveType=saveSearch";
                        break;
                    case "LM01":
                        title = "표시사항";
                        menuCd = "070100";
                        url = "lm/lm0101S.hdwp?countAlertYn=Y&saveType=saveSearch";
                        break;
                    case "AP01":
                        title = "결재";
                        menuCd = "090100";
                        url = "ap/ap0101m.hdwp?countAlertYn=Y";
                        break;
                    case "RA03":
                        title = "분석결과";
                        menuCd = "030200";
                        url = "ra/ra0301M.hdwp?searchType=Y";
                        //alert('미개발');
                        //return;
                        break;
                    case "ART":
                        window.open("https://gw.ehyundai.com/", "_blank");
                        return;
                    default:
                        break;
                }

                fn_move_menu(url, menuCd, title);
            });
            initGridResize(window);
        }

        /**
         * 시스템관리 메뉴
         */
        function sysPageMove() {
            mainSubChange(false);
            fnViewPage('sm/sm01.hdwp', 'contents', null);
            //left menu
            fn_leftMenu('100100');
            $('#nav01').text('메뉴관리');
            $('#nav02').text('메뉴관리');
        }

        function initGridResize(obj) {
            $(obj).on('resize', function () {
                clearTimeout(timer);
                timer = setTimeout(gridResize, delta);
            });

            obj.addEventListener('resize', function () {
                clearTimeout(timer);
                timer = setTimeout(gridResize, delta);
            }, false);
        }

        function gridResize() {
            $('.gridResize').each(function () {
                var domId = $(this).attr('id');
                AUIGrid.resize("#" + domId);
            });
            $.fn.matchHeight._update();
        }

        function logout() {
            $.ajax({
                url: 'logout.hdwp',
                dataType: 'json',
                type: 'POST',
                async: false,
                data: $('#form').serialize(),
                success: function (json) {
                    if (json === 'loginout') {
                        location.href = "login.hdwp";
                    }
                },
                error: function () {
                    alert('login error');
                }
            });
        }

        function fn_bbs_view(url, menuSe) {
            var title = "";
            var menuCd = "";
            switch (menuSe) {
                case "IN02":
                    title = "법령정보 등록";
                    menuCd = "010201";
                    break;
                case "IN01":
                    title = "위생이슈 등록";
                    menuCd = "010100";
                    break;
                case "IN05":
                    title = "수입검사강화 등록";
                    menuCd = "010501";
                    break;
                case "QA02":
                    title = "유권해석 등록";
                    menuCd = "060200";
                    break;
                default:
                    break;
            }
            fn_move_menu(url, menuCd, title);
        }

        function fn_move_menu(url, menuCd, title) {
            mainSubChange(false);
            fnViewPage(url, 'contents', null);
            fn_leftMenu(menuCd);
            $('#nav01').text(title);
            $('#nav02').text(title);
            if (menuCd === '010100') {
                initFile();
            }
            if (menuCd === '010201') {
                initFileToMain();
            }
            $('#fileManageDiv').find('.ajax-file-upload-progress').hide();
            $('#fileManageDiv').find('.ajax-upload-dragdrop').hide();
            $('#fileManageDiv').find('.ajax-file-upload-red').hide();
        }
    </script>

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

<body>

<div id="wrap">
    <!-- header1 S -->
    <header id="topHeader">
        <div class="topHeaderUpper">
            <span class="sstTit">현대백화점그룹 통합위생관리시스템</span>
            <nav class="topGnb psMd">
                <ul>
                    <!-- TODO 겸직자 사번기준(userId)
                    <li id="OrgchtJob"> <div class="topGnbIco topGnbIco01"></div> <p class="topGnbDesc">겸직</p>  </li>
                     -->
                    <li><span class="topGnbDesc">${userVO.deptNm} ${userVO.userNm}</span></li>
                    <li id="limsPop">
                        <div class="topGnbIco topGnbIco04"></div>
                        <span class="topGnbDesc">실험실정보관리시스템</span></li>
                    <li id="pluralOffices">
                        <input type="hidden" id="pluralUserId" name="pluralUserId" value="${userVO.userId}"/>
                        <div class="topGnbIco topGnbIco01"></div>
                        <span class="topGnbDesc">겸직</span>
                    </li>
                    <c:if test="${userVO.roleNo eq 1}">
                        <li id="sysMn">
                            <div class="topGnbIco topGnbIco02"></div>
                            <p class="topGnbDesc">시스템설정</p></li>
                    </c:if>
                    <li id="logout">
                        <div class="topGnbIco topGnbIco03"></div>
                        <p class="topGnbDesc">나가기</p></li>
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
                    <a href="main.hdwp">
                        <img class="psMd" src="<c:url value='/img/logo.png'/>" alt="">
                    </a>
                    <ul id="lnb" class="lnb">
                    </ul>
                    <ul class="lnbToggle">
                        <li>
                            <div class="lnbToggleIco"></div>
                        </li>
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
        <section id="mainConOuter">
            <div class="mainConInner">
                <article class="mainConBox mainConBox01 wd296 hei240">
                    <div class="mainConUpper">
                        <h5 class="wd260 pdL20 pdT8">
                            프로필<small>User profile</small>
                            <small id="pwChgtBtn" class="fR mgT5" style="cursor: pointer;">비밀번호 변경</small>
                        </h5>
                        <div class="mainConLower mainConLower02">
                            <ul class="mainConPr pdT10">
                                <li><span class="mainConPrTit mainConPrTit01">이 름</span><c:out
                                        value="${userVO.userNm}"/></li>
                                <li><span class="mainConPrTit mainConPrTit01">부 서</span><c:out
                                        value="${userVO.deptNm}"/></li>
                                <li><span class="mainConPrTit mainConPrTit01">직 위</span><c:out
                                        value="${userVO.positonNm}"/></li>
                                <li><span class="mainConPrTit mainConPrTit02">전화번호</span><span
                                        title="${userVO.mobileTel}"><c:out value="${userVO.mobileTel}"/></span></li>
                                <li><span class="mainConPrTit mainConPrTit02">내선번호</span><span
                                        title="${userVO.officeTel}"><c:out value="${userVO.officeTel}"/></span></li>
                            </ul>
                        </div>
                    </div>
                </article>

                <article class="mainConBox mainConBox02 mgL16 wd414 hei240">
                    <div class="mainConIcoArea">
                        <ul>
                            <li>
                                <div class="mainConIco mainConIco4">
                                    <input type="hidden" name="menuSe" value="SC01"/>
                                    <c:if test="${mainInfoVO.sc01Cnt > 0}">
                                        <div class="mainConIcoNum"><c:out value="${mainInfoVO.sc01Cnt}"/></div>
                                    </c:if>
                                </div>
                                <div class="mainConIcoTxt">체크리스트</div>
                            </li>
                            <li>
                                <div class="mainConIco mainConIco1">
                                    <input type="hidden" name="menuSe" value="SC02"/>
                                    <c:if test="${mainInfoVO.sc02Cnt > 0}">
                                        <div class="mainConIcoNum"><c:out value="${mainInfoVO.sc02Cnt}"/></div>
                                    </c:if>
                                </div>
                                <div class="mainConIcoTxt">일일점검</div>
                            </li>
                            <li>
                                <div class="mainConIco mainConIco3">
                                    <input type="hidden" name="menuSe" value="LM01"/>
                                    <c:if test="${mainInfoVO.lm01Cnt > 0}">
                                        <div class="mainConIcoNum"><c:out value="${mainInfoVO.lm01Cnt}"/></div>
                                    </c:if>
                                </div>
                                <div class="mainConIcoTxt">표시사항</div>
                            </li>
                            <li>
                                <div class="mainConIco mainConIco5">
                                    <input type="hidden" name="menuSe" value="RA03"/>
                                    <c:if test="${mainInfoVO.ra03Cnt > 0}">
                                        <div class="mainConIcoNum"><c:out value="${mainInfoVO.ra03Cnt}"/></div>
                                    </c:if>
                                </div>
                                <div class="mainConIcoTxt">분석결과</div>
                            </li>
                            <li>
                                <div class="mainConIco mainConIco2">
                                    <input type="hidden" name="menuSe" value="AP01"/>
                                    <c:if test="${mainInfoVO.ap01Cnt > 0}">
                                        <div class="mainConIcoNum"><c:out value="${mainInfoVO.ap01Cnt}"/></div>
                                    </c:if>
                                </div>
                                <div class="mainConIcoTxt">결재</div>
                            </li>

                            <li>
                                <div class="mainConIco mainConIco6">
                                    <input type="hidden" name="menuSe" value="ART"/>
                                </div>
                                <div class="mainConIcoTxt">H-ART</div>
                            </li>
                        </ul>
                    </div>
                </article>

                <article class="mainConBox mainConBox01 mgL16 wd457 hei240 mgT9">
                    <div class="mainConUpper">
                        <!-- 탭 메뉴 부분 시작 -->
                        <div id="tab" class="tab tab01">
                            <ul>
                                <li id="tab_menu1" class="port_back tab_menu">정보알림</li>
                                <li id="tab_menu2" class="tab_menu">기타알림</li>
                                <li id="tab_menu3" class="tab_menu">등급제연장대상</li>
                            </ul>
                        </div>
                        <!-- 탭 메뉴 부분 끝 -->
                    </div>
                    <div class="mainConLower mainConLower02 pdT8">
                        <!-- 탭 컨텐츠 부분 시작 -->
                        <article class="tab_list">
                            <div class="tab_sub1 tab_sub">
                                <div class="selClBtn">모두삭제</div>
                                <article class="mainPage">
                                    <div class="mainPrevBtn mainPageBtn"></div>
                                    <span>0/0</span>
                                    <div class="mainNextBtn mainPageBtn"></div>
                                </article>

                                <ul id="infoAlert" class="mainConBbs">
                                </ul>
                            </div>

                            <div class="tab_sub2 tab_sub">
                                <div class="selClBtn">모두삭제</div>
                                <article class="mainPage">
                                    <div class="mainPrevBtn mainPageBtn"></div>
                                    <span>0/0</span>
                                    <div class="mainNextBtn mainPageBtn"></div>
                                </article>
                                <ul id="etcAlert" class="mainConBbs">
                                </ul>
                            </div>
                            <div class="tab_sub3 tab_sub">
                                <div class="selClBtn">모두삭제</div>
                                <article class="mainPage">
                                    <div class="mainPrevBtn mainPageBtn"></div>
                                    <span>0/0</span>
                                    <div class="mainNextBtn mainPageBtn"></div>
                                </article>
                                <ul id="saniExpDtAlert" class="mainConBbs"></ul>
                            </div>
                        </article>
                        <!-- 탭 컨텐츠 부분 끝 -->
                    </div>
                </article>

                <article class="mainConBox mainConBox01 infoBar">
                    <!-- <span>식중독지수</span>
                    <span class="mgL5">[경기: 31]  [관심: 35미만]  식중독 발생가능성은 낮으나 식중독 예방에 지속적인 관심요망</span>
                    <img src="img/infoBarArrow.png">
                     -->
                </article>

                <article class="mainConBox mainConBox03 hei240">
                    <div class="mainConUpper">
                        <h5 class="pdL20 pdT6">법령정보 <small>Legal information</small></h5>
                        <div class="mainConMore"><span>more</span>
                            <input type="hidden" name="menuSe" value="IN02"/>
                            <img src="img/mainBnArrow.png" alt="">
                        </div>
                    </div>
                    <div id="calendar"></div>
                </article>

                <article class="mainConBox mainConBox04 mgL16 hei240">
                    <div class="mainConUpper">
                        <h5 class="pdL20 pdT6">위생이슈<small>The lastest information</small></h5>
                        <div class="mainConMore"><span>more</span>
                            <input type="hidden" name="menuSe" value="IN01"/>
                            <img src="img/mainBnArrow.png" alt="">
                        </div>
                    </div>
                    <div class="mainConLower mainConLower02 pdT8">
                        <c:if test="${!(empty mainInfoVO.issueList)}">
                            <ul class="mainConBbs">
                                <c:forEach var="result" items="${mainInfoVO.issueList}" varStatus="status">
                                    <li>
                                        <c:choose>
                                            <c:when test="${result.notiYn eq 'Y'}">
                                                <div class="mainConBbsNtc"></div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="descBall"></div>
                                            </c:otherwise>
                                        </c:choose>
                                        <a href="javascript:fn_bbs_view('<c:out value="${result.linkUrl}"/>','IN01')">
                                            <div class="mainConBbsTxt wd300"><c:out value="${result.subject}"/></div>
                                        </a>
                                        <c:if test="${result.tagNm eq 'New'}">
                                            <div class="newIco">New</div>
                                        </c:if>
                                        <div class="date"><c:out value="${result.strDt}"/></div>
                                        <div class="date"><c:out value="${result.userNm}"/></div>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:if>
                    </div>
                </article>

                <article class="mainConBox mainConBox05 hei240">
                    <div class="mainConUpper">
                        <h5 class="pdL20 pdT6">수입검사 강화<small>Import information</small></h5>
                        <div class="mainConMore"><span>more</span>
                            <input type="hidden" name="menuSe" value="IN05"/>
                            <img src="img/mainBnArrow.png" alt="">
                        </div>
                    </div>
                    <div class="mainConLower mainConLower02 pdT8">
                        <c:if test="${!(empty mainInfoVO.impisList)}">
                            <ul class="mainConBbs">
                                <c:forEach var="result" items="${mainInfoVO.impisList}" varStatus="status">
                                    <li>
                                        <c:choose>
                                            <c:when test="${result.notiYn eq 'Y'}">
                                                <div class="mainConBbsNtc"></div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="descBall"></div>
                                            </c:otherwise>
                                        </c:choose>
                                        <a href="javascript:fn_bbs_view('<c:out value="${result.linkUrl}"/>','IN05')">
                                            <div class="mainConBbsTxt wd300"><c:out value="${result.subject}"/></div>
                                        </a>
                                        <c:if test="${result.tagNm eq 'New'}">
                                            <div class="newIco">New</div>
                                        </c:if>
                                        <div class="date"><c:out value="${result.strDt}"/></div>
                                        <div class="date"><c:out value="${result.userNm}"/></div>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:if>
                    </div>
                </article>

                <article class="mainConBox mainConBox06 mgL16 hei240">
                    <div class="mainConUpper">
                        <h5 class="pdL20 pdT6">유권해석<small>The construction of law</small></h5>
                        <div class="mainConMore"><span>more</span>
                            <input type="hidden" name="menuSe" value="QA02"/>
                            <img src="img/mainBnArrow.png" alt="">
                        </div>
                    </div>
                    <div class="mainConLower mainConLower02 pdT8">
                        <c:if test="${!(empty mainInfoVO.auintList)}">
                            <ul class="mainConBbs">
                                <c:forEach var="result" items="${mainInfoVO.auintList}" varStatus="status">
                                    <li>
                                        <c:choose>
                                            <c:when test="${result.notiYn eq 'Y'}">
                                                <div class="mainConBbsNtc"></div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="descBall"></div>
                                            </c:otherwise>
                                        </c:choose>
                                        <a href="javascript:fn_bbs_view('<c:out value="${result.linkUrl}"/>','QA02')">
                                            <div class="mainConBbsTxt wd300"><c:out value="${result.subject}"/></div>
                                        </a>
                                        <c:if test="${result.tagNm eq 'New'}">
                                            <div class="newIco">New</div>
                                        </c:if>
                                        <div class="date"><c:out value="${result.strDt}"/></div>
                                        <div class="date"><c:out value="${result.userNm}"/></div>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:if>
                    </div>
                </article>
            </div>
        </section>


        <!-- menu location S -->
        <section id="subConUpper">
            <div class="subConUpperInner">
                <article class="subConTit">
                    <h3 id="nav01"></h3>
                </article>

                <nav class="path">
                    <ul>
                        <li><a href="main.hdwp"><img src="<c:url value='/img/pathHome.png'/>" class="psT30">&nbsp;Home&nbsp;</a>
                        </li>
                        <span>&nbsp;>&nbsp;</span>
                        <li><a href="#" id="nav02">수검현황 조회</a></li>
                    </ul>
                </nav>
            </div>
        </section>
        <!-- menu location E -->


        <!-- left menu, right Content S -->
        <section class="subCon">
            <div class="subConInner">
                <article class="subLeft matchHeight">
                    <nav class="subLeftMenu">
                    </nav>
                </article>

                <article class="subRightCon matchHeight" id="subRightCon">

                    <div class="subRightConbox" id="contents">
                    </div>
                </article>
            </div>
        </section>
    </div>
    <!-- middle E -->

    <!-- footer S -->
    <footer id="footer">

        <div class="footerInner">
            <div class="copyright">
                COPYRIGHT@ 2016 HYUNDAI GREENFOOD ALL RIGHTS RESERVED
                <a class="linkRight" href="https://support.microsoft.com/ko-kr/help/17621/internet-explorer-downloads"
                   target="_blank">
                    익스플로러 10이상 사용을 권장합니다.
                </a>
            </div>
            <div class="moveTop"><img class="psCtMd" src="<c:url value='/img/topMoveArrow.png'/>" alt=""></div>
        </div>
    </footer>
    <!-- footer E -->

</div>

</body>
</html>
