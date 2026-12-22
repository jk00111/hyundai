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
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>
<%-- <script type="text/javascript" src="<c:url value='/js/basicM.js'/>"></script> --%>

<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.form.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.message.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>

<script type="text/javascript">
$(document).ready(function() {
	//해당점
	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P05"});
	jsonComboForm("brofc", "${session.brofc}", "","mbSub01Iform", brofcLst);
	jsonComboForm("brofc", "${session.brofc}", "ALLNAME","mbBrandSeachForm", brofcLst);
	jsonComboForm("brofc", "${session.brofc}", "ALLNAME","mbUserSeachForm", brofcLst);
	//점검유형코드
	var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd:'^[H][0-9]{2}'});
	jsonComboForm("chekTyCd", "", "","mbSub01Iform", chekTyCdLst);

	//연구소가 아니면 해당점 선택잠김 → 변경할 수 있음 안됨 브랜드에 따라 선택됨(팝업)
	if('${session.labSeYn}' != 'Y')
		$('#mbBrandSeachForm').find('#brofc').prop('disabled', true);

	//달력
	fnDatePickerImg("chekDt");
	$('#mbSub01Iform').find('#chekDt').val(fnGetToday(0,0));

	initBtnEvent();
	initGridMbBrandPop();
	initGridMbLimsUserPop();
});
function initGridMbBrandPop () {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "brofc",
		headerText : "점명",
		visible : false
	},{
		dataField : "brofcNm",
		headerText : "점명",
		width: "25%"
	},{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		width: "25%",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbMbLft"
	}];
	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호",
	}
	// 실제로 #grid_brand_pop 에 그리드 생성
	AUIGrid.create("#grid_mb_brand_pop", columnLayout, auiGridProps);

	//더블클릭
	AUIGrid.bind("#grid_mb_brand_pop", "cellClick", function( event ) {
		//var returnValue = {brandMstCd:event.item.brandMstCd,brandNm:event.item.brandNm, brofc:event.item.brofc};
		$('#mbSub01Iform').find('#brandMstCd').val(event.item.brandMstCd);
		$('#mbSub01Iform').find('#brandNm').val(event.item.brandNm);
		$('#mbSub01Iform').find('#brofc').val(event.item.brofc);
		$('#sub01IPopUpBtn02').click();
	});
}
function initGridMbLimsUserPop () {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "userId",
		headerText : "사용자아이디",
		width: "35%",
		style: "tbMbLft"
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
	AUIGrid.create("#grid_mb_limsUser_pop", columnLayout, auiGridProps);
	//더블클릭
	AUIGrid.bind("#grid_mb_limsUser_pop", "cellClick", function( event ) {
		$('#mbSub01Iform').find('#limsId').val(event.item.userId);
		$('#mbSub01Iform').find('#limsNm').val(event.item.userNm);
		$('#sub01IPopUp2Btn02').click();
	});
}
function initBtnEvent () {
	//브랜드 찾기 버튼 클릭
	$('#mbSub01Btn02').click(function(){
		$('.popup_bg').css('display', 'block');
		$('#popup1>.popup').css('display', 'block');
		$('#popup1>.popup').css('position', 'absolute');
		$('#popup1>.popup').css('top', Math.max(0, (($(window).height()-$('#popup1>.popup').outerHeight())/2)+$(window).scrollTop()) + "px");
		$('#popup1>.popup').css('left',Math.max(0, (($(window).width()-$('#popup1>.popup').outerWidth())/2)+$(window).scrollLeft()) + "px");

		AUIGrid.resize("#grid_mb_brand_pop");
	});
	$('#sub01IPopUpBtn02').click(function(){
		$('.popup_bg').css('display', 'none');
		$('#popup1>.popup').css('display', 'none');
	});
	//수검자 찾기 버튼
	$('#mbSub01Btn03').click(function(){
		$('.popup_bg').css('display', 'block');
		$('#popup2>.popup').css('display', 'block');
		$('#popup2>.popup').css('position', 'absolute');
		$('#popup2>.popup').css('top', Math.max(0, (($(window).height()-$('#popup2>.popup').outerHeight())/2)+$(window).scrollTop()) + "px");
		$('#popup2>.popup').css('left',Math.max(0, (($(window).width()-$('#popup2>.popup').outerWidth())/2)+$(window).scrollLeft()) + "px");

		AUIGrid.resize("#grid_mb_limsUser_pop");
	});
	$('#sub01IPopUp2Btn02').click(function(){
		$('.popup_bg').css('display', 'none');
		$('#popup2>.popup').css('display', 'none');
	});
	//점검등록
	$('#mbSub01Btn01').click(function(){
		//validation check
		if(formValidationCheck("mbSub01Iform"))
			return;

		//DB다녀오기
		var param = $('#mbSub01Iform').serializeFormJSON();
		param.chekTyCd = $('#mbSub01Iform').find('#chekTyCd').val();
		param.chekObjCd = $('#mbSub01Iform').find('#brandMstCd').val();
		param.chekRegSeq = 'max';
		param.chekObjSeq = 1;
		var mbSub01ICheck = fnAjaxAction2("sc/sc0101ICheckInsert.hdwp", JSON.stringify(param),'POST');
		if(mbSub01ICheck) {
			alert("동일한 일자의 " + $('#chekTyCd option:selected').text() + "이 등록되어 있습니다.");
			return;
		}
		param.viewType = 'M';

		var f = $('<form>', {
			'action':'mbSub02I.hdwp',
			'method':'post'
		});
		for(var i in param) {
			f.append($('<input>', {
				"name":i,
				"value":param[i],
				"type":"hidden"
			}));
		}
		f.appendTo($('body'));
		f.submit();

		//$(location).attr('href', 'mbSub02I.hdwp?' + $.param(param));
	});


	//popup Btn
	$('#sub01IPopUpBtn03').click(function(){
		var chk = $('#brofc', '#mbBrandSeachForm').prop('disabled');
		if(chk)
			$('#brofc', '#mbBrandSeachForm').prop('disabled', false);
		fn_search_grid("/cm/selectBrandList.hdwp", "mbBrandSeachForm", "#grid_mb_brand_pop");
		if(chk)
			$('#brofc', '#mbBrandSeachForm').prop('disabled', chk);
	});
	$('#sub01IPopUpBtn04').click(function(){
		//선택
		var selectedItems = AUIGrid.getSelectedItems("#grid_mb_brand_pop");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {brandMstCd:selectedItems[0].item.brandMstCd,brandNm:selectedItems[0].item.brandNm, brofc:selectedItems[0].item.brofc};
			$('#mbSub01Iform').find('#brandMstCd').val(selectedItems[0].item.brandMstCd);
			$('#mbSub01Iform').find('#brandNm').val(selectedItems[0].item.brandNm);
			$('#mbSub01Iform').find('#brofc').val(selectedItems[0].item.brofc);
			$('#sub01IPopUpBtn02').click();
		}
	});

	$('#sub01IPopUp2Btn03').click(function(){
		fn_search_grid("/sc/selectChekUserList.hdwp", "mbUserSeachForm", "#grid_mb_limsUser_pop");
	});
	$('#sub01IPopUp2Btn04').click(function(){
		//선택
		var selectedItems = AUIGrid.getSelectedItems("#grid_mb_limsUser_pop");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {brandMstCd:selectedItems[0].item.brandMstCd,brandNm:selectedItems[0].item.brandNm, brofc:selectedItems[0].item.brofc};
			$('#mbSub01Iform').find('#limsId').val(selectedItems[0].item.userId);
			$('#mbSub01Iform').find('#limsNm').val(selectedItems[0].item.userNm);
			$('#sub01IPopUp2Btn02').click();
		}
	});
	//목록으로
	$('#mbSub01Ibtn02M').click(function(){
		location.href = 'mbMain.hdwp';
	});
}
</script>
</head>
<body>
<!-- 팝업 배경 시작 -->
<div class="popup_bg"></div>
<!-- 팝업 배경 끝 -->
<!-- 팝업 wrap 시작 -->
<section class="popupWrap" id="popup1">
    <!-- 팝업 시작 -->
    <!-- 팝업 세로는 자동지정이지만, 가로는 지정해줘야한다. wd00의 00은 픽셀 사이즈 1~100은 1단위, 1000은 10단위-->
    <!-- popup01은 popup-button01에 맞추는등, 숫자를 맞춰준다 -->
    <div class="popup wd100p">

           <!-- 팝업 내부 컨텐츠 시작 -->
		<article class="subConStit">
		<h6>브랜드관리</h6>
		<div class="tbBtnBox" style="float: right;">
			<button type="button" class="tbBtn" id="sub01IPopUpBtn03">조회</button>
			<button class="tbBtn" id="sub01IPopUpBtn04">선택</button>
			<input type="reset" id="sub01IPopUpBtn02" value="취소">
		</div>
		</article>
		<form id="mbBrandSeachForm">
			<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}">
            <table class="tb01 mgT10 mgB10">
            	<tr>
            		<th class="wd30p">해당점</th>
					<td>
						<select id="brofc" name="brofc" class="wd100p"></select>
					</td>
				</tr>
				<tr>
	                <th class="wd30p">브랜드명</th>
					<td>
						<input type="text" name="brandNm" id="brandNm" class="wd100p">
					</td>
				</tr>
            </table>
           </form>
		<div id="grid_mb_brand_pop" class="w100p"></div>

		<article class="mgCt mgT10" style="float: right;">
		</article>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
