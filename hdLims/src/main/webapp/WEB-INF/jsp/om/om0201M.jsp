<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L35'});
	jsonComboForm("state", "ALL", null,"om0201MleftForm", stateLst);

	var d = new Date();
	var year = d.getFullYear();
	var ordrYrLst = fnOrdrYrLst(1, year);
	var ordrYrLst2 = fnOrdrYrLst(2, year);
	jsonComboForm("ordrYr", year, "ALLNAME","om0201MleftForm", ordrYrLst);
	jsonComboForm("ordrYr", "", null,"om0201MrightForm", ordrYrLst2);

	fnDatePickerImg("beginDate");
	fnDatePickerImg("beginDate2");
	fnDatePickerImg("endDate");
	fnDatePickerImg("endDate2");
	fnHourSetting();

	initGrid(stateLst);
	initGrid2();
	initEvent();

	//기본조회
	$('#om0201Mbtn01').click();
});
function fnHourSetting() {
	var op = "<option value=''>시간</option>";
	for(var i=0; i<24; i++) {
		var h = i;
		if(h<10)
			h = '0'+h
		op+="<option value='"+h+"'>"+h+"시"+"</option>";
	}
	$('#beginH').append(op);
	$('#beginH2').append(op);
	$('#endH').append(op);
	$('#endH2').append(op);
}
function fnOrdrYrLst(type, year) {
	var min = year-10;
	if(type == 2)
		min = year;
	var rVal = [];
	for(i=year+10; i>=min; i--) {
		var data = {};
		data.code = i;
		data.codeName = i;
		rVal.push(data);
	}
	if(type == 1) {
		var data = {}
		data.code = 'before'+min;
		data.codeName = min+'&nbsp;이전';
		rVal.push(data);
	}

	return rVal;
}
function initGrid2() {
	var columnLayout = [{
		dataField : "ordrIdx",
		headerText : "발주 IDX",
		visible : false
	},{
		dataField : "mtlrClCd",
		headerText : "구매구분",
		visible : false
	},{
		dataField : "mtlrClNm",
		headerText : "구매구분",
		style : "tbLft",
		editable : false
	},{
		dataField : "fixAmut",
		headerText : "책정액",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0",
		postfix : " 원",
		editRenderer : {
			type : "InputEditRenderer",
			onlyNumeric : true // Input 에서 숫자만 가능케 설정
		}
	}];
	//푸터설정
	var footerObject = [{
		labelText : "책정액 합계",
		positionField : "mtlrClNm",
		style : "tbLft"
	},{
		dataField : "fixAmut",
		positionField : "fixAmut",
		operation : "SUM",
		dataType : "numeric",
		formatString : "#,##0",
		postfix : " 원",
		style : "tbRgt",
		labelFunction:function(value, columnValues, footerValues){
			var ma = nuNumberFormat($('#mdatAmut').val());
			if(fnIsEmpty($.trim(ma)))
				ma = 0;
			$('#totalfixAmut').val(value);
			$('#sumAmut').val(numberFormat(parseInt(value)+parseInt(ma)));
			return value;
		}
	}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		editable : true,
		showFooter : true,
		noDataMessage:"구매정보 목록이 없습니다.",
		height:gridHeight("grid_om0201M")-170
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid2_om0201M", columnLayout, auiGridProps);
	AUIGrid.setFooter("#grid2_om0201M", footerObject);
}
function initGrid(stateLst) {
	var columnLayout = [{
		dataField : "ordrYr",
		headerText : "구매년도",
		width : "15%"
	},{
		dataField : "ordrMt",
		headerText : "구매월",
		width : "12%"
	},{
		dataField : "ordrNo",
		headerText : "구매차수",
		width : "15%"
	},{
		dataField : "beginDate",
		headerText : "시작일",
		dataType : "date",
		formatString : "yyyy-mm-dd hh"
	},{
		dataField : "endDate",
		headerText : "종료일",
		dataType : "date",
		formatString : "yyyy-mm-dd hh"
	},{
		dataField : "state",
		headerText : "진행상태",
		width : "15%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(stateLst, value)
		}
	}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"구매정보 목록이 없습니다.",
		height:gridHeight("grid_om0201M")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_om0201M", columnLayout, auiGridProps);
	AUIGrid.bind("#grid_om0201M", "cellClick", function(event){
		//데이터 리셋
		fnRightFormReset(2);

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1)
			return;

		//디테일 조회
		var sdata = fnAjaxAction("om/selectOmOrdrDetail.lims", {ordrIdx:items.ordrIdx});
		if(sdata != null) {
			if(!fnIsEmpty($.trim(sdata.mdatAmut)))
				sdata.mdatAmut = numberFormat(sdata.mdatAmut);
			//선택한 차수
			sdata.ordrNo = items.ordrNo;
			fn_form_bind("om0201MrightForm", sdata);
		}
		//grid2
		fn_search_grid_data("om/selectOmOrdrFixList.lims", "#grid2_om0201M", {ordrIdx:items.ordrIdx});

		var mode = 'view';
		var chk = false;

		if(sdata.state == 'L35001' || sdata.state == 'L35002') {
			mode = 'edit';
		} else {
			if(items.ordrNo == '2')
				if(sdata.state2 == 'L35001' || sdata.state2 == 'L35002')
					chk = true;
		}

		$('#om0201MrightDiv').dcViewMode({
			mode:mode
		});
		if(chk) {
			$('#beginDate2').datepicker("option", "disabled", false);
			$('#endDate2').datepicker("option", "disabled", false);
			$('#beginH2').prop('disabled', false);
			$('#endH2').prop('disabled', false);
			$('#om0201Mbtn05').show();
		}
	});
}
function fnRightFormReset(type) {
	//구매년도, 구매월, 날짜 type 1→추가 2→RESET
	$('#om0201MrightForm input, #om0201MrightForm select').each(function(){
		var id = $(this).prop('id');
		if(id=='sumAmut')
			$('#'+id).val(0);
		else
			$('#'+id).val("");
	});
	if(type==1) {
		var d = new Date();
		$('#om0201MrightForm').find('#ordrYr').val(d.getFullYear());
		$('#om0201MrightForm').find('#ordrMt').val(d.getMonth()+1);
	}
	AUIGrid.setGridData("#grid2_om0201M", []);

	$('#om0201MrightDiv').dcViewMode({
		mode:'edit'
	});
	//구매월, 구매년도 풀어줌
	$('#om0201MrightForm').find('#ordrYr').prop('disabled', false);
	$('#om0201MrightForm').find('#ordrMt').prop('disabled', false);
}
//콤마제거
function nuNumberFormat(val) {
	return val.replace(/\,/g,"");
}
//콤마
function numberFormat(value){
	//var pattern = /(-?[0-9]+)([0-9]{3})/;
	var pattern = /(^[+-]?\d+)(\d{3})/;   	// 정규식
	value += '';							// 숫자를 문자열로 변환
	while(pattern.test(value)) {
		value = value.replace(pattern, "$1,$2");
	}
	return value;
}
function fnDateCheck () {
	var beginDt = new Date($('#beginDate').val()+'T'+$('#beginH').val()+':00:00').getTime();
	var endDt = new Date($('#endDate').val()+'T'+$('#endH').val()+':00:00').getTime();
	var beginDt2 = new Date($('#beginDate2').val()+'T'+$('#beginH2').val()+':00:00').getTime();
	var endDt2 = new Date($('#endDate2').val()+'T'+$('#endH2').val()+':00:00').getTime();

	if(endDt < beginDt) {
		alert("1차 종료일이 1차 시작일보다 빠릅니다.");
		$('#endDate').focus();
		return false;
	} else if(beginDt2 < endDt) {
		alert("2차 시작일이 1차 종료일보다 빠릅니다.");
		$('#beginDate2').focus();
		return false;
	} else if(endDt2 < beginDt2) {
		alert("2차 종료일이 2차 시작일보다 빠릅니다.");
		$('#endDate2').focus();
		return false;
	}
	return true;
}
function initEvent(){
	//추가
	$('#om0201Mbtn02').click(function(){
		//오른쪽 grid 조회
		fnRightFormReset(1);
		$('#om0201MrightForm').find('#useYn').val("Y");
		var data = $("#om0201MrightForm").serializeFormJSON();
		fn_search_grid("om/selectOmMtlrClList.lims", "om0201MrightForm", "#grid2_om0201M");
	});
	//저장
	$('#om0201Mbtn05').click(function(){
		//상세정보에 그리드 정보가 있는지 확인
		var gridData = AUIGrid.getGridData("#grid2_om0201M");
		if(gridData.length <= 0) {
			alert("저장할 구매구분 목록이 없습니다.");
			return;
		}
		//check
		if(formValidationCheck("om0201MrightForm"))
    		return;

		//합계금액이 0원일 경우 return
		if(parseInt($('#sumAmut').val()) <= 0) {
			alert("합계금액이 0원입니다.");
			return;
		}
		//2차시작일이 1차 종료일보다 빠를수 없습니다.
		//1차 종료일이 1차 시작일보다 빠르지 못함
		//2차 종료일이 2차 시작일보다 빠르지 못함
		if(!fnDateCheck())
			return;

		var data = $("#om0201MrightForm").serializeFormJSON();
		//구매년도, 구매월, 구매차수가 있을 경우(최초저장시) → 확인
		if(fnIsEmpty($.trim($('#ordrIdx').val()))) {
			var chk = fnAjaxAction("om/chkOmOrdrInfo.lims",data);
			if(chk != null && chk) {
				alert($('#om0201MrightForm').find('#ordrYr').val()+"년도 "+$('#om0201MrightForm').find('#ordrMt').val()+"월에 등록한 구매정보가 있습니다.");
				return;
			}
		} else {
			//승인요청중인지 확인
			var rState = fnAjaxAction("om/chkStateOmOrdrInfo.lims",data);
			var sOrdrNo = $('#om0201MrightForm').find('#ordrNo').val();
			var chk = false;
			var saveType = '1';
			if(rState != null) {
				if(rState.state == 'L35001' || rState.state == 'L35002') {
					chk = true;
				} else {
					if(sOrdrNo == '2')
						if(rState.state2 == 'L35001' || rState.state2 == 'L35002') {
							chk = true;
							saveType = '2';
						}
				}
			}
			if(!chk) {
				alert("승인완료된 구매정보입니다. 수정이 불가능합니다.")
				return;
			}
		}
		//data
		data.saveLst = gridData;
		data.saveType = saveType;
		data.chngId = '${session.userId}';
		//조정금액, 책정액
		data.mdatAmut = nuNumberFormat($('#mdatAmut').val());
		data.sumAmut = nuNumberFormat($('#sumAmut').val());
		//state
		if(fnIsEmpty($.trim($('#state').val())))
			data.state = 'L35001'; //구매요청

		var save = fnAjaxAction2("om/omOrdrInfoSave.lims", JSON.stringify(data), 'POST');
		if(save > 0) {
			alert("저장되었습니다.");
			//오른쪽 reset
			fnRightFormReset(2);
			//구매정보목록 재조회
			$('#om0201Mbtn01').click();
		}

	});
	$('input#mdatAmut').bind("change keyup input", function(){
		$(this).val($(this).val().replace(/^(-?)([0-9]*)([^0-9]*)([0-9]*)([^0-9]*)([0-9]*)([^0-9]*)([0-9]*)([^0-9]*)/, '$1$2$4$6$8'));
		var val = nuNumberFormat($(this).val());
		if(fnIsEmpty($.trim(val)) || val == '-')
			val=0;
		$('#sumAmut').val(numberFormat(parseInt($('#totalfixAmut').val())+parseInt(val)));
		$(this).val(numberFormat($(this).val()));
	});
	//조회
	$('#om0201Mbtn01').click(function(){
		fn_search_grid("om/selectOmOrdrList.lims", "om0201MleftForm", "#grid_om0201M");
		//오른쪽 reset
		fnRightFormReset(2);
	});
}
</script>
<div id="subWrap">
	<section class="subConArea mgT5">
		<div class="conLine conLineBoxWdR6" style="margin-right: 1%">
			<article class="subConStit">
            	<h6>구매정보목록</h6>
            	<div class="tbBtnBox">
					<button type="button" id="om0201Mbtn01" class="tbBtn">조회</button>
					<button type="button" id="om0201Mbtn02" class="tbBtn">추가</button>
				</div>
            </article>
            <form id="om0201MleftForm" name="om0201MleftForm" onsubmit="return false;">
            	<table class="tb02 mgT5 mgB5">
            		<tr>
            			<th class="wd18p">구매년도</th>
						<td>
							<select id="ordrYr" name="ordrYr" class="wd100p"></select>
						</td>
						<th class="wd16p">구매월</th>
						<td>
							<select id="ordrMt" name="ordrMt" class="wd100p">
								<option value="">전체</option>

								<c:forEach begin="1" end="12" varStatus="sc">
									<option value="${sc.count}">${sc.count}</option>
								</c:forEach>
							</select>
						</td>
						<th class="wd18p">진행상태</th>
						<td>
							<select id="state" name="state" class="wd100p"></select>
						</td>
            		</tr>
            	</table>
            </form>
            <div id="grid_om0201M" class="gridResize"></div>
		</div>

		<div class="conLine conLineBoxWdR7" id="om0201MrightDiv">
	    	<article class="subConStit">
	        	<h6>구매상세정보</h6>
	        	<div class="tbBtnBox">
					<button type="button" id="om0201Mbtn05" class="tbBtn">저장</button>
				</div>
	       	</article>
	       	<form id="om0201MrightForm" name="om0201MrightForm" onsubmit="return false;">
	       		<input type="hidden" id="ordrIdx" name="ordrIdx"/>
	       		<input type="hidden" id="state" name="state"/>
	       		<input type="hidden" id="ordrNo" name="ordrNo"/>
	       		<input type="hidden" id="useYn" name="useYn"/>
		       	<table class="tb02 mgT5 mgB5">
		       		<tr>
		       			<th class="wd85 ensTh">구매년도</th>
		       			<td>
		       				<select id="ordrYr" name="ordrYr" class="wd50p inputCheck anAble"></select>
		       			</td>
		       			<th class="wd85 ensTh">구매월</th>
		       			<td>
		       				<select id="ordrMt" name="ordrMt" class="wd50p inputCheck anAble">
								<option value="">선택</option>
								<c:forEach begin="1" end="12" varStatus="sc">
									<option value="${sc.count}">${sc.count}</option>
								</c:forEach>
							</select>
		       			</td>
		       		</tr>
		       		<tr>
		       			<th class="wd85 ensTh">1차시작일</th>
		       			<td>
		       				<div class="dateBox wd64p"><input type="text" id="beginDate" name="beginDate" class="inputCheck wd100p anAble"/></div>
		       				<select id="beginH" name="beginH" class="wd32p inputCheck"></select>
		       			</td>
		       			<th class="wd85 ensTh">1차종료일</th>
		       			<td>
		       				<div class="dateBox wd64p"><input type="text" id="endDate" name="endDate" class="inputCheck wd100p anAble"/></div>
		       				<select id="endH" name="endH" class="wd32p inputCheck"></select>
		       			</td>
		       		</tr>
		       		<tr>
		       			<th class="wd85 ensTh">2차시작일</th>
		       			<td>
		       				<div class="dateBox wd64p"><input type="text" id="beginDate2" name="beginDate2" class="inputCheck wd100p anAble"/></div>
		       				<select id="beginH2" name="beginH2" class="wd32p inputCheck"></select>
		       			</td>
		       			<th class="wd85 ensTh">2차종료일</th>
		       			<td>
		       				<div class="dateBox wd64p"><input type="text" id="endDate2" name="endDate2" class="inputCheck wd100p anAble"/></div>
		       				<select id="endH2" name="endH2" class="wd32p inputCheck"></select>
		       			</td>
		       		</tr>
		       	</table>
		       	<div id="grid2_om0201M" class="gridResize"></div>
		       	<table class="tb02 mgT5 mgB5">
		       		<tr>
			       		<th class="wd30p">조정금액</th>
		       			<td>
		       				<input type="hidden" id="totalfixAmut" name="totalfixAmut"/>
		       				<input type="text" id="mdatAmut" name="mdatAmut" class="wd50p" style="text-align: right;"/>&nbsp;원
		       			</td>
		       		</tr>
		       		<tr>
		       			<th class="wd30p">합계금액</th>
		       			<td>
		       				<input type="text" id="sumAmut" name="sumAmut" class="wd50p anAble" style="text-align: right;"/>&nbsp;원&nbsp;(조정금액+책정액)
		       			</td>
		       		</tr>
		       	</table>
	       	</form>
		</div>

	</section>
</div>