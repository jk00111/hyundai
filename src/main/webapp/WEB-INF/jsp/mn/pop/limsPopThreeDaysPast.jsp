<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=9,chrome=IE9" charset="utf-8">
<title>결재요청 현황</title>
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
<%-- <script type="text/javascript" src="<c:url value='/js/main.js'/>"></script> --%>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.extend.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.grid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/lims.pop.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>

<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initEvent();
});

function initGrid() {
    const co1 = [{
        dataField: "reqNo",
        headerText: "의뢰번호",
        width: 80
    }, {
        dataField: "reqTitle",
        headerText: "제목",
        style: 'tbLft'
    }, {
        dataField: "reqDt",
        headerText: "판정",
        width: 80
    }, {
        dataField: "smpTot",
        headerText: "시료수",
        width: 80
    }, {
        dataField: "notJdgSmpCnt",
        headerText: "부적합",
        width: 80
    }, {
        dataField: "reqDt",
        headerText: "의뢰일자",
        width: 80
    }, {
        dataField: "sampleArivDt",
        headerText: "시료도착일",
        width: 80
    }, {
        dataField: "deadlineDt",
        headerText: "처리기한",
        width: 80
    }, {
        dataField: "reqDeptNm",
        headerText: "의뢰부서",
        width: 80
    }, {
        dataField: "reqUserNm",
        headerText: "의뢰담당자",
        width: 80
    }];
    const properties = {
        showRowNumColumn: true,
        noDataMessage: "목록이 없습니다.",
        height: 300
    };

    AUIGrid.create("#popThreeDaysPastGrid01", co1, properties);
    const data = fnAjaxAction("selectMainPopBecauseThreedaysPastDueDate.lims");
    AUIGrid.setGridData("#popThreeDaysPastGrid01", data);
}

function initEvent() {
	//닫기
    document.querySelector("#popThreeDaysPast_BtnGoPage").addEventListener("click", () => {
        opener.parent.locationPageFromPopupFunc();
        window.close();
    });

	//닫기
    document.querySelector("#popThreeDaysPast_BtnClose").addEventListener("click", () => {
        window.close();
    });
    //다시보지않음 체크

    document.querySelector("form[name=pop] input[type=checkbox]").addEventListener("click", () => {
        const id = document.querySelector("form[name=pop] input[type=checkbox]").id;
        if (id === 'popChk') {
            closeWin();
        }
    });
}

function closeWin() {
    const data = fnAjaxAction("donePopHidingTodayInArReq.lims", null);
    if (data != 0) {
        self.close();
    }
}

function popResize() {
    let strWidth;
    let strHeight;

    if (window.innerWidth && window.innerHeight && window.outerWidth && window.outerHeight) {
        strWidth = $('#popThreeDaysPastWrap').outerWidth() + (window.outerWidth - window.innerWidth);
        strHeight = $('#popThreeDaysPastWrap').outerHeight() + (window.outerHeight - window.innerHeight);
    } else {
        var strDocumentWidth = $(document).outerWidth();
        var strDocumentHeight = $(document).outerHeight();
        window.resizeTo(strDocumentWidth, strDocumentHeight);

        var strMenuWidth = strDocumentWidth - $(window).width();
        var strMenuHeight = strDocumentHeight - $(window).Height();

        strWidth = $('#popThreeDaysPastWrap').outerWidth() + strMenuWidth;
        strHeight = $('#popThreeDaysPastWrap').outerHeight() + strMenuHeight;
    }
    if (strWidth < 1100) {
        strWidth = 1100;
    }
    window.resizeTo(strWidth, strHeight);
}
</script>
</head>

<body>
<div>
	<div id="popThreeDaysPastWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>목록</h6>
			<div class="tbBtnBox">
				<button type="button" id="popThreeDaysPast_BtnGoPage" class="tbBtn">바로가기</button>
				<button type="button" id="popThreeDaysPast_BtnClose" class="tbBtn">닫기</button>
			</div>
		</article>
		<div id="popThreeDaysPastGrid01" class="gridResize"></div>
	</div>
	<div>
		<form name="pop" onsubmit="return false;">
			<p style="text-align: center; vertical-align: middle; padding-top: 10px;">
				<input type="checkbox" name="popChk" id="popChk" value="">
				오늘 하루 열지 않기<a href="javascript:history.onclick=closeWin()"></a>
			</p>
		</form>
	</div>
</div>
</body>