<!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->

<!-- 팝업 wrap 시작 -->
<section class="popupWrap" id="popup2">
    <!-- 팝업 시작 -->
    <!-- 팝업 세로는 자동지정이지만, 가로는 지정해줘야한다. wd00의 00은 픽셀 사이즈 1~100은 1단위, 1000은 10단위-->
    <!-- popup01은 popup-button01에 맞추는등, 숫자를 맞춰준다 -->
    <div class="popup wd100p">

           <!-- 팝업 내부 컨텐츠 시작 -->
		<article class="subConStit">
		<h6>수검자관리</h6>
		<div class="tbBtnBox" style="float: right;">
			<button type="button" class="tbBtn" id="sub01IPopUp2Btn03">조회</button>
			<button type="button" class="tbBtn" id="sub01IPopUp2Btn04">선택</button>
			<input type="reset" id="sub01IPopUp2Btn02" value="취소">
		</div>
		</article>
		<form id="mbUserSeachForm">
            <table class="tb01 mgT10 mgB10">
            	<tr>
            		<th class="wd30p">해당점</th>
					<td>
						<select id="brofc" name="brofc" class="wd100p"></select>
					</td>
				</tr>
				<tr>
	                <th class="wd30p">수검자</th>
					<td>
						<input type="text" name="userNm" id="userNm" class="wd100p"/>
					</td>
				</tr>
            </table>
           </form>
		<div id="grid_mb_limsUser_pop" class="w100p"></div>

		<article class="mgCt mgT10" style="float: right;">
		</article>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
