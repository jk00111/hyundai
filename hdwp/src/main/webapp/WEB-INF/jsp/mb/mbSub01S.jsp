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

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-events.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/common.js'/>"></script>


<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>


<%-- <script type="text/javascript" src="<c:url value='/js/basicM.js'/>"></script> --%>
<style type="text/css">
.mainNavS li {height:100px; padding-left: 10px; border-bottom: 1px #ddd solid; position: relative; background: #fff;color:#666;}
.mainNavS li:after {content: ">"; position: absolute; right:10px; font-size: 13px;}
.mainNavS li span {font-size: 10px;}  //line-height: 100px;
</style>
<script type="text/javascript" >
$(document).ready(function() {
	//해당점
	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P05"});
	jsonComboForm("brofc", "${session.brofc}", "ALLNAME","mbSub01Sform", brofcLst);

	initBtnEvent();

	if('${session.labSeYn}' == 'Y')
		$('#brofc').prop('disabled', false);

	if(!fnIsEmpty($('#brofc').val()))
		$('#mbSub01Sbtn01').click();
});
function initBtnEvent () {
	$('#mbSub01Sbtn01').click(function(){
		var boo = $('#brofc').prop('disabled');
		if(boo)
			$('#brofc').prop('disabled', false);
		var data = $('#mbSub01Sform').serializeFormJSON();
		var list = fnAjaxAction("/sc/selectChekLstList.hdwp", data);
		if(boo)
			$('#brofc').prop('disabled', boo);
		fnSearchTbSetting(list);
	});
	//목록으로
	$('#mbSub01Sbtn02M').click(function(){
		location.href = 'mbMain.hdwp';
	});
}
function fnSearchTbSetting (list) {
	var tb = $('#mbSub01STb');
	$('#mbSub01STb tr').remove();

	var val = '';
	for(var i in list) {
		val = val +  "<tr><td onclick=fnTdOnClick('"+list[i].chekTyCd+"','"+list[i].chekRegSeq+"','"+list[i].chekDt+"','"+list[i].chekObjCd+"','"+list[i].chekObjSeq+"')>";

			if(list[i].chekTotscVal < 90){
				val = val +'<span class="spanSub01S1"><font color="red">'+list[i].brofcNm+'&nbsp;|&nbsp;'+list[i].brandNm+'&nbsp;|&nbsp;'+list[i].chekTyNm+'&nbsp;|&nbsp;'+list[i].chekTotscVal+'&nbsp;점'+ '</font></span>';
			}else{
				val = val +'<span class="spanSub01S1">'+list[i].brofcNm+'&nbsp;|&nbsp;'+list[i].brandNm+'&nbsp;|&nbsp;'+list[i].chekTyNm+'&nbsp;|&nbsp;'+list[i].chekTotscVal+'&nbsp;점'+ '</span>';
			}
			val = val +'<br/>'
			+'<span class="spanSub01S2">'
			+'점검일:'+list[i].chekDt+'&nbsp;|&nbsp;점검자:'+list[i].userNm
			+'</span>'
		    +'</td></tr>';
	}
	tb.append(val);
}
function fnTdOnClick(chekTyCd, chekRegSeq, chekDt, chekObjCd, chekObjSeq) {
	//디테일 화면으로 이동
	if(!fnIsEmpty(chekTyCd) && !fnIsEmpty(chekRegSeq) && !fnIsEmpty(chekDt) && !fnIsEmpty(chekObjCd) && !fnIsEmpty(chekObjSeq)) {
		var f = $('<form>', {
			'action':'mbSub01D.hdwp',
			'method':'post'
		}).append($('<input>', {
			"name":"chekTyCd",
			"value":chekTyCd,
			"type":"hidden"
		})).append($('<input>', {
			"name":"chekRegSeq",
			"value":chekRegSeq,
			"type":"hidden"
		})).append($('<input>', {
			"name":"chekDt",
			"value":chekDt,
			"type":"hidden"
		})).append($('<input>', {
			"name":"chekObjCd",
			"value":chekObjCd,
			"type":"hidden"
		})).append($('<input>', {
			"name":"chekObjSeq",
			"value":chekObjSeq,
			"type":"hidden"
		}));
		f.appendTo($('body'));
		f.submit();
	} else {
		alert("잘못된 리스트 정보를 가진 리스트입니다.\n상세보기 화면으로 이동할 수 없습니다.");
		return;
	}
	//alert(chekTyCd+","+chekRegSeq+","+chekDt+","+chekObjCd+","+chekObjSeq);
}
</script>
</head>
<body>

<div id="wrap">

<header class="mainHeader">
<span id="mbSub01Sbtn02M">〈</span>&nbsp;<span>체크리스트조회</span>
</header>
<section class="mainLst">
	<form id="mbSub01Sform">
		<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}"/>
		<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
		<table class="tb02 mgT10">
			<tr>
				<th>해당점</th>
				<td>
					<select name="brofc" id="brofc" class="wd60p" disabled="disabled"></select>
				</td>
			</tr>
			<tr>
				<th>브랜드명</th>
				<td>
					<input type="text" name="brandNm" id="brandNm" class="wd60p"/>
				</td>
			</tr>
		</table>
	</form>
	<button type="button" id="mbSub01Sbtn01" class="tbBtn hei30 lh30 wd100p">점검 조회</button>
	<table class="tb02 mgB10 mbSub01STb" id="mbSub01STb">
	</table>
</section>

</div>
 </body>
</html>