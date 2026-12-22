<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>수검자 관리</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initGridSc0103P();
	initGridBtnEvent();

	if(!fnIsEmpty("${sc01VO.brofc}"))
		searchGridSc0103P();
});
function initGridSc0103P () {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "userId",
		headerText : "사용자아이디",
		width: "25%",
		style: "tbLft"
	},{
		dataField : "userNm",
		headerText : "사용자명"
	}];
	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
	}
	// 실제로 #grid_brand_pop 에 그리드 생성
	AUIGrid.create("#grid_sc0103P", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_sc0103P", "cellDoubleClick", function( event ) {
		var returnValue = {userId:event.item.userId,userNm:event.item.userNm};
		window.opener.getUserReturnValue(returnValue);
		window.close();
	});
}
//조회
function searchGridSc0103P () {
	fn_search_grid("selectGchekUserList.hdwp", "sc0103Pform", "#grid_sc0103P");
}
function initGridBtnEvent () {
	//조회
	$('#sc0103Pbtn01').click(function (){
		searchGridSc0103P();
	});
	//선택
	$('#sc0103Pbtn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_sc0103P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {userId:selectedItems[0].item.userId,userNm:selectedItems[0].item.userNm};
			window.opener.getUserReturnValue(returnValue);
			window.close();
		}
	});
	//엔터조회 이벤트
	fn_Enter_Search("sc0103Pform", "sc0103Pbtn01");
}
</script>
</head>
<body>
<div class="subPopInner subPopInner01">
	<article class="subConStit">
	<h6>수검자 목록</h6>
	<div class="tbBtnBox">
		<button id="sc0103Pbtn01" class="tbBtn">조회</button>
		<button id="sc0103Pbtn02" class="tbBtn">선택</button>
	</div>
	</article>
	<form id="sc0103Pform" name="sc0103Pform" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
		    <th>수검자명</th>
		    <td>
		    	<input id="userNm" name="userNm"></input>
		    </td>
		    </tr>
		</table>
	</form>
	<div id="grid_sc0103P" class="w100p"></div>
</div>
</body>