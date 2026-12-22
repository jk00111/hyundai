<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>사업장찾기</title>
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
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.jqeury.plugin.js'/>"></script>
<style type="text/css">
.left {
	text-align:left;
}
</style>
<script type="text/javascript">
$(document).ready(function() {
	//alert('${session.roleNo}')

	initGridCm1201P();
	initEventCm1201P();

});
function initGridCm1201P () {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "bizplcNm",
		headerText : "사업장",
		visible : true
	},{
		dataField : "bizplcCd",
		headerText : "사업장코드",
		width: "20%",
		visible : false
	}];

	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "singleRow",
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다."
	}

	// 실제로 #grid_brand_pop 에 그리드 생성
	AUIGrid.create("#grid_brand_pop", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_brand_pop", "cellDoubleClick", function( event ) {
		var returnValue = {bizplcNm:event.item.bizplcNm,bizplcCd:event.item.bizplcCd};
		window.opener.bizplcGetReturnValue(returnValue);
		window.close();
	});

}
function initEventCm1201P () {
	//조회
	$('#cm1201Btn01').click(function (){
		searchGridCm1201P("#grid_brand_pop");
	});
	//선택
	$('#cm1201Btn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_brand_pop");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {bizplcNm:selectedItems[0].item.bizplcNm,bizplcCd:selectedItems[0].item.bizplcCd};
			window.opener.bizplcGetReturnValue(returnValue);
			window.close();
		}
	});
	//엔터조회 이벤트
	fn_Enter_Search("brandSeachForm", "cm1201Btn01");
}
function searchGridCm1201P(grid) {
	fn_search_grid("selectBizplcList.hdwp", "brandSeachForm", grid);
}
</script>
</head>
<body>

<div class="subPopInner subPopInner01">
	<article class="subConStit">
	<h6>사업장 목록</h6>
	<div class="tbBtnBox">
		<button id="cm1201Btn01" class="tbBtn">조회</button>
		<button id="cm1201Btn02" class="tbBtn">선택</button>
	</div>
	</article>

	<form id="brandSeachForm" name="brandSeachForm" onsubmit="return false;">
	<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
	<input type="hidden" id="viewRole" name="viewRole" />
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd20p">사업장명</th>
	    <td>
	    	<input type="text" id="bizplcNm" name="bizplcNm" class="wd80p"/><br>
	    	※사업장명을 입력 후 [조회]하시면 빠르게 검색하실 수 있습니다.
	    </td>
	    </tr>
	</table>
	</form>
	<div id="grid_brand_pop" class="w100p"></div>
</div>

</body>