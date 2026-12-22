<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
var fileObj;
$(document).ready(function() {
	fnDatePickerImg("veriDt");
	fnDatePickerImg("cmplDt");

	var data = {"list":[{"preCode":"L20"},{"preCode":"L21"},{"preCode":"L22"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');	

	var dspsSeLst   = getCodeList(codeList, "L20"); //분주기
	var cumdSeLst   = getCodeList(codeList, "L21"); //배양기
	var clbhSeLst	= getCodeList(codeList, "L22"); //클린벤치
	
	//alert(JSON.stringify(dspsSeLst))

	jsonComboForm("dsps1Se", '${rs05VO.dsps1Se}', null,"rs0502Pform", dspsSeLst);
	jsonComboForm("dsps2Se", '${rs05VO.dsps2Se}', null,"rs0502Pform", dspsSeLst);
	jsonComboForm("cumd1Se", '${rs05VO.cumd1Se}', null,"rs0502Pform", cumdSeLst);
	jsonComboForm("cumd2Se", '${rs05VO.cumd2Se}', null,"rs0502Pform", cumdSeLst);
	jsonComboForm("clbh1Se", '${rs05VO.clbh1Se}', null,"rs0502Pform", clbhSeLst);
	jsonComboForm("clbh2Se", '${rs05VO.clbh2Se}', null,"rs0502Pform", clbhSeLst);

	//기술책임자
	var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", '${rs05VO.skilId}', null,"rs0502Pform", skilIdLst);

	initGrid();
	initBtnEvent();

	initFile();

	//분석일지가 있으면 분석일지 조회 없으면 기본 배지정보 상세 조회
	if("${rs05VO.mdumDiarIdx}" != null && "${rs05VO.mdumDiarIdx}" != "") {
		//상세보기 조회
		fn_search_grid_data("rs/selectRsMdumDiarDtl.lims", "#grid_rs0502P", {mdumDiarIdx:"${rs05VO.mdumDiarIdx}"});

		//승인요청이 되었으면 승인요청버튼 숨김
		if("${rs05VO.state}" != null && ("${rs05VO.state}" == 'L33001' || "${rs05VO.state}" == 'L33002'))
			$('#rs0502Pbtn02').hide();
	} else {
		//기본 배지제조 정보 조회
		var data = {};
		data.mdumCd = "${rs05VO.mdumCd}";
		data.mdumNm = "${rs05VO.mdumNm}";
		data.makeDt = "${rs05VO.makeDt}";
		data.mdumMakeIdx = "${rs05VO.mdumMakeIdx}";
		data.mdumImg = " ";

		AUIGrid.addRow("#grid_rs0502P", data, 'last');
	}

	$('#title').html('<span style="font-weight: bold;">${rs05VO.mdumNm}(${rs05VO.lotNo})</span>');

	//상태가 완료일때 view 모드
	if("${rs05VO.state}" != null && "${rs05VO.state}" == "L33002") {
		//detail view
		$('#popContent').dcViewMode({
			mode:'view'
		});
	}
});
function initFile () {
	var fileOptions = fileUploadOpt("rs0502Pform", "fileId", "fileuploader");
	fileObj  = $("#fileuploader").uploadFile(fileOptions);
}
function initGrid () {
	var fnSearchMdumMakeFuc = function(rowIndex, columnIndex, value, item) {
		fnSearchMdumMake(rowIndex, item.mdumMakeIdx);
	}

	var columnLayout = [{
		dataField : "mdumDiarIdx",
		headerText : "배지분석일지IDX",
		visible : false
	},{
		dataField : "diarSeq",
		headerText : "분석일지번호",
		visible : false
	},{
		dataField : "analsDt",
		headerText : "분석일자",
		style : "tbLft",
		dataType : "date",
		editRenderer : calendarRenderer
	},{
		dataField : "mdumMakeIdx",
		headerText : "배지제조IDX",
		visible : false,
		editable : false
	},{
		dataField : "mdumCd",
		headerText : "배지코드",
		visible : false,
		editable : false
	},{
		dataField : "mdumNm",
		headerText : "배지",
		editable : false,
		style : "tbLft"
	},{
		dataField : "mdumImg",  //RS 배지제조 테이블 팝업에서 찾기 - 배지제조일, 배지, 배지코드, 배지제조idx
		headerText : " ",
		editable : false,
		width: "3%",
		renderer : searchIconRenderer(fnSearchMdumMakeFuc)
	},{
		dataField : "makeDt",
		headerText : "배지제조일",
		editable : false
	},{
		dataField : "etc",
		headerText : "비고",
		width: "40%",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		editable : true,
		showStateColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"배지 목록이 없습니다.",
		// 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
		// 즉, 바로 삭제함.
		softRemovePolicy : "exceptNew"
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0502P", columnLayout, auiGridProps);
	//날짜입력 유효성검사
	AUIGrid.bind("#grid_rs0502P", "cellEditEndBefore", function(event){
		if(event.dataField == 'analsDt'){
			return calendarValidator(event);
		}else{
			return event.value;
		}
	});
}
function fnSearchMdumMake (rowIndex, mdumMakeIdx) {
	dialogOpen('rs/rs0504P.lims', {rowIndex:rowIndex, mdumMakeIdx:mdumMakeIdx}, "popupWrap", 850, 530);
}
function initBtnEvent () {
	dialogPop();
	//대조균주 찾기 - 계대
	$('#rs0502Pbtn03').click(function(){
		var pVeriDt = $('#rs0502Pform').find('#veriDt').val();
		if(fnIsEmpty(pVeriDt)) {
			alert("검증일자를 선택해주십시오.");
			return;
		}
		dialogOpen('rs/rs0503P.lims', {veriDt:pVeriDt}, "popupWrap", 930, 550);
	});
	//행추가
	$('#rs0502Pbtn05').click(function(){
		var data = {};
		data.mdumMakeIdx = "";
		data.mdumCd = "";
		data.analsDt = "";
		data.mdumNm = "";
		data.mdumImg = " ";
		AUIGrid.addRow("#grid_rs0502P", data,"last");
	});
	//행삭제
	$('#rs0502Pbtn06').click(function(){
		AUIGrid.removeRow("#grid_rs0502P", "selectedIndex");
	});
	//저장
	$('#rs0502Pbtn01').click(function(){
		//승인이 되었는지 DB check
		if(!fnIsEmpty($.trim($('#rs0502Pform').find('#mdumDiarIdx').val()))) {
			var saveType = fnAjaxAction("rs/cofmRs0502P.lims", {mdumDiarIdx:$.trim($('#rs0502Pform').find('#mdumDiarIdx').val())});
			if(saveType) {
				//승인이 완료되었습니다.
				alert("승인이 완료되었습니다.\n수정할 수 없습니다.");
				//detail view
				$('#popContent').dcViewMode({
					mode:'view'
				});
				return;
			}
		}
		rs0502Psave(1);
	});
	//승인요청
	$('#rs0502Pbtn02').click(function(){
		if(!fnIsEmpty($.trim($('#rs0502Pform').find('#state').val()))) {
			alert("승인요청이 완료된 심사입니다.");
			return;
		}
		rs0502Psave(2);
	});
}
function rs0502Psave2 (type) {
	var data = $("#rs0502Pform").serializeFormJSON();
	data.subject = $('#title span').html();

	var itemsR = AUIGrid.getGridData("#grid_rs0502P");
	if(itemsR.length > 0) {
		//수정, 삭제, 추가 아이템들 얻기
		var addedItems = AUIGrid.getAddedRowItems("#grid_rs0502P");
		var editedItems = AUIGrid.getEditedRowItems("#grid_rs0502P");
		var removedItems = AUIGrid.getRemovedItems("#grid_rs0502P");

		if(addedItems.length > 0)
			data.addDiarDtlList = addedItems;
		if(editedItems.length > 0)
			data.uptDiarDtlList = editedItems;
		if(removedItems.length > 0)
			data.delDiarDtlList = removedItems;
	}
	if(fnIsEmpty($.trim($('#mdumDiarIdx').val())))
		data.saveType = "C";
	else
		data.saveType = "U";

	data.userId = '${session.userId}';

	//배지분석일지 상세
	//alert(JSON.stringify(data));
	var sUrl = "rs/rs0502Psave.lims";
	if(type == 2) {
		sUrl = "rs/updateCofmRs0502P.lims";
		data.state = "L33001";
	}
	var saveKey = fnAjaxAction2(sUrl,JSON.stringify(data),'POST');

	if(Math.abs(saveKey) > 0) {
		//부모창에 key값 전달
		getMdumDiarIdxReturnValue(saveKey);
		var rMsg = '저장이 완료되었습니다.\n팝업창을 닫으시겠습니까?';
		if(type == 2)
			rMsg = '승인요청이 완료되었습니다.\n팝업창을 닫으시겠습니까?';

		if(confirm(rMsg)) {
			$('#pop03Btn').click();
		} else {
			$('#rs0502Pform').find('#mdumDiarIdx').val(saveKey);
			if(type == 2)
				$('#rs0502Pform').find('#state').val("L33001");
		}
	}
}
function rs0502Psave (type) {
	//validation
	if(formValidationCheck("rs0502Pform"))
		return;
	//gridValidation
	var chckCol = ["analsDt","mdumNm", "mdumCd", "mdumMakeIdx"];
	if(gridValidationCheck("#grid_rs0502P", chckCol))
		return;

	var msg = "저장하시겠습니까?";
	if(type == 2)
		msg = "변경된 내용 자동 저장 후 기술책임자에게 승인요청됩니다.\n승인요청하시겠습니까?";

	if(!confirm(msg))
		return;

	fileObj.callBack = function(){rs0502Psave2(type);}
	fileObj.startUpload();
}
//대조균주(계대) 팝업 리턴
function getPasgReturnValue (returnValue) {
	$('#rs0502Pform').find('#pasgCd').val(returnValue.pasgCd);
	$('#rs0502Pform').find('#strinNngNo').val(returnValue.strinNngNo);
}
//배지제조 팝업 리턴
function getMdumMakeValue (returnValue) {
	var data = {};
	data.mdumMakeIdx = returnValue.mdumMakeIdx;
	data.mdumCd = returnValue.mdumCd;
	data.mdumNm = returnValue.mdumNm;
	data.makeDt = returnValue.makeDt;
	AUIGrid.updateRow("#grid_rs0502P", data, returnValue.rowIndex);
}
</script>

<section class="popupWrap" id="popupWrap">
	<div class="popup popContent wd800 hei830">
		<div id="popContent">
			<article class="subConStit">
			<h6 id="title">${rs05VO.subject}</h6>
			<div class="tbBtnBox">
				<button type="button" id="rs0502Pbtn01" class="tbBtn">저장</button>
				<button type="button" id="rs0502Pbtn02" class="tbBtn">승인요청</button>
				<input type="reset" id="pop03Btn" value="취소">
			</div>
			</article>
			<form id="rs0502Pform">
				<input type="hidden" id="mdumDiarIdx" name="mdumDiarIdx" value="${rs05VO.mdumDiarIdx}">
				<input type="hidden" id="mdumMakeIdx" name="mdumMakeIdx" value="${rs05VO.mdumMakeIdx}">
				<input type="hidden" id="state" name="state" value="${rs05VO.state}">
				<table class="tb02 mgT5 mgB5">
					<tr>
						<th class="ensTh">검증일자</th>
						<td>
							<div class="dateBox"><input type="text" id="veriDt" name="veriDt" value="${rs05VO.veriDt}" readonly="readonly" class="inputCheck"/></div>
						</td>
						<th class="wd15p ensTh">기술책임자</th>
						<td>
							<select id="skilId" name="skilId" class="wd45p inputCheck"></select>
						</td>
					</tr>
					<tr>
						<th class="wd15p">대조균주</th>
						<td class="wd40p">
							<input type="hidden" id="pasgCd" name="pasgCd" value="${rs05VO.pasgCd}" readonly="readonly"/>
							<input type="text" id="strinNngNo" name="strinNngNo" value="${rs05VO.strinNngNo}" class="wd70p inputCheck" readonly="readonly"/>
							<button type="button" id="rs0502Pbtn03" class="tbBtn">찾기</button>
						</td>
						<th>분주기</th>
						<td>
							<select id="dsps1Se" name="dsps1Se" class="wd45p"></select>
							<select id="dsps2Se" name="dsps2Se" class="wd45p"></select>
						</td>
					</tr>
					<tr>
						<th>음성대조군</th>
						<td>
							<input type="text" id="negStrin" name="negStrin" value="${rs05VO.negStrin}" class="wd70p"/>
						</td>
						<th>배양기</th>
						<td>
							<select id="cumd1Se" name="cumd1Se" class="wd45p"></select>
							<select id="cumd2Se" name="cumd2Se" class="wd45p"></select>
						</td>
					</tr>
					<tr>
						<th>배양온도</th>
						<td>
							<input type="text" id="cultTprt" name="cultTprt" value="${rs05VO.cultTprt}" class="wd40p"/>
							<span class="mgL5">℃</span>
						</td>
						<th>클린벤치</th>
						<td>
							<select id="clbh1Se" name="clbh1Se" class="wd45p"></select>
							<select id="clbh2Se" name="clbh2Se" class="wd45p"></select>
						</td>
					</tr>
					<tr>
						<th>결과값/기준</th>
						<td>
							<input type="text" id="rstVal" name="rstVal" value="${rs05VO.rstVal}"  class="wd15p"/>
							<span class="mgL5 mgR5">/</span>
							<input type="text" id="spec" name="spec" value="${rs05VO.spec}" class="wd15p"/>
						</td>
						<th>완료일</th>
						<td>
							<div class="dateBox"><input type="text" id="cmplDt" name="cmplDt" value="${rs05VO.cmplDt}" readonly="readonly"/></div>
						</td>
					</tr>
				</table>
				<article class="subConStit">
				<h6>상세목록</h6>
				<div class="tbBtnBox">
					<button type="button" id="rs0502Pbtn05" class="tbBtn">행추가</button>
					<button type="button" id="rs0502Pbtn06" class="tbBtn">행삭제</button>
				</div>
				</article>
				<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
				<div id="grid_rs0502P" class="mgT5 w100p gridResize"></div>
				<!-- 이미지 -->
				<table class="tb02 mgT5 mgB5">
					<tr>
					<td>
						<input type="hidden" id="fileSe" name="fileSe" value="RS05"/>
						<input type="hidden" id="fileId" name="fileId" value="${rs05VO.fileId}"/>
						<div id="fileManageDiv" class="wd100p">
							<div id="fileuploader">파일추가</div>
							<div id="fileuploaderOutput" style="overflow-y: auto; overflow-x:hidden; height: 120px;"></div>
						</div>
					</td>
					</tr>
				</table>
			</form>
		</div>
	</div>
	<div id="popDialog"></div>
</section>