<!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->

<div id="wrap">

	<header class="mainHeader">
	<span id="mbSub01Ibtn02M">〈</span>&nbsp;<span>체크리스트등록</span>
	</header>

	<section class="mainLst">

		<article class="mainConArea">
		<h6>기본정보</h6>

		<form id="mbSub01Iform">
			<input type="hidden" id="userId" name="userId" value="${session.userId}">
			<input type="hidden" id="chekRegSeq" name="chekRegSeq"/>
			<table class="tb02 mgT10 mgB10">
				<tr>
				    <th>부서</th>
				    <td>${session.deptNm}</td>
				    <th>점검자</th>
				    <td>${session.userNm}</td>
				</tr>
				<tr>
					<th class="ensTh">해당점</th>
					<td colspan="3">
						<select id="brofc" name="brofc" class="wd60p inputCheck" disabled="disabled"></select>
					</td>
				</tr>
				<tr>
					<th class="ensTh">브랜드</th>
					<td colspan="3">
						<input type="hidden" name="brandMstCd" id="brandMstCd" class="inputCheck">
						<input type="text" name="brandNm" id="brandNm" readonly="readonly" class="wd60p inputCheck">
						<button type="button" id="mbSub01Btn02" class="mgL5 tbBtn popup-button">찾기</button>
					</td>
				</tr>

				<tr>
					<th class="ensTh">점검일자</th>
					<td colspan="3">
						<div class="dateBox">
						<input type="text" id="chekDt" name="chekDt" readonly="readonly" class="inputCheck wd120"/>
						</div>
					</td>
				</tr>
				<tr>

				<tr>
					<th class="ensTh">수검자</th>
					<td colspan="3">
						<input type="hidden" name="limsId" id="limsId">
						<input type="text" name="limsNm" id="limsNm" readonly="readonly" class="wd60p inputCheck">
						<button type="button" id="mbSub01Btn03" class="mgL5 tbBtn popup-button">찾기</button>
					</td>
				</tr>
				<tr>

				<tr>
					<th class="ensTh">점검유형</th>
					<td colspan="3">
						<select name="chekTyCd" id="chekTyCd" class="wd60p inputCheck"></select>
					</td>
				</tr>
			</table>
			<button type="button" id="mbSub01Btn01" class="tbBtn hei30 lh30 wd100p mgB10">점검등록</button>
		</form>
		</article>
	</section>

	<div class="logoMb psA psB0 psMd psCt mgT470"> <span class="psR psT40 ftSz18">체크리스트 점검</span> </div>

</div>

</body>
</html>
