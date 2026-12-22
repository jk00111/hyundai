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

<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.form.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<style type="text/css">
</style>
<script type="text/javascript" >
$(document).ready(function() {
	//전체보기 숨김
	if('${sc01VO.viewType}' == 'MP')
		$('#mbSub01DBtn02D').hide();
	else
		$('#mbSub01DBtn03D').hide();

	$('#mbSub01DBtn01D').hide();

	//수정버튼 권한주기
	if('${sc01VO.chekProgsStepCd}' == 'A') {
		if('${sc01VO.checkId}' == '${session.userId}')
			$('#mbSub01DBtn01D').show();
	} else if('${sc01VO.chekProgsStepCd}' == 'C') {
		if('${sc01VO.limsId}' == '${session.userId}')
			$('#mbSub01DBtn01D').show();
	}
	if('${session.labSeYn}' == 'Y')
		$('#mbSub01DBtn01D').show();

	//이미지가 있을경우 img View
	fnImgViewSetting();
	fnItemCount();
	fnBtnEventSetting();
	initRadioSetting();
});
function initRadioSetting () {
	$("input:radio").each(function(){
		var id = $(this).prop("id");
		var sVal = $('#' + id).val();
		var sSplit = sVal.split('ㅹ');

		var name = $(this).prop("name");
		var cnt = name.replaceAll('radio', '');
		var fgDtlCd = $('#chekEvalFgDtlCd'+cnt).val();

		if(!fnIsEmpty(fgDtlCd)) {
			if(sSplit[0] == fgDtlCd)
				$('#' + id).prop("checked", true);
		} else if(parseInt(sSplit[1]) == 0)
			$('#' + id).prop("checked", true);
	});
}
function fnItemCount () {
	var cnt=0;
	$('.mCount').each(function(){
		var id = $(this).prop("id");
		var sVal = $('#' + id).val();
		var newVal = ++cnt;
		if(newVal < 10)
			newVal = '&nbsp;'+newVal+'&nbsp;'
		$('#'+id).html(newVal);
	});
}
function fnDefaultData (sSeq, seq) {
	var data = {};
	data.chekTyCd = '${sc01VO.chekTyCd}';
	data.chekDt = '${sc01VO.chekDt}';
	data.chekObjCd = '${sc01VO.chekObjCd}';
	data.chekObjSeq = 1;
	data.chekRegSeq = $('#chekRegSeq'+sSeq).val();
	data.chekItmJ1LvlCd = $('#chekItmJ1LvlCd'+sSeq).val();
	data.chekItmJ2LvlCd = $('#chekItmJ2LvlCd'+sSeq).val();
	data.chekItmJ3LvlCd = $('#chekItmJ3LvlCd'+sSeq).val();
	data.chekItmJ4LvlCd = $('#chekItmJ4LvlCd'+sSeq).val();
	data.chekItmJ5LvlCd = $('#chekItmJ5LvlCd'+sSeq).val();

	if(!fnIsEmpty(seq)) {
		if(seq == 1 || seq == 2 || seq == 3)
			data.chekProgsSeq = 1;
		else
			data.chekProgsSeq = 2;
	}
	return data;
}
function fnImgFileView (sSeq, rSeq, desc) {
	var data = fnDefaultData(sSeq, rSeq);
	data.itmSeq = rSeq;

	var imSeq = '1';
	if(rSeq == '4' || rSeq == '5' || rSeq == '6')
		imSeq = '2';

	var str = $.param(data);
	var preHtml = $('#mbImg'+imSeq+'View'+sSeq).html();

	preHtml += '<img id="mb'+rSeq+'View'+sSeq+'" class="hei130"></img>';
	$('#mbImg'+imSeq+'View'+sSeq).html(preHtml);

	if(!fnIsEmpty(desc))
		$('#mbImg'+imSeq+'View'+sSeq).html(preHtml + '<div id="chekImg'+rSeq+'ExplnDesc'+sSeq+'" class="mgB5">'+desc+'</div>');
	$('#mb'+rSeq+'View'+sSeq).attr('src', '/sc/chekLstImgView.hdwp?' + str);

}
function fnImgViewSetting () {
	$('input[name="imgYn"]').each(function(){
		var id = $(this).prop("id");
		var sVal = $('#' + id).val();
		if(!fnIsEmpty(sVal)) {
			//이미지 찾으로 가기 ㅎㅎ
			var sSeq = id.replaceAll('imgYn', '');
			var data = fnDefaultData(sSeq, '');
			var json = fnAjaxAction('/sc/selectChekLstFileList.hdwp', data);

			if(!fnIsEmpty(json)) {
				for(var i in json) {
					var rSeq = json[i].itmSeq;
					var desc = json[i].chekImgExplnDesc;
					fnImgFileView(sSeq, rSeq, desc);
				}
			}
		}
	});
}
//area엔터키 replace
String.prototype.replaceAll = function(target, replacement) {
	var reg = new RegExp(target, 'g');
	return this.replace(reg, replacement);
}
function fnChekPointTbSetting (sVal) {
	var param = $('#mbSub02Iform').serializeFormJSON();
	param.viewType = sVal;
	fnSubmit(param, 'mbSub01D.hdwp');
}
function fnBtnEventSetting () {
	//지적사항만 보기
	$('#mbSub01DBtn02D').click(function(){
		fnChekPointTbSetting('MP');
	});
	//전체보기
	$('#mbSub01DBtn03D').click(function(){
		fnChekPointTbSetting('M');
	});
	//수정버튼 클릭
	$('#mbSub01DBtn01D').click(function(){
		//A면 02I로.. C면 03I로 D는 결재가 상신이후.. 반려는 C 이동불가  CHEK_PROGS_STEP_CD
		var proc = '${sc01VO.chekProgsStepCd}';
		var actionString = 'mbSub01D.hdwp';
		if(proc == 'D') {
			alert("결재가 진행중이거나 완료된 리스트입니다.");
			return;
		} else if(proc == 'A') {
			//mbSub02I로 이동
			var param = $('#mbSub02Iform').serializeFormJSON();
			param.saveType = 'U';
			param.viewType = 'M';

			fnSubmit(param, actionString);

		} else {
			//mbSub03I로 이동
			var param = $('#mbSub02Iform').serializeFormJSON();
			param.saveType = 'CU';
			param.viewType = 'M';

			fnSubmit(param, actionString);

			//$(location).attr('href', 'mbSub01D.hdwp?' + $.param(param));
		}
	});
	//목록으로
	$('#mbSub01DBtn04D').click(function(){
		if('${session.labSeYn}' != 'Y' && fnIsEmpty('${session.brofc}')) {
			alert("사용자정보에 점 정보를 먼저 등록해주세요");
			return;
		}
		location.href = 'mbSub01S.hdwp';
	});
}
function fnSubmit (param, actionString) {
	var f = $('<form>', {
		'action':actionString,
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
}
</script>
</head>

<body>

<div id="wrap">

	<header class="mainHeader">
	<span id="mbSub01DBtn04D">〈</span>&nbsp;<span>${sc01VO.chekTyNm}</span>
	<div style="float: right" class="mgR10">
	<button type="button" class="tbBtn" id="mbSub01DBtn02D">지적보기</button>
	<button type="button" class="tbBtn" id="mbSub01DBtn03D">전체보기</button>
	<button type="button" class="tbBtn" id="mbSub01DBtn01D">수정</button>
	</div>
	</header>

	<section class="mainLst">

		<article class="mainConArea">
		<h6>기본정보</h6>

		<form id="mbSub02Iform">
			<input type="hidden" id="userId" name="userId" value="${session.userId}">
			<input type="hidden" id="chekTyCd" name="chekTyCd" value="${sc01VO.chekTyCd}"/>
			<input type="hidden" id="chekRegSeq" name="chekRegSeq" value="${sc01VO.chekRegSeq}"/>
			<input type="hidden" id="chekDt" name="chekDt" value="${sc01VO.chekDt}"/>
			<input type="hidden" id="chekObjCd" name="chekObjCd" value="${sc01VO.chekObjCd}"/>
			<input type="hidden" id="chekObjSeq" name="chekObjSeq" value="${sc01VO.chekObjSeq}"/>
		</form>
		<table class="tb02 mgT10 mgB10">
			<tr>
			    <th>부서</th>
			    <td>${sc01VO.deptNm}</td>
			    <th>점검자</th>
			    <td>${sc01VO.checkNm}</td>
			</tr>
			<tr>
				<th class="ensTh">해당점</th>
				<td>
					<input type="hidden" name="brofc" id="brofc" value="${sc01VO.brofc}" class="inputCheck">
					${sc01VO.brofcNm}
				</td>
				<th>점수</th>
			    <td>${sc01VO.chekTotscVal} 점</td>
			</tr>
			<tr>
				<th class="ensTh">브랜드</th>
				<td colspan="3">
					<input type="hidden" name="chekObjCd" id="chekObjCd" value="${sc01VO.chekObjCd}" class="inputCheck">
					${sc01VO.brandNm}
				</td>
			</tr>

			<tr>
				<th class="ensTh">점검일자</th>
				<td colspan="3">
					<div class="dateBox">
					${sc01VO.chekDt}
					</div>
				</td>
			</tr>
			<tr>

			<tr>
				<th>수검자</th>
				<td colspan="3">
					<input type="hidden" name="limsId" id="limsId">
					${sc01VO.limsNm}
				</td>
			</tr>
			<tr>
		</table>
		<h6>점검항목</h6>
		<table class="tb02 mgT10 mgB10">
			<c:forEach items="${sc01VO.list}" var="item" varStatus="status">
				<input type="hidden" id="chekRegSeq${status.index+1}" value="${item.chekRegSeq}"/>
				<input type="hidden" id="chekEvalFgCd${status.index+1}" value="${item.chekEvalFgCd}"/>
				<input type="hidden" id="chekItmJ1LvlCd${status.index+1}" value="${item.chekItmJ1LvlCd}"/>
				<input type="hidden" id="chekItmJ2LvlCd${status.index+1}" value="${item.chekItmJ2LvlCd}"/>
				<input type="hidden" id="chekItmJ3LvlCd${status.index+1}" value="${item.chekItmJ3LvlCd}"/>
				<input type="hidden" id="chekItmJ4LvlCd${status.index+1}" value="${item.chekItmJ4LvlCd}"/>
				<input type="hidden" id="chekItmJ5LvlCd${status.index+1}" value="${item.chekItmJ5LvlCd}"/>
				<input type="hidden" id="chekItmDmarkVal${status.index+1}" value="${item.chekItmDmarkVal}" class="chekItmDmarkVal"/>
				<c:if test="${item.lrankLvlYn == 'Y'}">
					<tr>
						<td colspan="3">
							<div class="mbHead">
								<span class="mbRaBtn mCount" id="mCount${status.index+1}">
									&nbsp;${status.index+1}
								</span>&nbsp;
								${item.chekItmNm}
							</div>
						</td>
					</tr>

					<tr>
						<th>시행여부</th>
						<td>
							<input type="hidden" id="chekEvalFgDtlCd${status.index+1}" value="${item.chekEvalFgDtlCd}"/>
							<c:forEach items="${sc01VO.list2}" var="c" varStatus="s">
								<c:if test="${c.keyValue == item.keyValue}">
									<input type="radio" id="radio${status.index+1}${s.index+1}" name="radio${status.index+1}" value="${c.keyCode}" disabled="disabled"/>${c.codeName}
								</c:if>
							</c:forEach>
							<%-- <c:forEach items="${sc01VO.list2}" var="c" varStatus="s">
								<c:if test="${c.keyValue == item.keyValue && item.chekEvalFgDtlCd != null}">
									<c:if test="${c.code == item.chekEvalFgDtlCd}">
										${c.codeName}
									</c:if>
								</c:if>
							</c:forEach> --%>
						</td>
					</tr>
					<tr>
						<th>지적사항</th>
						<td>
							<div id="chekPoint${status.index+1}">
								${item.chekPointDesc}
							</div>
						</td>
					</tr>
					<tr>
						<th>이미지</th>
						<td>
							<input type="hidden" id="imgYn${status.index+1}" name="imgYn" value="${item.imgYn}"/>
							<div id="mbImg1View${status.index+1}">
							</div>
						</td>
					</tr>
					<tr>
						<th>개선사항</th>
						<td>
							<div id="chekImpro${status.index+1}">
								${item.chekImproDesc}
							</div>
						</td>
					</tr>
					<tr>
						<th>이미지</th>
						<td>
							<div id="mbImg2View${status.index+1}">
							</div>
						</td>
					</tr>
				</c:if>
				<c:if test="${item.lrankLvlYn != 'Y'}">
					<tr>
						<th colspan="3">
							<c:choose>
								<c:when test="${item.chekItmLvlVal == '1'}">
									<div class="mbHead3">
										${item.chekItmJ1LvlCd}.&nbsp;${item.chekItmNm}
									</div>
								</c:when>
								<c:when test="${item.chekItmLvlVal == '2'}">
									<div class="mbHead2">
										${item.chekItmJ2LvlCd}.&nbsp;${item.chekItmNm}
									</div>
								</c:when>
								<c:otherwise>
									<div class="mbHead4">
										${item.chekItmJ3LvlCd}.&nbsp;${item.chekItmNm}
									</div>
								</c:otherwise>
							</c:choose>
						</th>
					</tr>
				</c:if>
			</c:forEach>
		</table>
		</article>
	</section>

</div>

</body>
</html>