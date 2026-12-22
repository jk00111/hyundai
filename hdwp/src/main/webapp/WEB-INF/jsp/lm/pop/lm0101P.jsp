<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>자사유형관리</title>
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

	$('#lm0101pBtn02').hide();
	$('#cm1202Btn02_s').hide();

	var codeList = fnAjaxAction2("selectListPrdBigOrder.hdwp", null, 'POST');
	initPopSearch(codeList);
	initPopGrid();
	initPopEvent();

	$('.popContent').css("left", "150px");
	//$('.popContent').css('marginTop', "50px");
	//$(window).trigger('resize');
});

function initPopSearch(codeList){
	var kaLst   = getCodeList(codeList, "ka"); //식약처 대분류
	var kdLst   = getCodeList(codeList, "kd"); //자사 대분류
	jsonComboForm("hrnkPrdlstCd", "NON", null, "popSearchForm01", kdLst);
	jsonComboForm("hrnkPrdlstCd", "NON", null, "popSearchForm02", kaLst);
}

function initPopGrid(codeList){
	var grid01 = "#popGrid01";
	var grid02 = "#popGrid02";

	var columnLayout = [
						{ dataField : "prdlstSe",     headerText : "식품유형 분류", style : "tbLft"},
						{ dataField : "prdlstNm",     headerText : "식품유형", style : "tbLft"} ,
						{ dataField : "prdlstCd",     headerText : "식품유형코드", visible : false} ,
	                   ];
	AUIGrid.create(grid01, columnLayout, {
    	selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
    	noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.create(grid02, columnLayout, {
    	selectionMode : "multipleCells",// 선택모드
    	triggerSelectionChangeOnCell:true,
    	noDataMessage:"식약처 식품 유형이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.bind(grid01, "cellDoubleClick", function( event ) {
		$('#lm0101pBtn02').click();
	});
	AUIGrid.bind(grid02, "cellDoubleClick", function( event ) {
		$('#cm1202Btn02_s').click();
	});
}

function initPopEvent(){
	var popGrid01 = "#popGrid01";
	var popGrid02 = "#popGrid02";

	var obj = $(".popupWrap").find('button, input[type=reset], input:checkbox');
	//자사 유형 선택 목록 조회
	$('#lm0101pBtn01').on("click", function(){
		fn_search_grid("selectListKaPrdlstSe.hdwp","popSearchForm01", popGrid01, obj);
	});

	//식약처 유형 선택 목록 조회
	$('#cm12Btn01').on("click", function(){
		fn_search_grid("selectListKdPrdlstSe.hdwp","popSearchForm02", popGrid02, obj);
	});

	$('#lm0101pBtn03').on("click", function(){
		window.close();
	});

	//반영
	$('#lm0101pBtn02').on("click", function(){
		if(typeof window.opener.popLm01Reteun == 'function'){
			var selectedItems = AUIGrid.getSelectedItems("#popGrid01");
			if(selectedItems.length > 1 || selectedItems.length == 0){
				alert('한 건의 식품유형을 선택해주세요.');
			}else if(confirm('선택한 내용을 반영하시겠습니까?')){
				var addItem = {
						prdlstNm:selectedItems[0].item.prdlstNm
					,   prdlstCd:selectedItems[0].item.prdlstCd
					, 	etc:"${lm01VO.etc}"
				}
				window.opener.popLm01Reteun(addItem);
				$('#lm0101pBtn03').click();
			}
		}
	});

	//반영
	$('#cm1202Btn02_s').on("click", function(){
		if(typeof window.opener.popLm01Reteun == 'function'){
			var selectedItems = AUIGrid.getSelectedItems("#popGrid02");
			if(selectedItems.length > 1 || selectedItems.length == 0){
				alert('한 건의 식품유형을 선택해주세요.');
			}else if(confirm('선택한 내용을 반영하시겠습니까?')){
				var addItem = {
						prdlstNm:selectedItems[0].item.prdlstNm
					,   prdlstCd:selectedItems[0].item.prdlstCd
					, 	etc:"${lm01VO.etc}"
				}
				window.opener.popLm01Reteun_s(addItem);
				$('#lm0101pBtn03').click();
			}
		}
	});


}
//닫기
$('#lm0101pBtn03').click(function (){
	window.close();
});
</script>
</head>
<body>
	<div id="popContent">
		<section class="subConArea hei400">
			<div class="conLine gd_w50p">
				<article class="subConStit">
	            	<h6>식약처 식품 유형 선택</h6>
	            	<div class="tbBtnBox">
						<button type="button"  id="cm12Btn01" class="tbBtn">조회</button>
	           		</div>
	            </article>

	            <form id="popSearchForm02" name="popSearchForm02">
	            	<table class="tb02 mgT10 mgB20">
	            		<tr>
	            			<th>대분류</th>
	            			<td>
	            				<select id="hrnkPrdlstCd" name="hrnkPrdlstCd"></select>
	            			</td>
	            			<th>유형명</th>
	            			<td><input type="text" id="prdlstSe" name="prdlstSe" value="<c:out value='${prdlstNm}'/>"></td>
	            		</tr>
	            	</table>
	            </form>

				<div id="popGrid02" class="gridResize"></div>
			</div>

	<div class="conLine gd_w50p">
		<article class="subConStit">
	      	<h6>자사유형 선택</h6>
	          	<div class="tbBtnBox">
					<button type="button"  id="lm0101pBtn01" class="tbBtn">조회</button>
	       		</div>
	    </article>

	    <form id="popSearchForm01" name="popSearchForm01" onsubmit="return false;">
	    	<table class="tb02 mgT10 mgB20">
	       		<tr>
	     			<th>대분류</th>
	       			<td>
	       				<select id="hrnkPrdlstCd" name="hrnkPrdlstCd"></select>
	       			</td>
	       			<th>유형명</th>
	       			<td><input type="text" id="prdlstSe" name="prdlstSe" value="<c:out value='${prdlstSe}'/>" ></td>
	       		</tr>
	       	</table>
	    </form>

		<div id="popGrid01" class="gridResize"></div>
		</div>
	</section>
		<article class="subConStit">
	    	<div class="tbBtnBox">
				<button type="button"  id="lm0101pBtn02" class="tbBtn">반영</button>
				<button type="button"  id="cm1202Btn02_s" class="tbBtn">반영</button>
				<button type="button" id="lm0101pBtn03" class="tbBtn">닫기</button>
	       	</div>
	    </article>
	</div>
</body>



