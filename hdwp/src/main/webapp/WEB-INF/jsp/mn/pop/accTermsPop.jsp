<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>상세보기</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	initEvent();
});

function initEvent() {

	$('#inFoForm').find('input:checkBox').click(function(){
		if($(this).prop('checked')){
			$(this).val('Y');
		}else{
			$(this).val('N');
		}
	});

	//저장
	$('#btn01').click(function (){
		var data = $("#inFoForm").serializeFormJSON();
		var pw = data.checkPassword;
		var num = pw.search(/[0-9]/g);
		var eng = pw.search(/[a-z]/ig);
        var spe = pw.search(/\W|\s/ig);


		if(formValidationCheck("inFoForm")){
			//return false;
		}else if(data.newPassword != data.checkPassword){
			alert("새 비밀번호를 확인란과 동일하게 입력해주세요.");
			return false;
		}else if(data.accTermsYn != 'Y'){
			alert("이용약관 확인 체크를 해주세요.");
			return false;
		}else if(pw.length > 9 ){

		       	  if((num < 0 && eng < 0) || (eng < 0 && spe < 0) || (spe < 0 && num < 0) ){
					  alert(" 영문 대문자, 소문자, 숫자, 특수기호등 \n 혼합2가지시 10이상 혼합 3가지시 8자 이상으로 \n 입력하세요.");
					  return false;}
	    }else if((pw.length > 7) && (pw.length < 10) ){

					 if(!pw.match(/([a-zA-Z0-9].*[!,@,#,$,%,^,&,*,?,_,~])|([!,@,#,$,%,^,&,*,?,_,~].*[a-zA-Z0-9])/)){
					 alert(" 영문 대문자, 소문자, 숫자, 특수기호등 \n 혼합2가지시 10이상 혼합 3가지시 8자 이상으로 \n 입력하세요.");
					 return false;}

		}else if(pw.length < 8 ){

					 alert(" 영문 대문자, 소문자, 숫자, 특수기호등 \n 혼합2가지시 10이상 혼합 3가지시 8자 이상으로 \n 입력하세요.");
					 return false;


      }
			var retVal = fnAjaxAction2("/updateAccTerms.hdwp", JSON.stringify(data), 'POST');
			if(retVal == 'notMatchPw'){
				alert('비밀번호가 잘못 입력되었습니다.');
			}else if(retVal = 'success'){
				alert('비밀번호가 변경되었습니다.');
				$(opener.document).find('#loginForm01').find('#userId').val(data.userId);
				$(opener.document).find('#loginForm01').find('#password').val(data.newPassword);
				window.opener.loginChk();
				window.close();
			}


		//var retVal = fnAjaxAction2("updateReqCmt.hdwp", JSON.stringify(data), 'POST');
		//alert('저장되었습니다.');
		//window.close();
	});

	//닫기
	$('#btn02').click(function (){
		window.close();
	});

}


</script>
</head>
<body>

	<div id="popWrap" class="subPopInner subPopInner01">
		<article class="subConStit">
			<h6>이용약관 서약/비밀번호변경</h6>
		</article>
		<form id="inFoForm" name="inFoForm" onsubmit="return false;">
			<input type="hidden" id="userId" name="userId" value='<c:out value="${userId}" />'>
			<article>
				<div>
	<span>본인은 현대그린푸드 통합정보 시스템(이하, 시스템)을 사용함에 있어 아래의 정보보안 사항을 성실하게 준수할 것임을 서약합니다.</span>
	<p>-아래-</p>
		<ul>
			<li>
				1. 시스템 사용 중 획득한 회사의 기밀정보와 IT 자산 및 정보를 회사의 사전 허락없이 누설하거나 유출하는 행위를 하지 않겠습니다.
			</li>
				<ul style="padding-left: 15px;">
					<li>
						① 회사와 관계된 일체의 정보(매출, 고객정보, 영업정보 등)를 사전승인 없이 누설하는 행위
					</li>
					<li>
						② 본인 업무 이외에 타인 계정(ID)도용 등을 통해 시스템에 무단으로 접근하거나 정보를 엿보는 행위
					</li>
					<li>
						③ 회사의 IT자산(프로그램 소스, 업무화면, 운영매뉴얼 등)을 업무 외적으로 사용하거나 무단으로 외부 유출하는 행위
					</li>
					<li>
						④ 외부인사의 정보유출 요구시 즉시 상사나 정보보호위원회에 보고하지 않는 행위
					</li>
				</ul>
			<br>
			<li>
				2. 시스템을 이용하기 위해 본인에게 부여된 계정(ID)과 비밀번호를 타인에게 누설하지 않을 것이며, 계정 도용으로 인해 발생된 모든 책임은 본인에게 있습니다.
			</li>
			<br>
			<li>
				3. 회사의 정보보안을 위한 지침, 절차 및 통제사항을 철저히 준수하겠으며, 퇴직 후에도 업무 중에 습득한 중요 정보에 대하여 기밀유지를 하겠습니다.
			</li>
		</ul>
		<br>
		상기에 명시된 내용을 준수할 것을 서약하며, 이를 위반시에는 사규에 근거하여 취해지는
	모든 조치와 민/형사상의 어떠한 책임도 감수할 것임을 서약합니다.



	<br>
	(서약확인: <input type="checkbox" id="accTermsYn" name="accTermsYn" value="N"> )
	<br>
<br>
	비밀번호 생성 규칙 : 영문 대문자, 소문자, 숫자, 특수기호 등 혼합 2가지시 10자 이상 혼합 3가지 8자이상
				</div>
			</article>

			<table class="tb02 mgT10 mgB20">
				<tr>
					<th class="ensTh">기존 비밀번호</th>
					<td>
						<input type="password" id="configPassword" name="configPassword" class="wd100p inputCheck">
					</td>
				</tr>
				<tr>
					<th class="ensTh">신규 비밀번호</th>
					<td>
						<input type="password" id="newPassword" name="newPassword" class="wd100p inputCheck">
					</td>
				</tr>
				<tr>
					<th class="ensTh">신규 비밀번호 확인</th>
					<td>
						<input type="password" id="checkPassword" name="checkPassword" class="wd100p inputCheck">
					</td>
				</tr>
			</table>
		</form>
		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button" id="btn01" class="tbBtn">저장</button>
				<button type="button" id="btn02" class="tbBtn">닫기</button>
			</div>
		</article>
	</div>

</body>