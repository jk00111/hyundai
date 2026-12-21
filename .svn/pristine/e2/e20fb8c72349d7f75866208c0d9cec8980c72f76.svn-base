<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	var mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {});
	jsonComboForm("mtlrClCd", "ALL", null,"om0801MsearchForm", mtlrClCdLst);

	initGrid();
	initEvent();

	//바코드에 포커스
	$('#mtlrseqCd').focus();

	//기본조회
	$('#om0801Mbtn01').click();
});
function initGrid() {
	var columnLayout = [{
		dataField : "mtlrseqCd",
		headerText : "단품일련코드",
		width : "12%",
		editable : false
	},{
		dataField : "ordrIdx",
		headerText : "발주Idx",
		visible : false
	},{
		dataField : "ordrNo",
		headerText : "차수",
		visible : false
	},{
		dataField : "mtlrCd",
		headerText : "실험단품코드",
		visible : false
	},{
		dataField : "ivtrDio",
		headerText : "구분",
		width : "4%",
		editable : false
	},{
		dataField : "mtlrClNm",
		headerText : "단품구분",
		style : "tbLft",
		width : "13%",
		editable : false
	},{
		dataField : "prdtName",
		headerText : "단품명",
		style : "tbLft",
		width : "20%",
		editable : false
	},{
		dataField : "mtlrChrgId",
		headerText : "담당자아이디",
		visible : false
	},{
		dataField : "mtlrChrgNm",
		headerText : "담당자",
		width : "10%",
		editable : false
	},{
		dataField : "unit",
		headerText : "단위",
		width : "7%",
		style : "tbLft",
		editable : false
	},{
		dataField : "inUserId",
		headerText : "입고자아이디",
		visible : false
	},{
		dataField : "inUserNm",
		headerText : "입고자",
		width : "10%",
		editable : false,
		visible : false
	},{
		dataField : "inDt",
		headerText : "입고일",
		width : "13%",
		dataType : "date",
		defaultFormat : "yyyy-mm-dd",
		visible : false
	},{
		dataField : "shlifeDt",
		headerText : "유통기한",
		width : "13%",
		dataType : "date",
		defaultFormat : "yyyy-mm-dd",
		editable : false
	},{
		dataField : "outUserId",
		headerText : "사용자아이디",
		visible : false
	},{
		dataField : "outUserNm",
		headerText : "사용자",
		width : "9%",
		editable : false
	},{
		dataField : "outDt",
		headerText : "사용일",
		width : "13%",
		dataType : "date",
		editRenderer : {
		   	type : "CalendarRenderer",
			defaultFormat : "yyyy-mm-dd",
			showEditorBtnOver : true,
			onlyCalendar : false,
			showExtraDays : true,
			showUncheckDateBtn : true,
			uncheckDateValue : "",
			validator : function(oldValue, newValue, item, dataField, fromClipboard) {
				var chk = false;
				var msg = "2016-02-01 형식으로 입력해주세요.";
				if(fnIsEmpty($.trim(newValue)))
					chk = true;
				else
					chk = dateRegx.test(newValue);

				if(chk) {
					if(!fnIsEmpty($.trim(item.shlifeDt))) {
						chk = checkShofeDt(item.shlifeDt, newValue);
						if(!chk) {
							msg = "유통기한이 사용일보다 빠릅니다.";
						}
					}
				}
				return { "validate" : chk, "message"  : msg };
			}
		}
	},{
		dataField : "etc",
		headerText : "비고",
		style : "tbLft",
		width : "20%"
	},{
		dataField : "omType",
		headerText : "사용촉진여부",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		editable:true,
		showStateColumn : true,
		softRemoveRowMode : false,
		height:gridHeight("grid_om0801M"),
		noDataMessage:"발주 목록이 없습니다.",
		rowStyleFunction : fnShlifeDtColorSetting
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_om0801M", columnLayout, auiGridProps);
	//날짜입력 유효성검사
	AUIGrid.bind("#grid_om0801M", "cellEditEnd", function(event){
		if(event.dataField == 'outDt'){
			if(fnIsEmpty($.trim(event.value))) {
				event.item.outUserId = "";
				event.item.outUserNm = "";
			} else {
				event.item.outUserId = "${session.userId}";
				event.item.outUserNm = "${session.userNm}";
			}
			AUIGrid.updateRow("#grid_om0801M", event.item, event.rowIndex);
		}
	});

	//엔터조회 이벤트
	fn_Enter_Search("om0801MsearchForm", "om0801Mbtn01");

}
//유통기한 7일이내 → 노란색 이후 → 빨간색
function fnShlifeDtColorSetting(rowIndex, item) {
	var shlifeDt = item.shlifeDt;
	if(fnIsEmpty($.trim(shlifeDt)))
		return "";
	var arrsD = shlifeDt.split("-");
	var arrtD = fnGetToday(0,7).split("-");
	var arrtD2 = fnGetToday(0,0).split("-");
	var sD = new Date(arrsD[0], Number(arrsD[1])-1, arrsD[2]); 		//2016-07-06
	var d = new Date(arrtD[0], Number(arrtD[1])-1, arrtD[2]);		//2016-07-04
	var d2 = new Date(arrtD2[0], Number(arrtD2[1])-1, arrtD2[2]); 	//2016-07-11

	if(sD.getTime() < d.getTime() && d2.getTime() <= sD.getTime())
		return "my-cell-style3";
	else if(sD.getTime() < d2.getTime())
		return "my-cell-style1";
	else
		return "my-cell-style2";
}
function checkShofeDt(shlifeDt, newValue) {
	//유통기한과 오늘날짜 계산
	var arrD = newValue.split("-");
	var d = new Date(arrD[0], Number(arrD[1])-1, arrD[2]);
	var arrDt = shlifeDt.split("-");
	var sD = new Date(arrDt[0], Number(arrDt[1])-1, arrDt[2]);
	if(sD.getTime() < d.getTime())
		return false;
	else
		return true;
}
function fnOm0801Msearch(data, type) {
	var gridId = "#grid_om0801M";
	var data = fn_search_grid_add("om/selectOmMtlrIvtrOutList.lims", gridId, data);
	AUIGrid.setGridData(gridId, data);
	//유통기한 확인여부
	var rowItems = AUIGrid.getItemsByValue(gridId, "omType", "Y");
	if(rowItems.length > 0) {
		AUIGrid.setSorting(gridId, [{dataField:"prdtName", sortType:1}, {dataField:"shlifeDt", sortType:1}]);
		alert("동일한 단품 중 유통기한이 더 빠른 단품을 함께 출력합니다.\n\n유통기한을 확인 후 사용해주세요.");
	}
	//바코드에 포커스
	$('#mtlrseqCd').focus();
	//바코드 조회시
	if(type == 2) {
		var gList = AUIGrid.getGridData(gridId);
		if(gList.length > 1) {
			alert("동일한 단품 중 유통기한이 더 빠른 단품이 존재합니다.\n\n유통기한을 확인 후 사용해주세요.");
			$('#mtlrseqCd').val("");
			return;
		}
		var data = gList[0];
		if(!fnIsEmpty($.trim(data.shlifeDt))) {
			if(!checkShofeDt(data.shlifeDt, fnGetToday(0,0))) {
				if(!confirm("· 유통기한이 지난 단품입니다.\n\n유통기한을 무시하고 사용하시겠습니까?")) {
					//바코드 리셋
					$('#mtlrseqCd').val("");
					return;
				}
			}
		}
		AUIGrid.updateRowsById(gridId, {_$uid:data._$uid, outDt:fnGetToday(0,0), outUserId:'${session.userId}', outUserNm:'${session.userNm}'});
		//바코드 리셋
		$('#mtlrseqCd').val("");
		//저장타기?
		$('#om0801Mbtn02').click();
	}
}
function initEvent() {
	fnDatePickerImg("stDt");
	fnDatePickerImg("edDt");
	//조회
	$('#om0801Mbtn01').click(function(){
		fnOm0801Msearch($("#om0801MsearchForm").serializeFormJSON(), 1);
	});
	//저장
	$('#om0801Mbtn02').click(function(){
		//수정된 grid data확인
		var editItms = AUIGrid.getEditedRowItems("#grid_om0801M");
		if(editItms.length <= 0) {
			alert("수정된 데이터가 없습니다.");
			return;
		}

		if(!confirm("저장하시겠습니끼?"))
			return;
		//validation 사용자가 수정되었을 경우, 사용일도 입력되었는지??

		var data = {};
		data.saveMtlrIvtr = editItms;
		data.userId = '${session.userId}';

		var saver = fnAjaxAction2("om/updateOmMtlrIvtrOutLst.lims",JSON.stringify(data),'POST');
		if(saver > 0) {
			alert("저장되었습니다.");
			AUIGrid.resetUpdatedItems("#grid_om0801M", 'all');
			var delId = [];
			for(var i in editItms) {
				delId.push(editItms[i]._$uid);
			}
			AUIGrid.removeRowByRowId("#grid_om0801M", delId);
		}
		//바코드에 포커스
		$('#mtlrseqCd').focus();
	});
	//바코드 change 이벤트
	$('input#mtlrseqCd').bind("change keyup input", function(){
		var value = $(this).val();
		if(value.length == 13) {
			//alert(value);
			fnOm0801Msearch({mtlrseqCd:value}, 2);
		} else if(value.length > 13) {
			$(this).val(value.substr(0,13));
		}
	});
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>사용관리</h6>
		<div class="tbBtnBox">
			<button type="button" id="om0801Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="om0801Mbtn02" class="tbBtn">저장</button>
		</div>
	</article>
	<form id="om0801MsearchForm" name="om0801MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>분류</th>
				<td>
					<select id="mtlrClCd" name="mtlrClCd" class="wd100p"></select>
				</td>
				<th>시약명</th>
				<td>
					<input type="text" id="prdtName" name="prdtName" class="wd100p"/>
				</td>
				<th>담당자</th>
				<td>
					<input type="text" id="mtlrChrgNm" name="mtlrChrgNm" class="wd50p"/>
				</td>
			</tr>
			<tr>
				<th>바코드</th>
				<td>
					<input type="text" id="mtlrseqCd" name="mtlrseqCd" class="wd100p"/>
				</td>
				<th>유통기한</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="stDt" name="stDt" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="edDt" name="edDt" /></div>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_om0801M" class="gridResize"></div>
</div>