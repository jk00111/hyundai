<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	fnDatePickerImg("makeDt1");
	fnDatePickerImg("makeDt2");
	fnDatePickerImg("makeDt");
	$('#makeDt1').val(fnGetToday(12, 0));
	$('#makeDt2').val(fnGetToday(0, 0));

	//콤보 보관방법 L24
	var cstdMthSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L24'});
	jsonComboForm("cstdMthSe", "ALL", null,"rs0501MsearchForm", cstdMthSeLst);
	jsonComboForm("cstdMthSe", "", null,"rs0501MdetailForm", cstdMthSeLst);

	//콤보 제조자 - 연구소 사용자 목록
	var labUsers = fnAjaxAction2("cm01/selectListLabUsers.lims", null, 'POST');
	jsonComboForm("makeId", "", null,"rs0501MdetailForm", labUsers);

	initGrid(cstdMthSeLst);
	initBtn();

	//detail hide
	$('#rs0501MdetailDiv').hide();

	//기본조회
	$('#rs0501Mbtn01').click();
});
function initGrid (cstdMthSeLst) {
	var columnLayout = [{
		dataField : "makeDt",
		headerText : "제조일자",
		visible : false
	},{
		dataField : "mdumCd",
		headerText : "배지코드",
		visible : false
	},{
		dataField : "mdumNm",
		headerText : "배지명",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "delYn",
		headerText : "사용여부",
		width : "7%"
	},{
		dataField : "mdumBrandNm",
		headerText : "브랜드",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "lotNo",
		headerText : "LOT번호",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "makeQy",
		headerText : "제조량",
		width : "10%"
	},{
		dataField : "makeLotNo",
		headerText : "제조LOT NO.",
		style : "tbLft",
		width : "12%"
	},{
		dataField : "makeId",
		headerText : "제조자아이디",
		visible : false
	},{
		dataField : "makeNm",
		headerText : "제조자명",
		style : "tbLft",
		visible : false
	},{
		dataField : "cmplDt",
		headerText : "검증일",
		width : "10%"
	},{
		dataField : "cstdMthSe",
		headerText : "보관방법",
		width : "7%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(cstdMthSeLst, value)
		}
	},{
		dataField : "skilId",
		headerText : "기술책임자아이디",
		visible : false
	},{
		dataField : "skilNm",
		headerText : "기술책임자",
		width : "8%"
	},{
		dataField : "skilCnfmDate",
		headerText : "확인일자",
		width : "10%"
	},{
		dataField : "chngId",
		headerText : "등록자아이디",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "등록자",
		width : "7%",
		visible : false
	},{
		dataField : "chngDate",
		headerText : "등록일",
		width : "10%",
		visible : false
	},{
		dataField : "makeNm",
		headerText : "제조자명",
		width : "7%"
	},{
		dataField : "makeDt",
		headerText : "제조일자",
		width : "10%"
	},{
		dataField : "etc",
		headerText : "비고",
		style : "tbLft",
		width : "20%"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"조회 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0501M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0501M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		fn_form_bind("rs0501MdetailForm", event.item);
		$('#rs0501MdetailForm').find('#saveType').val('U');
		//표준균주명 찾기버튼 hide
		$('#rs0501Mbtn03').hide();
		$('#rs0501Mbtn05').show();
		//$('#rs0501MdetailForm').find('#strinNm').removeClass('wd75p wd97p').addClass('wd97p');
		$('#rs0501MdetailDiv').show();
	});
}
function initBtn () {
	var rs0501Pop = new LayerPop('subWrap', 'rs/rs0501P.lims');

	//조회
	$('#rs0501Mbtn01').click(function(){
		fn_search_grid("rs/selectRs0501Mlist.lims", "rs0501MsearchForm", "#grid_rs0501M");
	});
	//등록
	$('#rs0501Mbtn02').click(function(){
		//reset
		fnSaveDivReset();
		$('#rs0501Mbtn03').show();
		$('#rs0501MdetailDiv').show();
	});
	//배지명 찾기
	$('#rs0501Mbtn03').click(function(){
		rs0501Pop.open();
	});
	//저장
	$('#rs0501Mbtn06').click(function(){
		if(formValidationCheck("rs0501MdetailForm"))
    		return;
		var data = $("#rs0501MdetailForm").serializeFormJSON();

		if(!confirm("저장하시겠습니까?"))
			return;

		var saveType = fnAjaxAction("rs/rs0501Msave.lims",data);
		if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			fnSaveDivReset();
			$('#rs0501MdetailDiv').hide();
			//재조회
			$('#rs0501Mbtn01').click();
		}
	});

	//연속저장
	$('#rs0501Mbtn07').click(function(){
		if(formValidationCheck("rs0501MdetailForm"))
    		return;
		$('#rs0501MdetailForm').find('#saveType').val('I');
		var data = $("#rs0501MdetailForm").serializeFormJSON();

		if(!confirm("저장하시겠습니까?"))
			return;

		var saveType = fnAjaxAction("rs/rs0501Msave.lims",data);
		if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			//fnSaveDivReset();
			//$('#rs0501MdetailDiv').hide();
			//재조회
			$('#rs0501Mbtn01').click();
		}
	});

	//검증일지
	$('#rs0501Mbtn05').click(function(){
		new LayerPop('subWrap', 'rs/rs0502P.lims?mdumMakeIdx='+$.trim($('#rs0501MdetailForm').find('#mdumMakeIdx').val())+'&mdumDiarIdx='+$.trim($('#rs0501MdetailForm').find('#mdumDiarIdx').val())).open();
	});
}
function fnSaveDivReset () {
	$('#rs0501MdetailForm')[0].reset();
	//hidden값들
	$('#rs0501MdetailForm').find('#saveType').val("I");
	$('#rs0501MdetailForm').find('#userId').val("${session.userId}");
	$('#rs0501MdetailForm').find('#mdumCd').val("");
	$('#rs0501MdetailForm').find('#mdumMakeIdx').val("");
	//제조자 기본값 : 로그인 사용자(선택 변경 가능)
	$('#rs0501MdetailForm').find('#makeId').val("${session.userId}");

	$('#rs0501Mbtn05').hide();
}
//배지 팝업 리턴
function getMdumReturnValue (returnValue) {
	$('#rs0501MdetailForm').find('#mdumCd').val(returnValue.mdumCd);
	$('#rs0501MdetailForm').find('#mdumNm').val(returnValue.mdumNm);
	$('#rs0501MdetailForm').find('#mdumBrandNm').val(returnValue.mdumBrandNm);
}
//배지 분석일지 팝업 저장 리턴
function getMdumDiarIdxReturnValue (returnValue) {
	$('#rs0501MdetailForm').find('#mdumDiarIdx').val(returnValue);
	//선택되어 있는 아이템
	var index = AUIGrid.getSelectedIndex("#grid_rs0501M");
	var item = {mdumDiarIdx:returnValue};
	AUIGrid.updateRow("#grid_rs0501M", item, index[0]);
}
</script>
<div id="rs0501Mdiv">
	<article class="subConStit">
		<h6>배지제조목록</h6>

		<div class="tbBtnBox">
			<button type="button" id="rs0501Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="rs0501Mbtn02" class="tbBtn">등록</button>
		</div>
	</article>
	<form id="rs0501MsearchForm" name="rs0501MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">제조일자</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="makeDt1" name="makeDt1" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="makeDt2" name="makeDt2" /></div>
				</td>
				<th class="wd10p">보관방법</th>
				<td>
					<select id="cstdMthSe" name="cstdMthSe" class="wd80p"></select>
				</td>
				<th class="wd10p">사용여부</th>
				<td>
					<select id="delYn" name="delYn" class="wd80p">
						<option value="">전체</option>
						<option value="N">사용</option>
						<option value="Y">사용안함</option>
					</select>
				</td>
			</tr>
			<tr>
				<th>배지명</th>
				<td>
					<input type="text" id="mdumNm" name="mdumNm" class="wd80p"/>
				</td>
				<th class="wd10p">브랜드명</th>
				<td>
					<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd80p"/>
				</td>
				<th>LOT번호</th>
				<td>
					<input type="text" id="lotNo" name="lotNo" class="wd80p"/>
				</td>
				<th>제조자</th>
				<td>
					<input type="text" id="makeNm" name="makeNm" class="wd80p"/>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_rs0501M" class="mgT5 w100p gridResize"></div>
	</form>
	<div id="subWrap">
		<div class="w100p" id="rs0501MdetailDiv">
			<article class="subConStit">
			<h6>배지제조</h6>
			<div class="tbBtnBox">
				<button type="button" id="rs0501Mbtn06" class="tbBtn">저장</button>
				<button type="button" id="rs0501Mbtn07" class="tbBtn">연속저장</button>
			</div>
			</article>
			<form id="rs0501MdetailForm">
				<input type="hidden" id="saveType" name="saveType" value="I"/>
				<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
				<table class="tb02 mgT5 mgB5">
					<tr>
						<th class="ensTh wd11p">배지명</th>
						<td class="wd30p">
							<input type="hidden" id="mdumMakeIdx" name="mdumMakeIdx"/>
							<input type="hidden" id="mdumCd" name="mdumCd" class="inputCheck"/>
							<input type="text" id="mdumNm" name="mdumNm" class="wd75p inputCheck" readonly="readonly"/>
							<button type="button" id="rs0501Mbtn03" name="rs0501Mbtn03" class="tbBtn">찾기</button>
						</td>
						<th class="ensTh wd10p">브랜드</th>
						<td>
							<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd95p inputCheck" readonly="readonly"/>
						</td>
						<th class="ensTh wd10p">제조자</th>
						<td>
							<select id="makeId" name="makeId" class="wd50p inputCheck"></select>
						</td>
					</tr>
					<tr>
						<th>제조LOT번호</th>
						<td>
							<input type="text" id="makeLotNo" name="makeLotNo" class="wd75p"/>
						</td>
						<th>제조일자</th>
						<td>
							<div class="dateBox"><input type="text" id="makeDt" name="makeDt" readonly="readonly"/></div>
						</td>
						<th>보관방법</th>
						<td>
							<select id="cstdMthSe" name="cstdMthSe" class="wd50p"></select>
						</td>
					</tr>
					<tr>
						<th>LOT번호</th>
						<td>
							<input type="text" id="lotNo" name="lotNo" class="wd75p"/>
						</td>
						<th>제조량</th>
						<td>
							<input type="text" id="makeQy" name="makeQy" class="wd110" />
						</td>
						<th>검증일지</th>
						<td>
							<input type="text" id="mdumDiarIdx" name="mdumDiarIdx" class="wd50p" readonly="readonly"/>
							<button type="button" id="rs0501Mbtn05" name="rs0501Mbtn05" class="tbBtn">검증일지</button>
						</td>
					</tr>
					<tr>
						<th>비고</th>
						<td colspan="5">
							<input type="text" id="etc" name="etc" class="wd100p"/>
						</td>
					</tr>
				</table>
			</form>
		</div>
	</div>
	<div id="popDiv"></div>
</div>