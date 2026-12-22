<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>사용자조회(연구소)</title>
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
	initGrid();
	initEvent();

	//기본 조회
	searchGrid("#grid_labUser");
});
function initGrid() {
	//칼럼 레이아웃 작성
	var columnLayout = [
	                    { dataField : "userCd",        headerText : "사용자코드", visible : false} ,
	                    { dataField : "userId",        headerText : "사용자ID"} ,
	                    { dataField : "labSeYn",       headerText : "연구소구분YN_Y연구소", visible : false} ,
	                    { dataField : "labDeptCd",     headerText : "연구소부서코드", visible : false} ,
	                    { dataField : "deptCd",     headerText : "연구소부서코드", visible : false} ,
	                    { dataField : "deptname",     headerText : "연구소부서이름", visible : false} ,
	                    { dataField : "userNm",        headerText : "사용자명"}
	];

	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "singleRow",
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다."
	}

	// 실제로 #grid_labUser 에 그리드 생성
	AUIGrid.create("#grid_labUser", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_labUser", "cellDoubleClick", function( event ) {
		var returnValue = {userId:event.item.userId,userNm:event.item.userNm,
							deptCd:event.item.deptCd,deptname:event.item.deptname};
		window.opener.getReturnAnswerValue2(returnValue);
		window.close();
	});

}
function initEvent() {
	//조회
	$('#cm1301Btn01').click(function (){
		searchGrid("#grid_labUser");
	});
	//선택
	$('#cm1301Btn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_labUser");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {userId:selectedItems[0].item.userId,userNm:selectedItems[0].item.userNm,
								deptCd:selectedItems[0].item.deptCd,deptname:selectedItems[0].item.deptname};
			window.opener.getReturnAnswerValue2(returnValue);
			window.close();
		}
	});
	//엔터조회 이벤트
	fn_Enter_Search("labUserSeachForm", "cm1301Btn01");
}
function searchGrid(grid) {
	fn_search_grid("selectListLabUser2.hdwp", "labUserSeachForm", grid);
}
</script>
</head>
<body>

<div class="subPopInner subPopInner01">
	<article class="subConStit">
	<h6>연구소 사용자 조회</h6>
	<div class="tbBtnBox">
		<button id="cm1301Btn01" class="tbBtn">조회</button>
		<button id="cm1301Btn02" class="tbBtn">선택</button>
	</div>
	</article>

	<form id="labUserSeachForm" name="labUserSeachForm" onsubmit="return false;">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th>사용자명</th>
	    <td>
	    	<input type="text" id="userNm" name="userNm" class="wd200"/>
	    </td>
	    </tr>
	</table>
	</form>
	<div id="grid_labUser" class="w100p"></div>
</div>

</body>