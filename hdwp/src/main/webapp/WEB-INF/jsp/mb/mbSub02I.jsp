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
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<style type="text/css">

</style>
<script type="text/javascript">
$(document).ready(function() {
	initRadioSetting();
	initBtnEvent();

	initBtnSetting();

	//팝업 → 첨부파일 이미지 체인지 이벤트
	initFileChange();

	fnItemCount();

	//detail에서 수정모드로 넘어왔을때 이미지와 지적사항 셋팅
	if('${sc01VO.saveType}' == 'U')
		fnDetailSetting();

	//수검자 grid
	initGridMbLimsUserPop();
});
function initGridMbLimsUserPop () {
	if('${session.labSeYn}' != 'Y')
		$('#mbUserSeachForm').find('#brofc').prop('disabled', true);
	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P05"});
	jsonComboForm("brofc", "${session.brofc}", "","mbUserSeachForm", brofcLst);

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
		$('#limsId').val(event.item.userId);
		$('#limsNm').html(event.item.userNm);
		$('#sub02IPopUp3Btn03').click();
	});
}
function fnDetailSetting () {
	//지적사항
	$('.chekPoint').each(function(){
		var id = $(this).prop("id");
		var sVal = $.trim($('#' + id).html());
		if(!fnIsEmpty(sVal)) {
			var cnt = id.replaceAll("chekPoint", '');
			$('#sc0102IBtn'+cnt+'I').hide();
			$('#sc0102IBtn'+cnt+'U').show();
			$('#sc0102IBtn'+cnt+'D').show();
		}
	});
	//이미지 셋팅
	$('input[name="imgYn"]').each(function(){
		var id = $(this).prop("id");
		var sVal = $('#' + id).val();
		if(!fnIsEmpty(sVal)) {
			var sSeq = id.replaceAll('imgYn', '');
			$('#mbImg1Form').find('#seq').val(sSeq)
			initSearchImgFile(true, sSeq);
		}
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
//********************이미지 펑션******************************************
function initFileChange () {
	$('#mbImg1Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 1, this.files[0].size);
	});
	$('#mbImg2Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 2, this.files[0].size);
	});
	$('#mbImg3Form').find('#imgFile').change(function(evt){
		var name = $(this).val();
		fnImgFileUpload(name, 3, this.files[0].size);
	});
}
function fnImgFileUpload (name, seq, fileSize) {
	if (!fnIsEmpty(name)) {
		name = name.substring(name.lastIndexOf('\\') + 1);
		var preFileNm = $('#mbImg'+seq+'Form').find('#fileNm').html();
		var filePoint = name.substring(name.lastIndexOf('.')+1, name.length).toLowerCase();
		if($.inArray(filePoint, ["gif", "png", "jpg", "jpeg"]) == -1) {
			alert("이미지 파일만 업로드 가능합니다.");
			$('#mbImg'+seq+'Form').find('#imgFile').val(null);
		} else {
			//이미지 사이즈 체크
			if(parseInt(fileSize) > 7000000) {
				alert("이미지 크기가 초과되었습니다. 7,000KB이하로 등록해주세요.");
				$('#img'+seq+'Form').find('#imgFile').val(null);
				return;
			}
			if(preFileNm != "첨부파일이 없습니다.") {
				alert("이미 등록된 이미지가 있습니다. 기존 이미지 삭제 후 저장할 수 있습니다.")
					return;
			}
			$('#mbImg'+seq+'Form').find('#fileNm').html(name);
			var returnVal = fileUpload(seq);
			if(!fnIsEmpty(returnVal) && !fnIsEmpty(returnVal.itmSeq))
				fnImgFileView(returnVal.itmSeq, false, null, null);
		}
	}
}
function fileUpload (seq) {
	var sSeq = $('#mbImg1Form').find('#seq').val();
	var formData = new FormData($('#mbImg'+seq+'Form')[0]);
	formData.append("chekTyCd", '${sc01VO.chekTyCd}');
	formData.append("chekDt", '${sc01VO.chekDt}');
	formData.append("chekObjCd", $('#chekObjCd').val());
	formData.append("chekObjSeq", 1);
	formData.append("chekRegSeq", $('#chekRegSeq'+sSeq).val());
	formData.append("chekItmJ1LvlCd", $('#chekItmJ1LvlCd'+sSeq).val());
	formData.append("chekItmJ2LvlCd", $('#chekItmJ2LvlCd'+sSeq).val());
	formData.append("chekItmJ3LvlCd", $('#chekItmJ3LvlCd'+sSeq).val());
	formData.append("chekItmJ4LvlCd", $('#chekItmJ4LvlCd'+sSeq).val());
	formData.append("chekItmJ5LvlCd", $('#chekItmJ5LvlCd'+sSeq).val());

	if(seq == 1 || seq == 2 || seq == 3)
		formData.append("chekProgsSeq", 1);
	else
		formData.append("chekProgsSeq", 2);

	var returnVal = fnFileAjaxAction('/sc/chekLstFileUpload.hdwp', formData);
	return returnVal;
}
function fnDefaultData (seq) {
	var sSeq = $('#mbImg1Form').find('#seq').val();
	var data = {};
	data.chekTyCd = '${sc01VO.chekTyCd}';
	data.chekDt = '${sc01VO.chekDt}';
	data.chekObjCd = $('#chekObjCd').val();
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
function fnImgFileView (seq, sType, desc, mSeq) {
	var data = fnDefaultData(seq);
	data.itmSeq = seq;
	data.random = Math.random();
	var str = $.param(data);
	if(sType) {
		var preHtml = $('#mbImgView'+mSeq).html();
		preHtml += '<img id="mb'+seq+'View'+mSeq+'" class="hei130"></img>';
		$('#mbImgView'+mSeq).html(preHtml);

		if(!fnIsEmpty(desc))
			$('#mbImgView'+mSeq).html(preHtml + '<div id="chekImg'+seq+'ExplnDesc'+mSeq+'" class="mgB5">'+desc+'</div>');
		$('#mb'+seq+'View'+mSeq).attr('src', '/sc/chekLstImgView.hdwp?' + str);

		//버튼
		if(!fnIsEmpty($('#mbImgView'+mSeq).html())) {
			$('#sc0102IBtn'+mSeq+'II').hide();
			$('#sc0102IBtn'+mSeq+'UU').show();
			$('#sc0102IBtn'+mSeq+'DD').show();
		}

	} else {
		$('#mbImg'+seq+'Form').find('#imgView'+seq).attr('src', '/sc/chekLstImgView.hdwp?' + str);
		$('#mbImg'+seq+'Form').find('#imgView'+seq).removeClass('hei50').addClass('hei150');
		$('#mbImg'+seq+'Form').find('.btnDiv').show();
	}
}
function initSearchImgFile (sType, mSeq) {
	var data = fnDefaultData('');
	var json = fnAjaxAction('/sc/selectChekLstFileList.hdwp', data);

	if(!fnIsEmpty(json)) {
		for(var i in json) {
			var rSeq = json[i].itmSeq;
			if(!sType) {
				if(json[i].chekImgExplnDesc != null)
					$('#mbImg'+rSeq+'Form').find('#chekImgExplnDesc'+rSeq).val(json[i].chekImgExplnDesc);
				$('#mbImg'+rSeq+'Form').find('#fileNm').html(json[i].chekImgOgnFileNm);
			}
			fnImgFileView(rSeq, sType, json[i].chekImgExplnDesc, mSeq);
		}
	}
}
function addImage (value, type) {
	if(type == 'D'){
		alert('이미지 전체 삭제 준비중');
		//$('#sc0102IBtn'+value+'II').show();
		//$('#sc0102IBtn'+value+'UU').hide();
		//$('#sc0102IBtn'+value+'DD').hide();
	} else {
		$('.popup_bg').css('display', 'block');
		$('#popup2>.popup').css('display', 'block');
		$('#popup2>.popup').css('position', 'absolute');
		$('#popup2>.popup').css('top', Math.max(0, (($(window).height()-$('#popup2>.popup').outerHeight())/2)+$(window).scrollTop()) + "px");
		$('#popup2>.popup').css('left',Math.max(0, (($(window).width()-$('#popup2>.popup').outerWidth())/2)+$(window).scrollLeft()) + "px");
		$('#mbImg1Form').find('#seq').val(value);

		//삭제버튼 숨김
		$('.btnDiv').hide();

		//각 항목 이미지 조회
		initSearchImgFile(false, '');
	}
}
function fnDelImg (seq) {
	if(!confirm("이미지를 삭제하시겠습니까?"))
		return;

	var data = fnDefaultData(seq);
	data.itmSeq = seq;

	var json = fnAjaxAction('/sc/chekLstDeleteFile.hdwp', data);
	$('#mbImg'+seq+'Form').find('#imgView'+seq).attr('src', '');
	$('#mbImg'+seq+'Form').find('#fileNm').html("첨부파일이 없습니다.");
	$('#mbImg'+seq+'Form').find('.btnDiv').hide();
	$('#mbImg'+seq+'Form').find('#imgView'+seq).removeClass('hei150').addClass('hei50');
	$('#mbImg'+seq+'Form').find('#chekImgExplnDesc'+seq).val("");
}
function fnDownloadImg (seq) {
	var textValue = $('#mbImg'+seq+'Form').find('#fileNm').html();
	if(textValue == "첨부파일이 없습니다.")
		return;
	var data = fnDefaultData(seq);
	data.itmSeq = seq;

	fnSubmit(data);

	//var str = $.param(data);
	//location.href="/sc/chekLstDownLoadFile.hdwp?"+str;
}
function fnSubmit (param) {
	var f = $('<form>', {
		'action':'/sc/chekLstDownLoadFile.hdwp',
		'method':'post'
	});
	for(var i in param) {
		f.append($('<input>', {
			"name":i,
			"value":param[i],
			"type":"hidden"
		}));
	}
	f.submit();
}
//********************이미지 펑션******************************************
function initBtnSetting () {
	$('.chekPUp').hide();
	$('.chekPDel').hide();
}
function chekPoint (value, type) {
	if(type == 'D'){
		$('#chekPoint' + value).html("");

		$('#sc0102IBtn'+value+'I').show();
		$('#sc0102IBtn'+value+'U').hide();
		$('#sc0102IBtn'+value+'D').hide();

	} else {
		//popup1
		var preVal = $('#chekPoint' + value).html();

		$('.popup_bg').css('display', 'block');
		$('#popup1>.popup').css('display', 'block');
		$('#popup1>.popup').css('position', 'absolute');
		$('#popup1>.popup').css('top', Math.max(0, (($(window).height()-$('#popup1>.popup').outerHeight())/2)+$(window).scrollTop()) + "px");
		$('#popup1>.popup').css('left',Math.max(0, (($(window).width()-$('#popup1>.popup').outerWidth())/2)+$(window).scrollLeft()) + "px");
		$('#mbChekPointForm').find('#seq').val(value);

		if(!fnIsEmpty(preVal)) {
			preVal = preVal.replaceAll('<br>', '\n');
			$('#mbChekPointForm').find('#chekPoint').val(preVal);
		}
		$('#mbChekPointForm').find('#chekPoint').focus();
	}
}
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
function initBtnEvent () {
	//popup1 취소 버튼
	$('#sub02IPopUpBtn02').click(function(){
		$('.popup_bg').css('display', 'none');
		$('#popup1>.popup').css('display', 'none');
		$('#mbChekPointForm').find('#seq').val("");
		$('#mbChekPointForm').find('#chekPoint').val("");
	});
	//popup1 등록 버튼
	$('#sub02IPopUpBtn01').click(function(){
		var sVal = $('#mbChekPointForm').find('#chekPoint').val();
		if(!fnIsEmpty(sVal)) {
			//엔터키 작업 EnterToBr
			sVal = sVal.replaceAll('\n', '<br>');
			var sSeq = $('#mbChekPointForm').find('#seq').val();
			$('#chekPoint' + sSeq).html(sVal);
			$('#sc0102IBtn'+sSeq+'I').hide();
			$('#sc0102IBtn'+sSeq+'U').show();
			$('#sc0102IBtn'+sSeq+'D').show();

			//$('#chekPoint' + sSeq).css('height', 'auto');
			//$('#chekPoint' + sSeq).height($('#chekPoint' + sSeq).scrollHeight);
		}
		$('#sub02IPopUpBtn02').click();
	});
	//popup2닫기버튼
	$('#sub02IPopUp2Btn01').click(function(){
		$('.popup_bg').css('display', 'none');
		$('#popup2>.popup').css('display', 'none');

		//이미지가 있을 경우에는 밖에다가...
		var sSeq = $('#mbImg1Form').find('#seq').val();
		$('#mbImgView'+sSeq).html("");
		var cnt = 0;
		$(".hei150").each(function(){
			cnt++;
			var sId = $(this).prop("id");
			var preHtml = $('#mbImgView'+sSeq).html();
			preHtml += '<img id="mb'+cnt+'View'+sSeq+'" class="hei130"></img>';
			var sCnt = sId.replaceAll("imgView", "");
			var desc = $('#mbImg'+sCnt+'Form').find('#chekImgExplnDesc'+sCnt).val();
			if(!fnIsEmpty(desc))
				preHtml += '<div id="chekImg'+cnt+'ExplnDesc'+sSeq+'" class="mgB5">'+desc+'</div>';

			$('#mbImgView'+sSeq).html(preHtml);

			$('#mb'+cnt+'View'+sSeq).attr('src', $('#'+sId).attr('src'));
		});
		if(!fnIsEmpty($('#mbImgView'+sSeq).html())) {
			$('#sc0102IBtn'+sSeq+'II').hide();
			$('#sc0102IBtn'+sSeq+'UU').show();
			$('#sc0102IBtn'+sSeq+'DD').show();
		} else {
			$('#sc0102IBtn'+sSeq+'II').show();
			$('#sc0102IBtn'+sSeq+'UU').hide();
			$('#sc0102IBtn'+sSeq+'DD').hide();
		}

		$('.hei150').attr('src', '');
		$('.hei150').removeClass('hei150').addClass('hei50');
		$('.imgDesc').val("");
		$('.ajax-file-upload-filename').html('첨부파일이 없습니다.');
	});
	//popup2 등록버튼
	$('#sub02IPopUp2Btn02').click(function(){
		//이미지 DESC 저장
		var list = [];
		$('textarea[name="chekImgExplnDesc"]').each(function(){
			var id = $(this).prop("id");
			var sVal = $.trim($('#' + id).val());
			if(!fnIsEmpty(sVal)) {
				var data = {};
				data.chekImgExplnDesc = sVal;
				data.itmSeq = id.replaceAll("chekImgExplnDesc", "");
				list.push(data);
			}
		});
		var descSave = fnDefaultData(4);
		if(list.length > 0) {
			descSave.saveSc01VOLst = list;
			//alert(JSON.stringify(descSave));
			//DB 전송
			var returnVal = fnAjaxAction2('/sc/saveChekImgExplnDesc.hdwp', JSON.stringify(descSave), 'POST');
			if(Math.abs(returnVal) > 0) {
				alert("저장되었습니다.");
				$('#sub02IPopUp2Btn01').click();
			}
		}
	});
	//popup img 삭제
	$('#mbImg1Form').find('#delImg').click(function(){
		fnDelImg(1);
	});
	$('#mbImg2Form').find('#delImg').click(function(){
		fnDelImg(2);
	});
	$('#mbImg3Form').find('#delImg').click(function(){
		fnDelImg(3);
	});
	$('#mbImg1Form').find('#downImg').click(function(){
		fnDownloadImg(1);
	});
	$('#mbImg2Form').find('#downImg').click(function(){
		fnDownloadImg(2);
	});
	$('#mbImg3Form').find('#downImg').click(function(){
		fnDownloadImg(3);
	});

	//mainSave
	$('#mbSub02IBtn01M').click(function(){
		fnSave('A');
	});
	//목록으로
	$('#mbSub02IBtn02M').click(function(){
		if('${session.labSeYn}' != 'Y' && fnIsEmpty('${session.brofc}')) {
			alert("사용자정보에 점 정보를 먼저 등록해주세요");
			return;
		}
		location.href = 'mbSub01S.hdwp';
	});
	//확정
	$('#mbSub02IBtn03M').click(function(){
		//수검자가 empty가 아니면...
		if(fnIsEmpty($('#limsId').val())) {
			alert("수검자가 등록되지 않았습니다.");
			return;
		}
		fnSave('B');
	});
	//수검자 등록
	$('#mbSub02Btn04I').click(function(){
		//수검자 팝업시작
		$('.popup_bg').css('display', 'block');
		$('#popup3>.popup').css('display', 'block');
		$('#popup3>.popup').css('position', 'absolute');
		$('#popup3>.popup').css('top', Math.max(0, (($(window).height()-$('#popup3>.popup').outerHeight())/2)+$(window).scrollTop()) + "px");
		$('#popup3>.popup').css('left',Math.max(0, (($(window).width()-$('#popup3>.popup').outerWidth())/2)+$(window).scrollLeft()) + "px");

		AUIGrid.resize("#grid_mb_limsUser_pop");
	});
	//pop3 수검자 조회
	$('#sub02IPopUp3Btn01').click(function(){
		var chk = $('#brofc', '#mbUserSeachForm').prop('disabled');
		if(chk)
			$('#brofc', '#mbUserSeachForm').prop('disabled', false);
		fn_search_grid("/sc/selectChekUserList.hdwp", "mbUserSeachForm", "#grid_mb_limsUser_pop");
		if(chk)
			$('#brofc', '#mbUserSeachForm').prop('disabled', chk);
	});
	//pop3 수검자 선택
	$('#sub02IPopUp3Btn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_mb_limsUser_pop");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {brandMstCd:selectedItems[0].item.brandMstCd,brandNm:selectedItems[0].item.brandNm, brofc:selectedItems[0].item.brofc};
			$('#limsId').val(selectedItems[0].item.userId);
			$('#limsNm').html(selectedItems[0].item.userNm);
			$('#sub02IPopUp3Btn03').click();
		}
	});
	//pop3 수검자 취소
	$('#sub02IPopUp3Btn03').click(function(){
		$('.popup_bg').css('display', 'none');
		$('#popup3>.popup').css('display', 'none');
	});
}
function fnSave (saveMode) {
	//validation
	if(formValidationCheck("mbSub02Iform"))
		return;

	//시행여부가 마이너스 일때 지적사항이 등록되어 있는지 확인?
	var cnt = [];
	var editNum = [];
	var i = 0;
	var k = 0;
	$(":radio").each(function(){
		var id = $(this).prop("id");
		if($('#' + id).prop("checked")) {
			var name = $(this).prop("name");

			var sVal = $(':radio[name="'+name+'"]:checked').val();
			var chekPointVal = $('#' + name.replaceAll("radio", "chekPoint")).html();
			if(!fnIsEmpty($.trim(sVal))) {
				var sSplit = sVal.split('ㅹ');
				editNum[k++] = name.replaceAll("radio", "");
				if(parseInt(sSplit[1])>0 && fnIsEmpty($.trim(chekPointVal)))
					cnt[i++] = $('#'+name.replaceAll("radio", "mCount")).text();
			}
		}
	});
	var msg = "저장하시겠습니까?";
	if(saveMode == 'B')
		msg = "확정 하시겠습니까? \n확정 후에는 지적 사항을 수정할 수 없습니다.";

	if(cnt.length > 0) {
		msg = "[" + cnt + "]의 지적사항이 등록되지 않았습니다.\n\n" + msg;
	}
	if(!confirm(msg))
		return;

	//지적사항
	$('.chekPoint').each(function(){
		var pointVal = $(this).text();
		if(!fnIsEmpty($.trim(pointVal))) {
			var pointNum = $(this).prop('id').replaceAll("chekPoint", "");
			if($.inArray(pointNum, editNum) == -1)
				editNum.push(pointNum);
		}
	});

	//저장 → 저장할 데이터 확인
	//기본정보
	var data = {};
	data.chekTyCd = '${sc01VO.chekTyCd}';
	data.chekDt = '${sc01VO.chekDt}';
	data.chekObjCd = $('#chekObjCd').val();
	data.chekObjSeq = 1;
	data.chekRegSeq = $('#chekRegSeq'+1).val();
	data.chekProgsSeq = 1;
	data.chekTpFgCd = 1;  //2차 유형 → 확인할것!
	data.userId = '${session.userId}';

	var tChekTotscVal = 0;
	$('.chekItmDmarkVal').each(function(){
		if(!fnIsEmpty($.trim($(this).val())))
			tChekTotscVal += parseInt($(this).val());
	});

	var sList = [];
	var mChekTotscVal = 0;
	//마이너스 값 정보들...
	for(var i in editNum) {
		var items = {};
		var sVal = $(':radio[name="radio'+editNum[i]+'"]:checked').val();
		if(!fnIsEmpty($.trim(sVal))) {
			var sSplit = sVal.split('ㅹ'); // [0]:code [1]:값
			items.chekEvalFgDtlCd = sSplit[0];
			items.chekResultScore = sSplit[1];
			mChekTotscVal = parseInt(mChekTotscVal) + parseInt(sSplit[1]);
		}
		items.chekPointDesc = $('#chekPoint'+editNum[i]).html();
		items.chekEvalFgCd = $('#chekEvalFgCd'+editNum[i]).val();
		items.chekTyCd = '${sc01VO.chekTyCd}'
		items.chekRegSeq = $('#chekRegSeq'+editNum[i]).val();
		items.chekItmJ1LvlCd = $('#chekItmJ1LvlCd'+editNum[i]).val();
		items.chekItmJ2LvlCd = $('#chekItmJ2LvlCd'+editNum[i]).val();
		items.chekItmJ3LvlCd = $('#chekItmJ3LvlCd'+editNum[i]).val();
		items.chekItmJ4LvlCd = $('#chekItmJ4LvlCd'+editNum[i]).val();
		items.chekItmJ5LvlCd = $('#chekItmJ5LvlCd'+editNum[i]).val();
		sList.push(items);
	}
	//세부항목
	if(editNum.length > 0)
		data.saveSc01VOLst = sList;

	data.chekResultRegYn = '1'; 	//점검결과등록여부
	data.chekProgsStatCd = '21'; 	//점검진행상태코드, 수정21 수정불가11
	data.userNm = '${session.userNm}';
	data.chekPerfmCnfmerDeptNm = '${session.deptNm}';
	data.chekPerfmCnfmerPositNm = '${session.roleNm}';

	data.chekTotscVal = parseInt(tChekTotscVal) - parseInt(mChekTotscVal);
	//sms는 빈값으로
	data.cm06VO = {saveType:"noData"};

	var sUrl = "sc/sc0101IInsert.hdwp";

	if('${sc01VO.saveType}' == 'U')
		sUrl = "sc/sc0101IUpdate.hdwp";

	if(saveMode == 'B')
		sUrl = "/mbSub02ICompleteC.hdwp";

	data.saveType = '${sc01VO.saveType}';
	data.limsId = $('#limsId').val();

	//DB저장
	var saveType = fnAjaxAction2(sUrl,JSON.stringify(data),'POST');

	//alert(saveType)
	if(Math.abs(saveType) > 0) {
		if(saveMode == 'B')
			alert('확정되었습니다.');
		else
			alert(' 저장이 완료되었습니다.\n\n· 해당 체크리스트를 [확정]하셔야 '+$.trim($('#limsNm').text())+'님에게 알림이 설정됩니다.');
			//다시 목록으로..
		$('#mbSub02IBtn02M').click();
	}
}
//area엔터키 replace
String.prototype.replaceAll = function(target, replacement) {
	var reg = new RegExp(target, 'g');
	return this.replace(reg, replacement);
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
		<h6>지적사항</h6>
		</article>
		<form id="mbChekPointForm">
			<input type="hidden" id="seq" name="seq" />
            <table class="tb01 mgT10 mgB10">
            	<tr>
					<td>
						<textarea rows="20" name="chekPoint" id="chekPoint" class="wd100p"></textarea>
					</td>
				</tr>
            </table>
        </form>
		<div class="tbBtnBox" style="text-align: center;">
			<button class="tbBtn" id="sub02IPopUpBtn01">등록</button>
			<input type="reset" id="sub02IPopUpBtn02" value="취소">
		</div>

		<article class="mgCt mgT10" style="float: right;">
		</article>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
<!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->

<!-- 팝업 wrap 시작(image) -->
<section class="popupWrap" id="popup2">
    <!-- 팝업 시작 -->
    <div class="popup wd100p">

           <!-- 팝업 내부 컨텐츠 시작 -->
		<article class="subConStit">
		<h6>이미지</h6>
		<div class="tbBtnBox" style="float: right;">
			<button type="button" class="tbBtn" id="sub02IPopUp2Btn02">등록</button>
			<input type="reset" id="sub02IPopUp2Btn01" value="닫기">
		</div>
		</article>
		<form id="mbImg1Form">
			<input type="hidden" id="seq" name="seq" />
			<textarea class="mgT10 imgDesc" style="min-height: 10px" id="chekImgExplnDesc1" name="chekImgExplnDesc"></textarea>
            <div id="" class="mgT5" style="width: 50%; float: left;">
            	<input type="hidden" id="itmSeq" name="itmSeq" value="1"/>
            	<img id="imgView1" class="hei50"/>
            </div>
            <div id="" class="" style="width: 50%; float: right;">
            	<div style="float: right;">
            		<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
            	</div>
            </div>
            <div id="" class="mgT5" style="width: 50%; float: right;">

		    	<div class="file_input_div" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
            </div>
            <div id="" class="mgT5" style="width: 50%; float: right;">
				<div class="btnDiv mgT77" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    </div>
        </form>

        <form id="mbImg2Form">
			<textarea class="mgT5 imgDesc" style="min-height: 10px" id="chekImgExplnDesc2" name="chekImgExplnDesc"></textarea>
            <div id="" class="mgT5" style="width: 50%; float: left;">
            	<input type="hidden" id="itmSeq" name="itmSeq" value="2"/>
            	<img id="imgView2" class="hei50"/>
            </div>
            <div id="" class="" style="width: 50%; float: right;">
            	<div style="float: right;">
            		<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
            	</div>
            </div>
		    <div id="" class="mgT5" style="width: 50%; float: right;">
		    	<div class="file_input_div" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
            </div>
            <div id="" class="mgT5" style="width: 50%; float: right;">
				<div class="btnDiv mgT77" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    </div>
        </form>

        <form id="mbImg3Form">
			<textarea class="mgT5 imgDesc" style="min-height: 10px" id="chekImgExplnDesc3" name="chekImgExplnDesc"></textarea>
            <div id="" class="mgT5" style="width: 50%; float: left;">
            	<input type="hidden" id="itmSeq" name="itmSeq" value="3"/>
            	<img id="imgView3" class="hei50"/>
            </div>
            <div id="" class="" style="width: 50%; float: right;">
            	<div style="float: right;">
            		<c:if test="${sc01ImgVO.fileNm == null ||  sc01ImgVO.fileNm == ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename">첨부파일이 없습니다.</label></a>
					</c:if>
					<c:if test="${sc01ImgVO.fileNm != null && sc01ImgVO.fileNm != ''}">
						<a id="downImg"><label id="fileNm" class="ajax-file-upload-filename"></label></a>
					</c:if>
            	</div>
            </div>
		    <div id="" class="mgT5" style="width: 50%; float: right;">
		    	<div class="file_input_div" id="fileUpDiv" style="float: right">
		    		<button class="tbBtn file_input_img_btn">파일업로드</button>
		    		<input type="file" name="imgFile" id="imgFile" class="file_input_hidden" />
		    	</div>
            </div>
            <div id="" class="mgT5" style="width: 50%; float: right;">
				<div class="btnDiv mgT77" style="float: right">
		    		<button type="button" class="tbBtn" id="delImg">삭제</button>
		    	</div>
		    </div>
        </form>

		<article class="mgCt mgT10" style="float: right;">
		</article>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
<!-- 팝업 끝 -->
</section>
<!-- 팝업 wrap 끝 -->


<!-- 팝업 wrap 시작 -->
<section class="popupWrap" id="popup3">
    <!-- 팝업 시작 -->
    <!-- 팝업 세로는 자동지정이지만, 가로는 지정해줘야한다. wd00의 00은 픽셀 사이즈 1~100은 1단위, 1000은 10단위-->
    <!-- popup01은 popup-button01에 맞추는등, 숫자를 맞춰준다 -->
    <div class="popup wd100p">

           <!-- 팝업 내부 컨텐츠 시작 -->
		<article class="subConStit">
		<h6>수검자관리</h6>
		<div class="tbBtnBox" style="float: right;">
			<button type="button" class="tbBtn" id="sub02IPopUp3Btn01">조회</button>
			<button type="button" class="tbBtn" id="sub02IPopUp3Btn02">선택</button>
			<input type="reset" id="sub02IPopUp3Btn03" value="취소">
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
	<span id="mbSub02IBtn02M">〈</span>&nbsp;<span>${sc01VO.chekTyNm}</span>
	<div style="float: right" class="mgR10">
	<button type="button" class="tbBtn" id="mbSub02IBtn01M">저장</button>
	<button type="button" class="tbBtn" id="mbSub02IBtn03M">확정</button>
	</div>
	</header>

	<section class="mainLst">

		<article class="mainConArea">
		<h6>기본정보</h6>

		<form id="mbSub02Iform">
			<input type="hidden" id="userId" name="userId" value="${session.userId}">
			<input type="hidden" id="chekRegSeq" name="chekRegSeq" value="${sc01VO.chekRegSeq}"/>
			<table class="tb02 mgT10 mgB10">
				<tr>
				    <th>부서</th>
				    <c:if test="${sc01VO.deptNm != null && sc01VO.deptNm != ''}">
				    	<td>${sc01VO.deptNm}</td>
				    </c:if>
				    <c:if test="${sc01VO.deptNm == null || sc01VO.deptNm == ''}">
				    	<td>${session.deptNm}</td>
				    </c:if>
				    <th>점검자</th>
				    <c:if test="${sc01VO.checkNm != null && sc01VO.checkNm != ''}">
				    	<td>${sc01VO.checkNm}</td>
				    </c:if>
				    <c:if test="${sc01VO.checkNm == null || sc01VO.checkNm == ''}">
				    	<td>${session.userNm}</td>
				    </c:if>
				</tr>
				<tr>
					<th class="ensTh">해당점</th>
					<td colspan="3">
						<input type="hidden" name="brofc" id="brofc" value="${sc01VO.brofc}" class="inputCheck">
						${sc01VO.brofcNm}
					</td>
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
						<input type="hidden" name="limsId" id="limsId" value="${sc01VO.limsId}"/>
						<span id="limsNm">
							${sc01VO.limsNm}
						</span>
						<button type="button" id="mbSub02Btn04I" class="mgL5 tbBtn popup-button">찾기</button>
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
									<span class="mbRaBtn mCount mgL5" id="mCount${status.index+1}">
										${status.index+1}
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
										<input type="radio" id="radio${status.index+1}${s.index+1}" name="radio${status.index+1}" value="${c.keyCode}"/>${c.codeName}
									</c:if>
								</c:forEach>
							</td>
						</tr>
						<tr>
							<th>지적사항</th>
							<td>
								<div id="chekPoint${status.index+1}" class="chekPoint">${item.chekPointDesc}</div>
								<button type="button" name="sc0102IBtn${status.index+1}I" id="sc0102IBtn${status.index+1}I" onclick="chekPoint(${status.index+1}, 'I')" class="tbBtn">등록</button>
								<button type="button" name="sc0102IBtn${status.index+1}U" id="sc0102IBtn${status.index+1}U" onclick="chekPoint(${status.index+1}, 'U')" class="mgT5 tbBtn chekPUp">수정</button>
								<button type="button" name="sc0102IBtn${status.index+1}D" id="sc0102IBtn${status.index+1}D" onclick="chekPoint(${status.index+1}, 'D')" class="mgT5 tbBtn chekPDel">삭제</button>
							</td>
						</tr>
						<tr>
							<th>이미지</th>
							<td>
								<input type="hidden" id="imgYn${status.index+1}" name="imgYn" value="${item.imgYn}"/>
								<div id="mbImgView${status.index+1}">
								</div>
								<button type="button" name="sc0102IBtn${status.index+1}II" id="sc0102IBtn${status.index+1}II" onclick="addImage(${status.index+1}, 'I')" class="tbBtn">등록</button>
								<button type="button" name="sc0102IBtn${status.index+1}UU" id="sc0102IBtn${status.index+1}UU" onclick="addImage(${status.index+1}, 'U')" class="mgT5 tbBtn chekPUp">수정</button>
								<button type="button" name="sc0102IBtn${status.index+1}DD" id="sc0102IBtn${status.index+1}DD" onclick="addImage(${status.index+1}, 'D')" class="mgT5 tbBtn chekPDel">삭제</button>
							</td>
						</tr>
					</c:if>
					<c:if test="${item.lrankLvlYn != 'Y'}">
						<tr>
							<th colspan="3">
								<div class="mbHead2">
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
								</div>
							</th>
						</tr>
					</c:if>
				</c:forEach>
			</table>
		</form>
		</article>
	</section>

</div>

</body>
</html>
