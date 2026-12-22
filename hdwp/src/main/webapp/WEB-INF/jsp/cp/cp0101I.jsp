<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">

/**
 *f
 TODO
 컴플레인, 대외기간
 저장 버튼 클릭시 의뢰접수 하시겠습니까?
 y -> 의뢰 , n -> 목록
 */
var extraObj;
$(document).ready(function() {
	initForm();
	initEvent();
	initData();
	initFile();
	//권한 처리
	var auth = ${auth};
	alertMode(2);
	var viewMode = fnIsEmpty('${viewMode}')?'edit':'${viewMode}';
	$('#subWrap').viewMode({
		mode:viewMode,
		auth:auth
	});

	/* var data = $("#io01SearchForm").serializeFormJSON();
	alert(JSON.stringify(data)); */

});

function initForm(){
	ajaxComboForm("brofc", "P05",null, "CHOICE","cp01InfoForm"); //점
	ajaxComboForm("sysim", "HS103",null, "CHOICE","cp01InfoForm");
	fnDatePickerImg("complainDt");
	fnDatePickerImg("complainOcrDt");
	fnDatePickerImg("prdtBuyDt");
	fnDatePickerImg("badmatOccrDt");
	$('#cp01InfoForm').find('#complainDt').val(fnGetToday(0,0));

	ajaxComboCheckBox("P14001", "P15", "cp01InfoForm");
	ajaxComboCheckBox("P14002", "P16", "cp01InfoForm", "complainEtcNm");

	var contentDefault = "1.발생경로: \n"
	                           + "2.제품(메뉴) 정보: \n"
	                           + "  - 제조(조리)일자 또는 유통기한: \n"
	                           + "  - 제조사: \n"
	                           + "  - 기타: \n"
	                           + "3.고객요청사항: \n"
	                           + "4.클레임 진행 상태: \n"
	                           + "5.기타 특이사항: ";
	$('#cp01InfoForm').find('#content').val(contentDefault);
}

function initFile(){
	var fileOpt = fileUploadOpt("cp01InfoForm", "fileId", "fileuploader");
	extraObj = $("#fileuploader").uploadFile(fileOpt);
}

