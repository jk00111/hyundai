<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
var chekItmScoreLst;
$(document).ready(function() {
	//점검유형코드
	var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd:'G01'});
	jsonComboForm("chekTyCd", "G01", "","sc0102Iform", chekTyCdLst);

	//달력
	fnDatePickerImg("chekDt");

	initGridSc0102I();

	//결재페이지 확인
	if('${session.labSeYn}' != 'Y')
		$('#apprDivT').hide();

	var modeObj = initEditMode('${sc01VO.saveType}');
	initBtnEventSc0102I(modeObj);
});
function initEditMode (type) {
	var modeObj;
	//항목들 조회 - 점검유형 풀기
	searchGridSc0102I('detail');
	var sAuth = false;
	//수검자만 수정
	if(('${sc01VO.limsId}').includes('${session.userId}')){
		sAuth = true;
	}

	//연구원들..결재하는 것 땜에.. 아니면 등록자만 결재를 진행할 수 있게 해야하는데.....ㅜ
	//확정전 수정못함 - 결재상관없음 '&& ${sc01VO.chekProgsStepCd}' != 'A'
	if('${session.labSeYn}' == 'Y')
		sAuth = true;

	modeObj = $('#subWrap').viewMode({
		mode:'view', 	//edit, view
		auth:sAuth
	});
	//점검일자 잠금
	$('#chekDt').datepicker("option", "disabled", true);

	//▼ ▲ 버튼 show
	$('#sc0102IBtn09').show();
	$('#sc0102IBtn10').show();

	return modeObj;
}
function searchGridSc0102I (type) {
	//점검유형코드가 선택되었는지 확인
	var sChekTyCd = $('#sc0102Iform').find('#chekTyCd').val();
	//alert(sChekTyCd)
	if(fnIsEmpty(sChekTyCd)) {
		AUIGrid.setGridData("#grid_sc0102I", []);
		return;
	}
	var gridList = {};
	gridList = fn_add_list("sc/selectTbHschk004HList.hdwp", $('#sc0102Iform').serializeFormJSON());

	//각 스코어 콤보 한번에 조회
	if(gridList.length > 0)
		chekItmScoreLst = fnAjaxAction("sc/selectChekItmScoreCombo.hdwp", {chekTyCd:gridList[0].chekTyCd, chekRegSeq:gridList[0].chekRegSeq});
	AUIGrid.setGridData("#grid_sc0102I", gridList);
	//점검등록순번
	$('#sc0102Iform').find('#chekRegSeq').val(gridList[0].chekRegSeq);
}
function initGridSc0102I () {
	var columnLayout = [{
		dataField : "chekTyCd",
		headerText : "점검유형코드",
		visible : false
	},{
		dataField : "chekRegSeq",
		headerText : "점검등록순번",
		visible : false
	},{
		dataField : "chekItmJ1LvlCd",
		headerText : "점검항목제1레벨코드",
		visible : false
	},{
		dataField : "chekItmJ2LvlCd",
		headerText : "점검항목제2레벨코드",
		visible : false
	},{
		dataField : "chekItmJ3LvlCd",
		headerText : "점검항목제3레벨코드",
		visible : false
	},{
		dataField : "chekItmJ4LvlCd",
		headerText : "점검항목제4레벨코드",
		visible : false
	},{
		dataField : "chekItmJ5LvlCd",
		headerText : "점검항목제5레벨코드",
		visible : false
	},{
		dataField : "chekEvalFgCd",
		headerText : "점검평가구분코드",
		visible : false
	},{
		dataField : "depth",
		headerText : "구분",
		width : "23%",
		style : "tbLft",
		editable: function () {

		}
		//cellMerge : true
	},{
		dataField : "chekItmNm",
		headerText : "항목",
		style : "tbLft",
		editable: false
	},{
		dataField : "chekItmDmarkVal",
		headerText : "배점",
		width : "3%",
		editable: false
	},{
		dataField : "chekEvalFgDtlCd",
		headerText : "현장평가",
		width : "5%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(Math.abs(item.chekResultScore) > 0) {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		},
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			var keyValue = item.chekTyCd + item.chekRegSeq + item.chekItmJ1LvlCd
            + item.chekItmJ2LvlCd + item.chekItmJ3LvlCd + item.chekItmJ4LvlCd
            + item.chekItmJ5LvlCd + item.chekEvalFgCd;
			for(var i in chekItmScoreLst) {
				if(chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["code"] == value) {
					retStr = chekItmScoreLst[i]["codeName"];
					item.chekResultScore = chekItmScoreLst[i]["chekItmScore"];
					break;
				} else if(chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["chekItmScore"] == '0') {
					retStr = chekItmScoreLst[i]["codeName"];
				}
			}
			return retStr == "" ? value : retStr;
		},
      	editRenderer : {
			type : "DropDownListRenderer",
			listFunction : function(rowIndex, columnIndex, item, dataField) {
				var keyValue = item.chekTyCd + item.chekRegSeq + item.chekItmJ1LvlCd
	             + item.chekItmJ2LvlCd + item.chekItmJ3LvlCd + item.chekItmJ4LvlCd
	             + item.chekItmJ5LvlCd + item.chekEvalFgCd;
				var lst = gridComboChekTotScLst(chekItmScoreLst, keyValue);
				return lst;
			},
			keyField : "code", 			// key 에 해당되는 필드명
	    	valueField : "codeName"
		}
	},{
		dataField : "chekResultScore",
		headerText : "항목총점",
		width : "4%",
		visible : false
	},{
		dataField : "imgId",
		headerText : "이미지",
		visible : false
	},{
		dataField : "addImg",
		headerText : "이미지",
		width : "5%",
		editable: false,
		renderer : {
			type : "IconRenderer",
			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
			iconHeight : 16,
			iconPosition : "right",
			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
				"default" : "../../../images/add_file.png"
			},
			onclick : function(rowIndex, columnIndex, value, item) {
				addImgFile(rowIndex, columnIndex, item);
			}
		}
	},{
		dataField : "chekPointDesc",
		headerText : "지적사항",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "chekImproDesc",
		headerText : "개선사항",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "chekRmkDesc",
		headerText : "행정처분",
		width : "10%",
		style : "tbLft",
		editable: false
	}];
	// 푸터 설정
	var footerObject = [ {
		labelText : "",
		positionField : "#base"
	}, {
		labelText : "총 점",
		positionField : "chekItmNm"
	}, {
		dataField : "chekItmDmarkVal",
		positionField : "chekItmDmarkVal",
		operation : "SUM",
		formatString : "#,##0"
	}, {
		dataField : "chekResultScore",
		positionField : "chekEvalFgDtlCd",
		operation : "SUM",
		formatString : "#,##0",
		labelFunction:function(value, columnValues, footerValues){
			var newValue = footerValues[2] - footerValues[3]
			$('#sc0102Iform').find('#chekTotscVal').val(newValue)
			return newValue;
		}
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		showFooter : true,
		noDataMessage:"표시할 내용이 없습니다.",
		height:(gridHeight("grid_sc0102I")-50),

		fixedColumnCount : 16,
		editableOnFixedCell : true
	}
	AUIGrid.create("#grid_sc0102I", columnLayout, auiGridProps);
	// 푸터 객체 세팅
	AUIGrid.setFooter("#grid_sc0102I", footerObject);
}
function addImgFile (rowIndex, columnIndex, item) {
	if(formValidationCheck("sc0102Iform"))
		return;

	item.chekObjCd = $('#sc0102Iform').find('#chekObjCd').val();
	item.chekObjSeq = '1';
	item.chekProgsSeq = $('#sc0102Iform').find('#chekProgsSeq').val();//입력, 확정 등등
	item.chekDt = $('#sc0102Iform').find('#chekDt').val();
	item.editable = AUIGrid.getProperty("#grid_sc0102I", "editable");
	item.rowIndex = rowIndex;
	var option = "toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=no";
	gfncShowWindow("sc/sc0101P.hdwp?" + $.param(item),"이미지첨부관리",950,730,option,"sc0102Iform");
}
function getUserReturnValue (returnValue) {
	$('#sc0102Iform').find('#limsId').val(returnValue.userId);
	$('#sc0102Iform').find('#limsNm').val(returnValue.userNm);
}
function fnGridResize(size) {
	if(size < 0) {
		var dHeight = $(window).height() - 400;
		if($('#grid_sc0102I').height()+(size) < dHeight)
			return;
	}
	$('#grid_sc0102I').height($('#grid_sc0102I').height()+(size));
	AUIGrid.resize("#grid_sc0102I");
	$('.subLeft').height($('.subLeft').height()+(size));
}
function initBtnEventSc0102I (modeObj) {
	//수검자 찾기
	$('#sc0102IBtn07').click(function(){
		var returnVal = gfncShowWindow("sc/sc0103P.hdwp","수검자찾기",500,410,null,"sc0102Iform");
	});
	//팝업(결재)
    $('#apprBtn').click(function() {
    	fnpopSet([2], "sc0102IDiv", "sc0102Iform", modeObj.getMode(), 1);
    });
  	//팝업(SMS)
  	$('#smsBtn').click(function(){
  		fnpopSet([3], "sc0102IDiv", "sc0102Iform", modeObj.getMode(), 1);
  	});
  	//목록
	$('#sc0102IBtn03').click(function(){
		fnViewPage('sc/sc0102M.hdwp', 'sc0102IDiv', {saveType:"saveSearch"});
	});
	//수정
	$('#sc0102IBtn01').click(function(){
		//결재 - hide가 아니면 체크
		if(!cmnApprLineDtlCheck("sc0102Iform"))
			return;

		fnpopSet([2,3], "sc0102IDiv", "sc0102Iform", "edit", 2);

		//if('${session.labSeYn}' != 'Y')
		AUIGrid.setProperty("#grid_sc0102I", "editableOnFixedCell", false); //editingOnKeyDown 토글

		modeObj = $('#subWrap').viewMode({
			mode:'edit' 	//edit, view
		});
		//grid edit
		AUIGrid.setProperty("#grid_sc0102I", "editable" , true);
		//연구소인데 수검자가 아닌경우에는 grid 수정 못함..(연구소는 다됨)
		/* if('${session.labSeYn}' == 'Y' && '${sc01VO.limsId}' != '${session.userId}') {
			//grid edit
			AUIGrid.setProperty("#grid_sc0102I", "editable" , false);
		} */
		//연구소가 아니면 결재버튼 숨김
		if('${session.labSeYn}' != 'Y')
			$('#sc0101IBtn06').hide();
	});
	//저장
	$('#sc0102IBtn02').click(function(){
		//validation check
		if(formValidationCheck("sc0102Iform"))
			return;

		//수검자 별도 체크
		if(fnIsEmpty($.trim($('#sc0102Iform').find('#limsNm').val())))	{
			alert("수검자는 필수사항입니다.");
			$('#sc0102Iform').find('#limsNm').focus();
			return;
		}
		if(fnIsEmpty($.trim($('#sc0102Iform').find('#limsId').val())))	{
			alert("수검자는 필수사항입니다.");
			$('#sc0102Iform').find('#limsId').focus();
			return;
		}

		var param = $('#sc0102Iform').serializeFormJSON();
		param.chekTyCd = $('#chekTyCd').val();

		//grid 의 수정한 데이터가 있는지 확인
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0102I");
		if(editedRowItems.length > 0) {
			param.saveSc01VOLst = editedRowItems;

			//TB_HSCHK008D 쪽에 등록..
			param.chekResultRegYn = '1'; 	//점검결과등록여부
			param.chekProgsStatCd = '11'; 	//점검진행상태코드, 수정21 수정불가11
			param.userNm = '${session.userNm}';
			param.chekPerfmCnfmerDeptNm = '${session.deptNm}';
			param.chekPerfmCnfmerPositNm = '${session.roleNm}';
		} else {
			//수검자가 변경되었는지?
			if(editedRowItems.length == 0 && ('${sc01VO.limsId}').includes($('#limsId').val())) {
				alert("수정된 체크리스트가 없습니다.");
				return;
			}
		}
		//SMS정보
		param.cm06VO = smsInfoSaveData();
		//sms msg가 입력되지 않음.
		if(param.cm06VO.saveType == "noVali")
			return;

		var sConfirm = "";
		if(param.cm06VO.saveType != "noData")
			sConfirm += "· SMS 수신 사원들이 선택되었습니다.\n";
		if(!confirm(sConfirm + " 저장하시겠습니까?"))
       		return;

		//저장
		var saveType = fnAjaxAction2('sc/sc0101IUpdate.hdwp',JSON.stringify(param),'POST');
		if(Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
   			//다시 목록으로..
			$('#sc0102IBtn03').click();
		}
	});
	//결재버튼클릭
	$('#sc0102IBtn06').click(function(){
		//validation check - 수검자땜에... 등 기본 내용확인
		if(formValidationCheck("sc0102Iform"))
			return;

		//수검자 별도 체크
		if(fnIsEmpty($.trim($('#sc0102Iform').find('#limsNm').val())))	{
			alert("수검자는 필수사항입니다.");
			$('#sc0102Iform').find('#limsNm').focus();
			return;
		}
		if(fnIsEmpty($.trim($('#sc0102Iform').find('#limsId').val())))	{
			alert("수검자는 필수사항입니다.");
			$('#sc0102Iform').find('#limsId').focus();
			return;
		}

		//현장평가 감점에 대한 개선사항등록이 완료되었는지 확인
		var gridData = AUIGrid.getGridData("#grid_sc0102I");
		for(var i in gridData) {
			var item = gridData[i];
			if(Math.abs(item.chekResultScore) > 0) {
				if(fnIsEmpty($.trim(item.chekImproDesc))) {
					alert("[No."+ (parseInt(i)+1) +"] 개선사항을 등록하세요.");
					AUIGrid.setSelectionByIndex("#grid_sc0102I", i, 16);
					return;
				}
			}
		}

		//결재진행확인
		var param = $('#sc0102Iform').serializeFormJSON();
		param.chekTyCd = $('#sc0102Iform').find('#chekTyCd').val();
		param.cm11VO = apprLineDtlSaveData();

		if(param.cm11VO.saveType == 'noData' || param.cm11VO.saveType == 'noEdit')
    		return;

		//변경된 데이터 확인 - 개선사항
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0102I");
		if(editedRowItems.length > 0) {
			param.saveSc01VOLst = editedRowItems;
			param.saveType = "update";
		}

		var msg = "·결재라인이 지정되어있습니다.\n 저장하시겠습니까?";
		//SMS정보
		param.cm06VO = smsInfoSaveData();
		//sms msg가 입력되지 않음.
		if(param.cm06VO.saveType == "noVali")
			return;
		if(param.cm06VO.saveType != "noData")
			msg = "·문자 수신 사원들이 선택되었습니다.\n" + msg;

		if(!confirm(msg))
			return;

		//결제 재목
		param.cm11VO.subject = $('#chekTyCd option:selected').text() + ' ' + $('#chekRegSeq').val() + ' '
		                      + $('#chekDt').val() + ' '  + $('#chekObjCd').val() + ' '
		                      + $('#chekObjNm').val() + ' ' + $('#chekObjSeq').val();

		var saveType = fnAjaxAction2("sc/sc0101IApprSave.hdwp", JSON.stringify(param),'POST');
		if(Math.abs(saveType) > 0) {
			alert('상신되었습니다.');
   			//다시 목록으로..
			$('#sc0102IBtn03').click();
		}
	});
	$('#sc0102IBtn09').click(function(){
		fnGridResize(100);
	});
	$('#sc0102IBtn10').click(function(){
		fnGridResize(-100);
	});
}
function fnRetunValueAddImgCnt (returnValue, rowIndex) {
	var item = {};
	item.addImg = returnValue;
	AUIGrid.updateRow("#grid_sc0102I", item, rowIndex);
}
</script>
<div id="sc0102IDiv">
	<div id="subWrap">
		<article class="subConStit">
		<h6>체크리스트 상세(협력사)</h6>
		<div class="tbBtnBox">
			<button type="button" id="sc0102IBtn09" class="oneBtn"><span style="font-weight: bold; font-size: 20px">+</span></button>
			<button type="button" id="sc0102IBtn10" class="oneBtn"><span style="font-weight: bold; font-size: 25px">-</span></button>
		</div>
		</article>
		<form id="sc0102Iform" name="sc0102Iform" onsubmit="return false;">
			<input type="hidden" id="chekRegSeq" name="chekRegSeq" value="${sc01VO.chekRegSeq}"/>
			<input type="hidden" id="chekObjSeq" name="chekObjSeq" value="1"/>
			<input type="hidden" id="chekTpFgCd" name="chekTpFgCd" value="1"/> <!-- 점검유형의 하위코드(확인해야함) -->
			<input type="hidden" id="chekTotscVal" name="chekTotscVal" value="${sc01VO.chekTotscVal}"/>
			<input type="hidden" id="chekProgsSeq" name="chekProgsSeq" value="${sc01VO.chekProgsSeq}"/>
			<input type="hidden" id="chekProgsStepCd" name="chekProgsStepCd" value="${sc01VO.chekProgsStepCd}"/>
			<input type="hidden" id="apprId" name="apprId" value="${sc01VO.apprId}"/>
			<input type="hidden" id="smsId" name="smsId" value="${sc01VO.smsId}"/>
			<input type="hidden" id="userId" name="userId" value="${session.userId}"/>

			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh wd10p">점검유형</th>
					<td>
					<select id="chekTyCd" name="chekTyCd" class="wd200 anAble inputCheck"></select>
					</td>
					<th class="ensTh wd10p">협력사</th>
					<td colspan="3">
					<input type="text" id="chekObjCd" name="chekObjCd" value="${sc01VO.chekObjCd}" class="wd15p inputCheck" readonly="readonly"/>
					<input type="text" id="chekObjNm" name="chekObjNm" value="${sc01VO.chekObjNm}" class="wd68p" readonly="readonly">
					</td>
				</tr>
				<tr>
					<th class="ensTh wd10p">점검일자</th>
					<td>
						<div id="dateBox" class="dateBox"><input type="text" id="chekDt" name="chekDt" class="inputCheck" readonly="readonly" value="${sc01VO.chekDt}"/></div>
					</td>
					<th class="ensTh wd10p">점검자</th>
					<td>
					<c:if test="${sc01VO.checkId == null or sc01VO.checkId == ''}">
						<input type="hidden" id="checkId" name="checkId" value="${session.userId}" class="inputCheck"/>
						<input type="text" id="checkNm" name="checkNm" value="${session.userNm}" readonly="readonly" class="inputCheck"/>
					</c:if>
					<c:if test="${sc01VO.checkId != null and sc01VO.checkId != ''}">
						<input type="hidden" id="checkId" name="checkId" value="${sc01VO.checkId}" class="inputCheck"/>
						<input type="text" id="checkNm" name="checkNm" value="${sc01VO.checkNm}" readonly="readonly" class="inputCheck"/>
					</c:if>
					</td>
					<th class="ensTh wd10p">수검자</th>
					<td>
						<input type="hidden" id="limsId" name="limsId" value="${sc01VO.limsId}"/>
						<input type="text" id="limsNm" name="limsNm" value="${sc01VO.limsNm}" readonly="readonly" class="anAble"/>
						<button type="button" id="sc0102IBtn07" name="sc0102IBtn07" class="tbBtn">찾기</button>
					</td>
				</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_sc0102I" class="mgT5 w100p gridResize"></div>
		</form>

		<!-- SMS페이지 펼침 -->
		<article id="smsArtice">
			<div class="w100p" style="margin-top: 10px;">
				<div id="smsBtn" class="alertBtn">문자발송</div>
				<form id="smsForm" onsubmit="return false;">
					<input type="hidden" id="smsSe" name="smsSe" value="SC02"/>
					<input type="hidden" id="smsId" name="smsId"/>
				</form>
			</div>
			<div id="smsDiv"></div>
		</article>

		<!--결재페이지 펼침 -->
		<div id="apprDivT">
			<article id="apprArtice">
				<div class="w100p" style="margin-top: 10px;">
					<div id="apprBtn" class="alertBtn">결재</div>
					<form id="apprForm" onsubmit="return false;">
						<input type="hidden" id="apprSe" name="apprSe" value="SC01"/>
						<input type="hidden" id="apprId" name="apprId"/>
					</form>
				</div>
				<div id="apprDiv"></div>
			</article>
		</div>

		<article class="subConStit">
			<div class="tbBtnBox" style="margin-top: 0px;">
				<button type="button" id="sc0102IBtn01" class="tbBtn">수정</button>
				<button type="button" id="sc0102IBtn02" class="tbBtn">저장</button>
				<button type="button" id="sc0102IBtn06" class="tbBtn">결재</button>
				<button type="button" id="sc0102IBtn03" class="tbBtn">목록</button>
			</div>
		</article>

	</div>
</div>