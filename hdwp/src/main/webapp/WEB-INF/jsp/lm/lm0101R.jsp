<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {

	fnDatePickerImg("searchReqDt1");
	fnDatePickerImg("searchReqDt2");
	fnDatePickerImg("searchExmntDt1");
	fnDatePickerImg("searchExmntDt2");
	fnDatePickerImg("exmntDt");
	$('#exmntDt').datepicker("option", "disabled", true);
	datePickerDisabled(true, 'searchReqDt');
	datePickerDisabled(true, 'searchExmntDt');

	//구분 콤보셋팅
	var reqSeLst = fnAjaxAction(
			"/cm01/selectCodeCombo.hdwp", {
				code : "P25"
			});
	jsonComboForm("reqSe", "${lm01VO.reqSe}", "",
			"lm0101RSeachForm", reqSeLst);

	var labelCdLst = fnAjaxAction(
			"lm/selectLabelCdCombo.hdwp", {});
	jsonComboForm("labelCd", "${lm01VO.labelCd}", "",
			"saveForm", labelCdLst);
	//결과콤보
	var jdgSeLst = fnAjaxAction(
			"/cm01/selectCodeCombo.hdwp", {
				code : "P24"
			});
	jsonComboForm("jdgSe", "${lm01VO.jdgSe}", "",
			"saveForm", jdgSeLst);

	//의뢰일자, 검토일자 체크박스 체인지 이벤트
	searchCkeckEvent('#reqDtCk', 'searchReqDt');
	searchCkeckEvent('#exmntDtCk', 'searchExmntDt');


	//초기화
	initBtn();
	initSearchGrid();
	initDetailGrid();
	initComboChange();
	initDetailBtn();

	$('#searchResult').click();
});