function initEvent(){
	//checkBox
	$('input:checkBox').click(function(){
		if($(this).prop('checked')){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
	});

	//팝업 (알림)
    $('#alertBtn').click(function() {
    	alertMode(3);
    });

    //소견서
    $('#cp01Btn01').click(function() {

    });

  	//브랜드 찾기
	$('#cp01Btn02').click(function () {
		var returnVal = gfncShowWindow("cm/cm1201P.hdwp","브랜드관리",500,410,null,"cp01InfoForm");
	});

  	//사업장 찾기
	$('#cp01Btn60').click(function () {
		var returnVal = gfncShowWindow("cm/cm1202P.hdwp","사업장찾기",500,410,null,"cp01InfoForm");
	});

  	//이물질 찾기
	$('#cp01Btn07').click(function () {
		var returnVal = gfncShowWindow("cm/cm1203P.hdwp","이물질찾기",500,410,null,"cp01InfoForm");
	});

	//주문정보
	$('#cp01Btn08').click(function () {
		var returnVal = gfncShowWindow("cm/cm1204P.hdwp","주문정보",500,410,null,"cp01InfoForm");
	});

	//저장
    $('#cp01Btn04').click(function() {
    	var data = $("#cp01InfoForm").serializeFormJSON();

    	var p14001   = getJsonCheckBox("P14001");
    	var p14002   = getJsonCheckBox("P14002");

    	var textNullCheck = getJsonCheckBox2("P14002");

    	data.checkList = p14001.concat(p14002);
    	data.textNullCheck =textNullCheck;
	//	alert(JSON.stringify(data));

		if(data.textNullCheck=='no'){
			alert('이물 종류를 입력해 주세요.');
			return;
		};

    	if(formValidationCheck("cp01InfoForm")){
    		return;
    	}else{
    		if(!confirm('저장하시겠습니까.')){
        		return;
        	}
    		extraObj.callBack = function(){cp01Save(data);}
    		extraObj.startUpload();
    	}

    });

  	//수정
	$('#cp01Btn06').click(function() {
		$('#subWrap').viewMode({
			mode:'edit'
		});
	});

    //목록
    $('#cp01Btn05').click(function() {
    	fnViewPage('cp/cp0101M.hdwp', 'contents', null);
    });
  //삭제
    $('#io01Btn07').click(function() {
   	 	if(!confirm("삭제하시겠습니까?"))
    		return;
 	 	var data = $("#cp01InfoForm").serializeFormJSON();
 	 	//alert(JSON.stringify(data));
 		var saveType = fnAjaxAction2("cp/deleteComplain.hdwp", JSON.stringify(data), 'POST');
 		if(saveType == 1)
 			alert('삭제가 완료되었습니다.');
 			fnViewPage('cp/cp0101M.hdwp', 'contents', null);
    });

  	//팝업창 출력
    $('#btnPop').click(function() {
    	var complainIdx = '${cpVO.complainIdx}';
   		gfncShowWindowPrint("cp/cp0101p.hdwp?"+"complainIdx="+complainIdx,"popPrint");
 	 });

}

function cp01Save(data){
	//알람정보
	data.cm07VO = alertInfoSaveData();
	//alert(JSON.stringify(data));
	var complain = fnAjaxAction2("cp/saveComplain.hdwp", JSON.stringify(data), 'POST');
	if(complain != null){
		if(confirm("저장되었습니다. 분석의뢰 화면으로 이동하시겠습니까?")) {
			fnViewPage('ra/ra0201I.hdwp', 'contents', null);
		} else {
			fnViewPage('cp/cp0101M.hdwp', 'contents', null);
		}
	}
}

/** checkBox getJson */
function getJsonCheckBox(div){
	var cbm = $("#" + div).find("input:checkBox");
    var array = [];
	cbm.each(function(idx) {
		var id = $(this).attr('id');
		var name = $(this).attr('name');
		var chkSe = $(this).attr('chkSe');
		var etc = id.substr(3, 6);
		//var txVal = (name == 'etcNm')?$(this).val():null;
		//console.log('etc :'+etc);
		var checked = $(this).prop('checked');
		if(checked){
			var txVal = (etc == '999')?$("#" + div).find("input:text").val():'';
			var obj = {chckBoxSe:chkSe, comCode:id, etcNm:txVal};
			array.push(obj);
			//console.log('id :'+id+' name:'+name+' preCode:'+preCode);
		}
	});
	//console.log('array :'+array);
	return array;
}

function getJsonCheckBox2(div){
	var cbm = $("#" + div).find("input:checkBox");
    var array = '';
	cbm.each(function(idx) {
		var id = $(this).attr('id');
		var name = $(this).attr('name');
		var chkSe = $(this).attr('chkSe');
		var etc = id.substr(3, 6);
		//var txVal = (name == 'etcNm')?$(this).val():null;
		//console.log('etc :'+etc);
		var checked = $(this).prop('checked');
		if(checked){
			var txVal = (etc == '999')?$("#" + div).find("input:text").val():'';
			var obj = {chckBoxSe:chkSe, comCode:id, etcNm:txVal};
			if(etc=='003'&&$("#" + div).find('#forText').val()==''){
				array='no';
			}

			//array.push(obj);
			//console.log('id :'+id+' name:'+name+' preCode:'+preCode);
		}
	});
	//console.log('array :'+array);
	return array;
}

/**
 * type 1: 권한으로 미조회
 		2: 최초로드
 		3: 펼침
 */
function alertMode(type) {
 	switch(type){
 		case 1:
 			$('#alertArtice').hide();
 			break;
		case 2:
			commonDiv(1, 'cp01InfoForm');
			break;
		case 3:
			alertDivSetting(true);
			break;
		default: break;
	}
}

/**
 * 상세보기 처리
 */
function initData(){
	var complainIdx = '${cpVO.complainIdx}';
	if(!fnIsEmpty(complainIdx)){
		var data = fnAjaxAction("cp/selectComplain.hdwp", {complainIdx:complainIdx});
		//검체구분, Claim 사항
		var checkList = data.checkList;
		delete data.checkList;
		fn_form_bind("cp01InfoForm", data);
		$.each(checkList, function(idx){
			var etc = checkList[idx].comCode.substr(3, 6);
			$('#cp01InfoForm').find("input:checkBox[id='"+checkList[idx].comCode+"']").prop('checked', true);
			if(etc == '999'){
				$('#cp01InfoForm').find("input[type=text][chkSe='"+checkList[idx].chckBoxSe+"']").val(checkList[idx].etcNm);
			}
		});
	}

}
//브랜드 팝업 리턴
function getReturnValue (returnValue) {
	$('#cp01InfoForm').find('#brandNm').val(returnValue.brandNm);
	$('#cp01InfoForm').find('#brandMstCd').val(returnValue.brandMstCd);
}
//사업장팝업 리턴
function bizplcGetReturnValue (returnValue) {
	$('#cp01InfoForm').find('#bizplcNm').val(returnValue.bizplcNm);
	$('#cp01InfoForm').find('#bizplcCd').val(returnValue.bizplcCd);
}
//이물질팝업 리턴
function fgnGetReturnValue (nmArr,idArr) {

	$('#cp01InfoForm').find('#forText').val(nmArr);
	$('#cp01InfoForm').find('#comCdNo').val(idArr);
}

/* var data = $("#io01SearchForm").serializeFormJSON();
alert(JSON.stringify(data)); */

</script>
<div id="subWrap">
<article class="subConStit">
	<h6>클레임 상세</h6>
	<div id="viewPop" class="tbBtnBox">
	<button id="btnPop" class="tbBtn">출력</button>
	</div>
</article>

<form id="cp01InfoForm">
	<input type="hidden" id="complainIdx" name="complainIdx" value="${cpVO.complainIdx}" />
	<input type="hidden" id="alertId" name="alertId" value="${cpVO.alertId}" />
	<table class="tb02 mgT20 mgB20">
		<tr>
			<th class="ensTh">해당점</th>
			<td>
				<select id="brofc" name="brofc" class="inputCheck wd200">
				</select>
			</td>
			<th class="wd10p">의뢰부서</th>
			<td>
				<input type="hidden" id="reqDeptCd" name="reqDeptCd" value="${cpVO.reqDeptCd}">
				<input type="text" id="reqDeptNm" name="reqDeptNm" value="${cpVO.reqDeptNm}" class="anAble">
			</td>
			<th class="wd10p">의뢰자</th>
			<td>
				<input type="hidden" id="reqUserId" name="reqUserId" value="${cpVO.reqUserId}">
				<input type="text" id="reqUserNm" name="reqUserNm" value="${cpVO.reqUserNm}" class="anAble">
			</td>
		</tr>
		<tr>
			<th class="ensTh">접수일자</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="complainDt" name="complainDt" class="inputCheck wd120" /></div>
			</td>
			<th class="ensTh">브랜드명</th>
			<td>
				<input type="hidden" id="brandMstCd" name="brandMstCd" >
				<input type="text" id="brandNm" name="brandNm" class="wd50p anAble" />
				<button type="button" id="cp01Btn02" class="tbBtn">브랜드 찾기</button>
			</td>
			<th class="ensTh">제품명</th>
			<td>
				<input type="text" id="prdlstNm" name="prdlstNm">
			</td>
		</tr>
		<tr>
			<th class="ensTh">클레임 발생일자</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="complainOcrDt" name="complainOcrDt" class="inputCheck wd120" /></div>
			</td>
			<th>제품 구매일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="prdtBuyDt" name="prdtBuyDt" class="wd120" /></div>
			</td>
	<!-- <th>검출일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="badmatOccrDt" name="badmatOccrDt" class="wd120" /></div>
			</td> -->
			<th>협력사</th>
			<td>
				<input type="text" id="symdm" name="symdm" class="wd100p" />
			</td>
		</tr>
		<tr>
		<!--	<th>이물질 종류</th>
			<td>
				<input type="hidden" id="comCdNo" name="comCdNo" >
				<input type="text" id="comCdNm" name="comCdNm" class="wd50p " />
				<button type="button" id="cp01Btn07" class="tbBtn">이물질 찾기</button>
			</td>
		 <th>단품명</th>
			<td>
				<input type="text" id="itemNm" name="itemNm" class="wd100p " />
			</td> -->
			<th class="ensTh">검출단계</th>
			<td colspan=5>
				<select id="sysim" name="sysim" class=" wd200">
				</select>
			</td>
		</tr>
		<!--<tr>
		 <th>사업장</th>
			<td colspan=5>
				<input type="hidden" id="bizplcCd" name="bizplcCd" >
				<input type="text" id="bizplcNm" name="bizplcNm" class="wd50p" />
				<button type="button" id="cp01Btn60" class="tbBtn">사업장 찾기</button>
			</td>
		</tr>-->
		<tr>
			<th>검체구분</th>
			<td colspan="5"> <!-- chck -->
				<div id="P14001">
				</div>
			</td>
		</tr>
		<tr>
			<th class="ensTh">Claim 사항</th>
			<td colspan="5">
				<div id="P14002">
				</div>
			</td>
		</tr>
		<tr>
			<th class="ensTh">Claim 내용</th>
			<td colspan = "7">
		    	<textarea name="content" id="content" ></textarea>
		    </td>
		</tr>
		<tr>
			<th>파일첨부</th>
			<td colspan = "7">
		    	<div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput"></div>
					<input type="hidden" id="fileId" name="fileId" >
					<input type="hidden" id="fileSe" name="fileSe" value="CP01">
				</div>
		    </td>
		</tr>
	</table>
</form>

<article id="alertArtice">
	<div class="w100p" style="margin-top: 15px;">
		<div id="alertBtn" class="alertBtn">알림</div>
		<form id="alertForm" onsubmit="return false;">
			<input type="hidden" id="alertSe" name="alertSe" value="CP01"/>
			<input type="hidden" id="alertCl" name="alertCl" value="B"/>
			<input type="hidden" id="alertId" name="alertId" value=""/>
			<input type="hidden" id="linkUrl" name="linkUrl" value=""/>
		</form>
	</div>
	<div id="alertDiv" class="acoBtn"></div>
</article>

<article class="subConStit">
	<div  id = "authArtice" class="tbBtnBox">
		<button type="button" id="cp01Btn04" class="tbBtn">저장</button>
		<button type="button" id="cp01Btn06" class="tbBtn">수정</button>
		<button type="button" id="io01Btn07" class="tbBtn">삭제</button>
		<button type="button" id="cp01Btn05" class="tbBtn">목록</button>
	</div>
</article>
</div>