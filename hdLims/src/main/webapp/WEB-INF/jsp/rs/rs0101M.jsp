<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	//달력
	fnDatePickerImg("cultDt1");
	fnDatePickerImg("cultDt2");
	fnDatePickerImg("cultDt");
	$('#cultDt1').val(fnGetToday(12, 0));
	$('#cultDt2').val(fnGetToday(0, 0));

	//콤보
	//분양기관 L12
	var cultCnterSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L12'});
	jsonComboForm("cultCnterSe", "", null,"rs0101MdetailForm", cultCnterSeLst);
	//보존방법 L17
	var cstdMthSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L17'});
	jsonComboForm("cstdMthSe", "", null,"rs0101MdetailForm", cstdMthSeLst);
	//분양상태 L18
	var pcouStateSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L18'});
	jsonComboForm("pcouStateSe", "", null,"rs0101MdetailForm", pcouStateSeLst);
	//관리여부구분 L19
	var mngSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L19'});
	jsonComboForm("mngSe", "", null,"rs0101MdetailForm", mngSeLst);
	jsonComboForm("mngSe", "ALL", null,"rs0101MsearchForm", mngSeLst);

	initGrid();
	initBtn();

	//detail hide
	$('#rs0101MdetailDiv').hide();

	//기본조회
	$('#rs0101Mbtn01').click();
});
function initGrid () {
	var columnLayout = [{
		dataField : "strinMstCd",
		headerText : "표준균주코드",
		visible : false
	},{
		dataField : "strinNm",
		headerText : "표준균주명",
		style : "tbLft"
	},{
		dataField : "strinAbrv",
		headerText : "표준균주약어",
		visible : false
	},{
		dataField : "mngSe",
		headerText : "관리여부",
		visible : false
	},{
		dataField : "mngNm",
		headerText : "관리여부",
		width : "7%"
	},{
		dataField : "cultCnterSe",
		headerText : "분양기관코드",
		visible : false
	},{
		dataField : "cultCnterNm",
		headerText : "분양기관",
		width : "8%",
		style : "tbLft"
	},{
		dataField : "strinNo",
		headerText : "균주번호",
		width : "7%"
	},{
		dataField : "cultDt",
		headerText : "분양일자",
		width : "10%"
	},{
		dataField : "pcouUserId",
		headerText : "분양자아이디",
		visible : false
	},{
		dataField : "pcouUserNm",
		headerText : "분양자",
		width : "5%"
	},{
		dataField : "strinNngNo",
		headerText : "관리번호",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "spclCmt",
		headerText : "비고",
		width : "25%",
		style : "tbLft"
	},{
		dataField : "cstdMthSe",
		headerText : "보존방법",
		visible : false
	},{
		dataField : "cstdMthTrrp",
		headerText : "보존방법온도",
		visible : false
	},{
		dataField : "pcouStateSe",
		headerText : "분양상태",
		visible : false
	},{
		dataField : "pcouStateText",
		headerText : "분양상태TEXT",
		visible : false
	},{
		dataField : "pcouCd",
		headerText : "분양코드",
		visible : false
	},{
		dataField : "strinDiarIdx",
		headerText : "표준균주분석일지",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"조회 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0101M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0101M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		fn_form_bind("rs0101MdetailForm", event.item);
		$('#rs0101MdetailForm').find('#saveType').val('U');
		//표준균주명 찾기버튼 hide
		$('#rs0101Mbtn03').hide();
		$('#rs0101Mbtn05').show();
		$('#rs0101MdetailForm').find('#strinNm').removeClass('wd75p wd97p').addClass('wd97p');
		$('#rs0101MdetailDiv').show();
	});
}
//returnValue
function getStrinReturnValue (returnValue) {
	//표준균주코드/표준균주명/표준균주약어
	$('#rs0101MdetailForm').find('#strinMstCd').val(returnValue.strinMstCd);
	$('#rs0101MdetailForm').find('#strinNm').val(returnValue.strinNm);
	$('#rs0101MdetailForm').find('#strinAbrv').val(returnValue.strinAbrv);

	var cultCnterSeVal = $.trim($('#rs0101MdetailForm').find('#cultCnterSe option:selected').text());
	if(cultCnterSeVal == '선택')
		cultCnterSeVal = '';
	var strinNoVal = $.trim($('#rs0101MdetailForm').find('#strinNo').val());

	$('#rs0101MdetailForm').find('#strinNngNo').val(returnValue.strinAbrv+'('+cultCnterSeVal+strinNoVal+')');
}
//분양자 팝업 리턴
function getUserReturnValue (returnValue) {
	$('#rs0101MdetailForm').find('#pcouUserId').val(returnValue.userId);
	$('#rs0101MdetailForm').find('#pcouUserNm').val(returnValue.userNm);
}
function initBtn () {
	 var rs0101Pop = new LayerPop('subWrap', 'rs/rs0101P.lims');
	 var rs0102Pop = new LayerPop('subWrap', 'rs/rs0102P.lims');

	//표준균주명 팝업
	$('#rs0101Mbtn03').click(function(){
		rs0101Pop.open();
	});
	$('#rs0101MdetailForm').find('#strinNo').keyup(function(){
		var strinAbrvVal = $.trim($('#rs0101MdetailForm').find('#strinAbrv').val());
		var cultCnterSeVal = $.trim($('#rs0101MdetailForm').find('#cultCnterSe option:selected').text());
		if(cultCnterSeVal == '선택')
			cultCnterSeVal = '';
		var strinNoVal = $.trim($(this).val());

		$('#rs0101MdetailForm').find('#strinNngNo').val(strinAbrvVal+'('+cultCnterSeVal+strinNoVal+')');
	});
	$('#rs0101MdetailForm').find('#cultCnterSe').change(function(){
		var strinAbrvVal = $.trim($('#rs0101MdetailForm').find('#strinAbrv').val());
		var cultCnterSeVal = $.trim($('#'+$(this).prop("id")+' option:selected').text());
		if(cultCnterSeVal == '선택')
			cultCnterSeVal = '';
		var strinNoVal = $.trim($('#rs0101MdetailForm').find('#strinNo').val());

		$('#rs0101MdetailForm').find('#strinNngNo').val(strinAbrvVal+'('+cultCnterSeVal+strinNoVal+')');
	});
	//분양자 찾기
	$('#rs0101Mbtn04').click(function(){
		rs0102Pop.open();
		//var returnVal = gfncShowWindow("rs/rs0102P.lims","분양자찾기",500,420,null,"rs0101MdetailForm");
	});
	//등록버튼
	$('#rs0101Mbtn02').click(function(){
		//reset
		fnSaveDivReset();
		$('#rs0101Mbtn03').show();
		$('#rs0101Mbtn05').hide();
		$('#rs0101MdetailForm').find('#strinNm').removeClass('wd97p wd75p').addClass('wd75p');
		$('#rs0101MdetailDiv').show();
	});
	//저장버튼
	$('#rs0101Mbtn06').click(function(){
		if(formValidationCheck("rs0101MdetailForm"))
    		return;
		var data = $("#rs0101MdetailForm").serializeFormJSON();

		if(!confirm("저장하시겠습니까?"))
			return;

		var saveType = fnAjaxAction("rs/rs0101Msave.lims",data);
		if(reuslt.exception) {
			alert('저장에 실패했습니다.');
		} else if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			fnSaveDivReset();
			$('#rs0101MdetailDiv').hide();
			//재검색
			$('#rs0101Mbtn01').click();
		}
	});
	//검색
	$('#rs0101Mbtn01').click(function(){
		fn_search_grid("rs/selectRs0101Mlist.lims", "rs0101MsearchForm", "#grid_rs0101M");
	});
	//검증일지 팝업
	$('#rs0101Mbtn05').click(function(){
		new LayerPop('subWrap', 'rs/rs0103P.lims?strinDiarIdx='+$.trim($('#rs0101MdetailForm').find('#strinDiarIdx').val())+'&strinMstCd='+$.trim($('#rs0101MdetailForm').find('#strinMstCd').val())+'&pcouCd='+$.trim($('#rs0101MdetailForm').find('#pcouCd').val())+'&diarType=PCOU').open();
	});
}
function fnSaveDivReset () {
	$('#rs0101MdetailForm')[0].reset();
	//hidden값들
	$('#rs0101MdetailForm').find('#saveType').val("I");
	$('#rs0101MdetailForm').find('#userId').val("${session.userId}");
	$('#rs0101MdetailForm').find('#pcouCd').val("");
	$('#rs0101MdetailForm').find('#strinAbrv').val("");
	$('#rs0101MdetailForm').find('#pcouUserId').val("");
}
//분석일지 저장후 키값전달
function getStrinDiarIdxReturnValue (returnVal) {
	$('#rs0101MdetailForm').find('#strinDiarIdx').val(returnVal.strinDiarIdx);
	//선택되어 있는 아이템 - update
	var index = AUIGrid.getSelectedIndex("#grid_rs0101M");
	var item = {strinDiarIdx:returnVal.strinDiarIdx};
	AUIGrid.updateRow("#grid_rs0101M", item, index[0]);
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>균주분양목록</h6>

		<div class="tbBtnBox">
			<button type="button" id="rs0101Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="rs0101Mbtn02" class="tbBtn">등록</button>
		</div>
	</article>
	<form id="rs0101MsearchForm" name="rs0101MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>분양일자</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="cultDt1" name="cultDt1" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="cultDt2" name="cultDt2" /></div>
				</td>
				<th>관리여부</th>
				<td>
					<select id="mngSe" name="mngSe" class="wd60p"></select>
				</td>
			</tr>
			<tr>
				<th>표쥰균주명</th>
				<td>
					<input type="text" id="strinNm" name="strinNm" />
				</td>
				<th>균주번호</th>
				<td>
					<input type="text" id="strinNngNo" name="strinNngNo" />
				</td>
				<th>분양자</th>
				<td>
					<input type="text" id="pcouUserId" name="pcouUserId" class="wd60p"/>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_rs0101M" class="mgT5 w100p gridResize"></div>
	</form>
	<div id="subWrap">
		<div class="w100p" id="rs0101MdetailDiv">
			<article class="subConStit">
			<h6>균주분양</h6>
			<div class="tbBtnBox">
				<button type="button" id="rs0101Mbtn06" class="tbBtn">저장</button>
			</div>
			</article>
			<form id="rs0101MdetailForm">
				<input type="hidden" id="saveType" name="saveType" value="I"/>
				<input type="hidden" id="userId" name="userId" value="${session.userId}">
				<input type="hidden" id="pcouCd" name="pcouCd" />
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th class="ensTh wd11p">표준균주명</th>
				    <td class="wd30p">
				    	<input type="hidden" id="strinMstCd" name="strinMstCd" class="inputCheck"/>
			    		<input type="text" id="strinNm" name="strinNm" class="wd75p inputCheck" readonly="readonly"/>
			    		<button type="button" id="rs0101Mbtn03" name="rs0101Mbtn03" class="tbBtn">찾기</button>
			    	</td>
			    	<th class="ensTh wd10p">균주번호</th>
			    	<td>
			    		<input type="text" id="strinNo" name="strinNo" class="wd47p inputCheck"/>
			    	</td>
			    	<th class="ensTh wd12p">도입(분리)처</th>
			    	<td>
			    		<select id="cultCnterSe" name="cultCnterSe" class="wd100 inputCheck"></select>
			    	</td>
			    	</tr>
			    	<tr>
			    	<th class="ensTh">보존방법</th>
			    	<td>
			    		<select id="cstdMthSe" name="cstdMthSe" class="wd30p inputCheck"></select>
			    		<input type="text" id="cstdMthTprt" name="cstdMthTprt" class="wd30p inputCheck"/>
			    		<span class="mgL3">℃</span>
			    	</td>
			    	<th class="ensTh">분양상태</th>
			    	<td>
			    		<select id="pcouStateSe" name="pcouStateSe" class="wd47p inputCheck"></select>
			    		<input type="text" id="pcouStateText" name="pcouStateText" class="wd50p inputCheck"/>
			    	</td>
			    	<th class="ensTh">관리여부</th>
			    	<td>
			    		<select id="mngSe" name="mngSe" class="wd100 inputCheck"></select>
			    	</td>
			    	</tr>
			    	<tr>
					<th class="ensTh">관리번호</th>
					<td>
						<input type="hidden" id="strinAbrv" name="strinAbrv" class="inputCheck"/>
						<input type="text" id="strinNngNo" name="strinNngNo" class="wd73p inputCheck" readonly="readonly"/>
						<input type="hidden" id="strinDiarIdx" name="strinDiarIdx"/>
						<button type="button" id="rs0101Mbtn05" name="rs0101Mbtn05" class="tbBtn">검증일지</button>
					</td>
					<th class="ensTh">분양자</th>
					<td>
						<input type="hidden" id="pcouUserId" name="pcouUserId" class="inputCheck"/>
						<input type="text" id="pcouUserNm" name="pcouUserNm" class="wd47p inputCheck" readonly="readonly"/>
						<button type="button" id="rs0101Mbtn04" name="rs0101Mbtn04" class="tbBtn">찾기</button>
					</td>
					<th>분양일자</th>
					<td>
						<div class="dateBox"><input type="text" id="cultDt" name="cultDt" readonly="readonly"/></div>
					</td>
			    	</tr>
			    	<tr>
			    	<th>비고</th>
			    	<td colspan="5">
			    		<input type="text" id="spclCmt" name="spclCmt" class="wd100p"/>
			    	</td>
			    	</tr>
				</table>
			</form>
		</div>
	</div>
	<div id="popDiv"></div>
</div>