//그리드 초기세팅
function initSearchGrid(){
	var reqSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P25"});
	var columnLayout = [{
		dataField : "labelReqIdx",
		headerText : "표시사항의뢰idx",
		visible : false
	},{
		dataField : "reqSe",
		headerText : "구분",
		width : "7%",
		style : "tbLft",
		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in reqSeLst) {
				if(reqSeLst[i]["code"] == value) {
					retStr = reqSeLst[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		}
	},{
		dataField : "reqPrdlstNm",
		headerText : "식품유형",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "produtNm",
		headerText : "제품명",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "entpNm",
		headerText : "업체명",
		width : "13%",
		style : "tbLft"
	},{
		dataField : "jdgSe",
		headerText : "결과코드",
		visible : false
	},{
		dataField : "jdgNm",
		headerText : "결과",
		width : "5%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(item.jdgSe == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		dataField : "reqState",
		headerText : "진행상태코드",
		visible : false
	},{
		dataField : "reqStateNm",
		headerText : "진행상태",
		width : "7%"
	},{
		dataField : "reqDeptNm",
		headerText : "의뢰부서",
		width : "15%",
		style : "tbLft"
	},{
		dataField : "reqUserId",
		headerText : "의뢰자아이디",
		visible : false
	},{
		dataField : "reqUserNm",
		headerText : "의뢰자",
		width : "7%"
	},{
		dataField : "reqDt",
		headerText : "의뢰일자",
		width : "10%"
	},{
		dataField : "exmntId",
		headerText : "검토자아이디",
		visible : false
	},{
		dataField : "exmntUserId",
		headerText : "검토자",
		width : "7%"
	},{
		dataField : "exmntDt",
		headerText : "검토일자",
		width : "10%"
	},{
		dataField : "reqDtDl",
		headerText : "검토기한",
		width : "10%"
	},{
		dataField : "apprId",
		headerText : "결재ID",
		visible : false
	},{
		dataField : "alertId",
		headerText : "카운트알람ID",
		visible : false
	},{
		dataField : "reviewYn",
		headerText : "검토구분",
		width : "10%"
	},
	{
		dataField : "productNote",
		headerText : "비고",
		style : "tbLft",
		editable : false
	},
	{
		dataField : "exmntVal",
		headerText : "검토결과요약",
		style : "tbLft",
		editable : false
	},
	{
		dataField : "labelCd",
		headerText : "표시사항유형",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height: 400,
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_Search", columnLayout, auiGridProps);
	//더블클릭 이벤트
	AUIGrid.bind("#grid_Search", "cellDoubleClick", function( event ) {
		$("#detailBlock").show();
		AUIGrid.resize("#grid_Detail");
		// 초기화
		initDetailBlock();

		var items = event.item; // 선택 아이템들
		//연구소 사람들 한정과 진행상태 완료 한정
// 		if('${session.labSeYn}' != 'Y' && '${session.roleNo}' != '20') {
// 			if('${session.userId}' != items.reqUserId) {
// 				alert("상세보기 권한이 없습니다.");
// 				return;
// 			}
// 		}

		if(items.length <= 0 || items.length > 1){
			return;
		}

		//상세 폼
		document.getElementById('labelReqIdx').value = items.labelReqIdx;
		document.getElementById('labelCd').value = items.labelCd == null ? '' : items.labelCd;
		document.getElementById('exmntDt').value = items.exmntDt;
		document.getElementById('jdgSe').value = items.jdgSe == null ? '' : items.jdgSe;
		document.getElementById('exmntVal').value = items.exmntVal;

		//버튼 활성화
		//표시사항 유형이 empty가 아닐때 표시사항의회상세테이블 가져오기
		if (!fnIsEmpty($.trim($('#saveForm').find(
				'#labelReqIdx').val())))
			searchLmLabelReqDtlList();
	});

}

function initDetailGrid() {
	var columnLayout = [ {
		dataField : "labelCd",
		headerText : "표시사항코드",
		visible : false
	}, {
		dataField : "labelIemSeq",
		headerText : "항목코드",
		visible : false
	},
	{
		dataField : "iemDiv",
		headerText : "구분",
		width : "9%",
		style : "tbLft",
		cellMerge : true,
		editable : false
	},
	{
		dataField : "iemNm",
		headerText : "항목",
		width : "20%",
		style : "tbLft",
		editable : false
	},
	{
		dataField : "essntlYn",
		headerText : "필수여부",
		width : 60,
		editable : false
	}, {
		dataField : "printty",
		headerText : "활자",
		width : 80,
		style : "tbLft"
	}, {
		dataField : "iemJdgSe",
		headerText : "검토",
		visible : false
	}, {
		dataField : "iemJdgSeY",
		headerText : "적합",
		width : 45,
		renderer : {
			type : "CheckBoxEditRenderer",
			showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
			editable : true,
			checkValue : 'Y', // true, false 인 경우가 기본
			unCheckValue : 'N'
		}
	}, {
		dataField : "iemJdgSeN",
		headerText : "부적합",
		width : 45,
		renderer : {
			type : "CheckBoxEditRenderer",
			showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
			editable : true,
			checkValue : 'Y', // true, false 인 경우가 기본
			unCheckValue : 'N'
		}
	},

	{
		dataField : "reviewDetail",
		headerText : "심의세부내용",
		style : "tbLft",
		editable : true
	},
	{
		dataField : "iemCeck",
		headerText : "항목별주요체크사항",
		style : "tbLft",
		editable : false
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showStateColumn : true,
		showRowNumColumn : true,
		enableCellMerge : true,
		rowNumHeaderText : "번호",
		noDataMessage : "표시할 내용이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_Detail", columnLayout, auiGridProps);
	// 에디팅 정상 종료 이벤트 바인딩
	AUIGrid.bind("#grid_Detail", "cellEditEnd", auiCellEditingHandler);
}

//체크 박스 편집 핸들러
function auiCellEditingHandler(event) {
	if (event.type == "cellEditEnd"
			&& (event.dataField == 'iemJdgSeY' || event.dataField == 'iemJdgSeN')) {
		// 체크 박스에 맞는 rowItem 얻기
		var rowItem = AUIGrid.getItemByRowIndex("#grid_Detail",
				event.rowIndex);

		// 체크박스가 Y 로 변했다면 적합 또는 부적합이 반대로
		var value = (event.value == "Y") ? "N" : "";

		if (event.dataField == 'iemJdgSeY')
			rowItem.iemJdgSeN = value;
		else if (event.dataField == 'iemJdgSeN')
			rowItem.iemJdgSeY = value;

		// row 데이터 업데이트
		AUIGrid.updateRow("#grid_Detail", rowItem, event.rowIndex);

		//그리드의 적합 부적합이 모두 등록이 됐으면 최종 결과에 결과값 입력
		var items = AUIGrid.getGridData("#grid_Detail");
		var checkNcnt = false;
		for ( var i in items) {
			if (items[i].iemJdgSeN == 'Y') {
				checkNcnt = true;
				break;
			}
		}
		if (checkNcnt)
			$('#saveForm').find('#jdgSe').val("P24002");
		else
			$('#saveForm').find('#jdgSe').val("P24001");
	}
}


function initBtn () {
	//조회
	$('#searchResult').click(function(){
		fn_search_grid("lm/selectLmLabelReqList.hdwp", "lm0101RSeachForm", "#grid_Search");
		$("#lm0101RSeachForm").find("#countAlertYn").val('');// 메인화면 카운트알람 여부 초기화
		$("#detailBlock").hide();
		initDetailBlock();
	});

	//삭제
	$('#deleteResult').click(function(){
		//선택된 그리드 가져오기
		var selectedItems = AUIGrid.getSelectedItems("#grid_Search");
		if(selectedItems.length <= 0 || selectedItems > 1) {
			alert("삭제할 표시사항을 선택해주세요.");
			return;
		}
		//DEL_YN을 Y로
		var param = selectedItems[0].item;
		//진행상태가 완료 또는 진행중인 건은 삭제 안됨 진행상태 DB 다녀오기
		if('${session.roleNo}' !== '1') {
			if(!fnIsEmpty(param.apprId)) {
				var apprState = fnAjaxAction("/cm11/selectApprState.hdwp", {apprId:param.apprId});
				if(apprState != null && parseInt(apprState) > 0) {
					alert("결재가 완료되었거나 진행중입니다. 수정하실 수 없습니다.");
					return;
				}
			}
		}

		if(!confirm("삭제하시겠습니까?"))
    		return;
		var delType = fnAjaxAction("lm/deleteLmLabelReq.hdwp", param);
		if(delType > 0) {
			alert('삭제되었습니다.');
			AUIGrid.removeRow("#grid_Search", "selectedIndex");
		}
	})

	//EXCEL
	$("#excelResult").click(function(){
		AUIGrid.setProperty("#grid_Search", "exportURL", "export.hdwp");
		var excelProps = {
				exceptColumnFields : [
							"labelReqIdx",
							"jdgSe",
							"reqState",
							"reqUserId",
							"exmntId",
							"apprId",
							"alertId",
							"labelCd"
				]
			};
		AUIGrid.exportToXlsx("#grid_Search", excelProps);
	});
}

function initDetailBtn(){
	$('#detailSizePlus').click(function() {
		fnGridResize(100);
	});
	$('#detailSizeMinus').click(function() {
		fnGridResize(-100);
	});

	$("#updateBtn").click(function(){
		// 저장 버튼 보여주고 수정 숨기기, 폼 및 그리드 활성화
		enabledDetailFormAndBtnAndGrid();
	});

	$("#saveBtn").click(function(){
		//저장
		if (formValidationCheck("saveForm"))
			return;

		var data = $("#saveForm").serializeFormJSON();
		//판정, 로그인 아이디
		data.jdgSe = $('#saveForm').find('#jdgSe').val();
		data.userId = '${session.userId}';

		//진행상태 → 상신
		data.reqState = 'P17004';

		//디테일단 grid 저장 - update된 데이터가 있는지 확인, update가 있으면 전체 삭제후 다시 저장
		var addedRowItems = AUIGrid.getAddedRowItems("#grid_Detail");
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_Detail");
		if (editedRowItems.length > 0 || addedRowItems.length > 0) {
			data.addGridList = AUIGrid.getGridData("#grid_Detail");
		}
// 		alert(JSON.stringify(data));
		var saveType = fnAjaxAction2("lm/lm0101RSave.hdwp", JSON
				.stringify(data), 'POST');
		if (Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
			//다시 목록으로..
			$('#searchResult').click();
		}
	});
}

function fnGridResize(size) {
	if (size < 0) {
		if ($('#grid_Detail').height() + (size) < 300)
			return;
	}
	$('#grid_Detail').height($('#grid_Detail').height() + (size));
	AUIGrid.resize("#grid_Detail");
	$('.subLeft').height($('.subLeft').height() + (size));
	$('.aui-checkbox')
			.prop('disabled', $('.aui-checkbox').prop('disabled'));
}

function initComboChange() {
	//labelCd
	$('#saveForm').find('#labelCd').change(
			function() {
				var sLabelCd = $('#saveForm').find('#labelCd').val();

				AUIGrid.setGridData("#grid_Detail", []);
				$('#saveForm').find('#jdgSe').val(""); //결과 기본 셋팅

				if (!fnIsEmpty(sLabelCd)) {
					var gridData = fn_search_grid_add(
							"lm/selectLmLabelDtlList.hdwp",
							"#grid_Detail", {
								labelCd : sLabelCd
							});
					AUIGrid.addRow("#grid_Detail", gridData, 'last');
					$('#saveForm').find('#jdgSe').val('P24001'); //결과 적합 기본 셋팅
				}
			});
}

function datePickerDisabled(value, dtId) {
	$('#'+dtId+'1').datepicker("option", "disabled", value);
	$('#'+dtId+'2').datepicker("option", "disabled", value);
	var dateVal = fnGetToday(0,0);
	if(value)
		dateVal = "";
	$('#'+dtId+'1').val(dateVal);
	$('#'+dtId+'2').val(dateVal);
}
function searchCkeckEvent (ckId, dtId) {
	//의뢰일자, 검토일자 체크박스 체인지 이벤트
	$(ckId).change(function(){
		datePickerDisabled(!$(ckId).prop('checked'), dtId);
	});
}

function initDetailBlock(){
	AUIGrid.setGridData("#grid_Detail", []);
	document.getElementById('saveForm').reset();
	disabledDetailFormAndBtnAndGrid();
}

function disabledDetailFormAndBtnAndGrid(){
	$("#saveBtn").hide();
	$("#updateBtn").show();
	AUIGrid.setProperty("#grid_Detail", "editable", false);
	$("#detailBlock").find("input, select, textarea, checkbox").each(function(){
		$(this).prop("disabled", true);
	});
	$('#exmntDt').datepicker("option", "disabled", true);
}

function enabledDetailFormAndBtnAndGrid(){
	$("#saveBtn").show();
	$("#updateBtn").hide();
	AUIGrid.setProperty("#grid_Detail", "editable", true);
	$("#detailBlock").find("input, select, textarea, checkbox").each(function(){
		$(this).prop("disabled", false);
	});
	$('#exmntDt').datepicker("option", "disabled", false);
}


function searchLmLabelReqDtlList() {
	fn_search_grid_data("lm/selectLmLabelReqDtlList.hdwp", "#grid_Detail",
			{
				labelReqIdx : $('#saveForm').find('#labelReqIdx').val()
			});
}

</script>
<div id="lm0101RDiv">
	<article class="subConStit">
	<h6>표시검토현황 및 결과</h6>
	<div class="tbBtnBox">
		<button id="searchResult" class="tbBtn">조회</button>
		<button type="submit" id="deleteResult" class="tbBtn">삭제</button>
		<button type="button" id="excelResult" class="tbBtn">엑셀</button>
	</div>
	</article>
	<form id="lm0101RSeachForm">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">구분</th>
		    	<td>
		    	<select id="reqSe" name="reqSe" class="wd150"></select>
		    	</td>
			    <th class="wd10p">의뢰부서</th>
			    <td>
			    <input type="hidden" id="reqDeptCd" name="reqDeptCd" value="${session.deptCd}"/>
			    <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd200"/>
			    </td>
			    <th class="wd10p">의뢰자</th>
			    <td>
			    <input type="hidden" id="reqUserId" name="reqUserId" value="${session.userId}"/>
			    <input type="text" id="reqUserNm" name="reqUserNm" class="wd150"/>
			    </td>
		    </tr>
			<tr>
		    	<th class="wd10p">제품명</th>
		    	<td>
		    	<input type="text" id="produtNm" name="produtNm" class="wd150"/>
		    	</td>
	  			<th class="wd10p">의뢰일자</th>
		    	<td>
		    	<input type="checkbox" id="reqDtCk" name="reqDtCk"/>
		    	<div class="dateBox wd120"><input type="text" id="searchReqDt1" name="searchReqDt1" class="wd90"/></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox wd120"><input type="text" id="searchReqDt2" name="searchReqDt2" class="wd90"/></div>
		    	</td>
		    	<th class="wd10p">식품유형</th><!-- 식약처 식품유형 코드 -->
		    	<td>
		    	<input type="text" id="reqPrdlstNm" name="reqPrdlstNm" class="wd150"></input>
		    	</td>
		    </tr>
		    <tr>
		    	<th class="wd10p">업체명</th>
		    	<td>
		    	<input type="text" id="entpNm" name="entpNm" class="wd150"/>
		    	</td>
		    	<th class="wd10p">검토일자</th>
		    	<td>
		    	<input type="checkbox" id="exmntDtCk" name="exmntDtCk"/>
		    	<div class="dateBox wd120"><input type="text" id="searchExmntDt1" name="searchExmntDt1" class="wd90"/></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox wd120"><input type="text" id="searchExmntDt2" name="searchExmntDt2" class="wd90"/></div>
		    	</td>
			    <th class="wd10p">검토구분</th>
			   	<td>
	   				<input type="radio" id="reviewAll" name="reviewYn"  value="" checked>전체
		    		<input type="radio" id="reviewY" name="reviewYn"  value="Y">신규
		    		<input type="radio" id="reviewN" name="reviewYn"  value="N">재검토
	    		</td>
		    </tr>
		</table>
	</form>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_Search" class="w100p gridResize"></div>

	<div id="detailBlock" class="w100p" style="margin-top: 10px; display:none;">
		<form id="saveForm">
		<input type="hidden" id="labelReqIdx" name="labelReqIdx">
		<h6>세부 내용</h6>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh">표시사항유형</th>
					<td><select id="labelCd" name="labelCd"
						class="wd160 inputCheck" disabled></select></td>
					<th class="ensTh">검토일자</th>
					<td>
						<div class="dateBox">
							<input type="text" id="exmntDt" name="exmntDt" class="wd120" disabled />
						</div>
					</td>
					<th class="ensTh">결과</th>
					<td><select id="jdgSe" name="jdgSe"
						class="wd150 anAble inputCheck" disabled></select></td>
				</tr>
				<tr>
					<th>검토결과요약</th>
					<td colspan="7"><textarea id="exmntVal" name="exmntVal" disabled></textarea>
					</td>
				</tr>
			</table>
			<article class="subConStit">
				<div class="tbBtnBox">
					<button type="button" id="detailSizePlus" class="oneBtn">
						<span style="font-weight: bold; font-size: 20px">+</span>
					</button>
					<button type="button" id="detailSizeMinus" class="oneBtn">
						<span style="font-weight: bold; font-size: 25px">-</span>
					</button>
				</div>
			</article>
			<div id="grid_Detail" class="w100p gridResize"></div>
		</form>
		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="submit" id="updateBtn" class="tbBtn">수정</button>
				<button style="display:none" type="submit" id="saveBtn" class="tbBtn">저장</button>
			</div>
		</article>
	</div>
</div>