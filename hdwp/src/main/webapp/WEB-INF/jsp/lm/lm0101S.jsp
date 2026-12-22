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
	//의뢰일자, 검토일자 셋팅
	fnDatePickerImg("searchReqDt1");
	fnDatePickerImg("searchReqDt2");
	fnDatePickerImg("searchExmntDt1");
	fnDatePickerImg("searchExmntDt2");
	datePickerDisabled(true, 'searchReqDt');
	datePickerDisabled(true, 'searchExmntDt');

	//의뢰일자, 검토일자 체크박스 체인지 이벤트
	searchCkeckEvent('#reqDtCk', 'searchReqDt');
	searchCkeckEvent('#exmntDtCk', 'searchExmntDt');

	//구분 콤보셋팅
	var reqSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P25"});
	jsonComboForm("reqSe", "${lm01VO.reqSe}", "ALLNAME","lm0101SseachForm", reqSeLst);
	//판정
	var jdgSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P24"});
	jsonComboForm("jdgSe", "${lm01VO.jdgSe}", "ALLNAME","lm0101SseachForm", jdgSeLst);
	//진행사항
	var reqStateLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P17"});
	jsonComboForm("reqState", "${lm01VO.jdgSe}", "ALLNAME","lm0101SseachForm", reqStateLst);

	//grid setting
	initGridLm0101S();
	initBtnEvent();

	//삭제버튼 권한 - 연구소
	if('${session.labSeYn}' != 'Y')
		$('#lm0101SBtn02').hide();

	//기본 자동 조회
	$('#lm0101SBtn01').click();
});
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
function initGridLm0101S () {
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
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height:(gridHeight("grid_lm0101S"))
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_lm0101S", columnLayout, auiGridProps);
	//더블클릭 이벤트
	AUIGrid.bind("#grid_lm0101S", "cellDoubleClick", function( event ) {
		//연구소 사람들 한정과 진행상태 완료 한정
// 		if('${session.labSeYn}' != 'Y' && '${session.roleNo}' != '20') {
// 			if('${session.userId}' != event.item.reqUserId) {
// 				alert("상세보기 권한이 없습니다.");
// 				return;
// 			}
// 		}
		var lm01VO = event.item;
		lm01VO.saveType = 'detail';
		lm01VO.userId = '${session.userId}';
		fnViewPage('lm/lm0101A.hdwp', 'lm0101SDiv', lm01VO);
	});
}
function initBtnEvent() {
	//조회
	$('#lm0101SBtn01').click(function(){
		fn_search_grid("lm/selectLmLabelReqList.hdwp", "lm0101SseachForm", "#grid_lm0101S");
		$("#lm0101SseachForm").find("#countAlertYn").val('');// 메인화면 카운트알람 여부 초기화
	});
	//삭제
	$('#lm0101SBtn02').click(function(){
		//선택된 그리드 가져오기
		var selectedItems = AUIGrid.getSelectedItems("#grid_lm0101S");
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
			AUIGrid.removeRow("#grid_lm0101S", "selectedIndex");
		}
	});

	//EXCEL
	$("#lm0101SBtn03").click(function(){
		AUIGrid.setProperty("#grid_lm0101S", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_lm0101S", false, {});
	});

}
</script>
<div id="lm0101SDiv">
	<article class="subConStit">
	<h6>표시사항검토현황</h6>

	<div class="tbBtnBox">
		<button id="lm0101SBtn01" class="tbBtn">조회</button>
		<button type="submit" id="lm0101SBtn02" class="tbBtn">삭제</button>
		<button type="button" id="lm0101SBtn03" class="tbBtn">엑셀</button>
	</div>
	</article>
	<form id="lm0101SseachForm">
		<input type="hidden" id="countAlertYn" name="countAlertYn" value="${lm01VO.countAlertYn}"/>
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">구분</th>
		    	<td>
		    	<select id="reqSe" name="reqSe" class="wd80p"></select>
		    	</td>
		    	<th class="wd10p">의뢰일자</th>
		    	<td>
		    	<input type="checkbox" id="reqDtCk" name="reqDtCk"/>
		    	<div class="dateBox wd120"><input type="text" id="searchReqDt1" name="searchReqDt1" class="wd90"/></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox wd120"><input type="text" id="searchReqDt2" name="searchReqDt2" class="wd90"/></div>
		    	</td>
		    	<th class="wd10p">결과</th>
		    	<td>
		    		<select id="jdgSe" name="jdgSe" class="wd90p"></select>
		    	</td>
	    	</tr>
	    	<tr>
	    		<th class="wd10p">검토구분</th>
	    		<td>
    				<input type="radio" id="reviewAll" name="reviewYn"  value="" checked>전체
		    		<input type="radio" id="reviewY" name="reviewYn"  value="Y">신규
		    		<input type="radio" id="reviewN" name="reviewYn"  value="N">재검토
	    		</td>
	    		<th class="wd10p">조회</th>
	    		<td>
	    		<select id="selected" name="selected" class="wd25p">
	    			<option value="produtNm">제품명</option>
	    			<option value="entpNm">업체명(부서)</option>
	    			<option value="reqUserNm">의뢰자</option>
	    			<option value="exmntUserNm">검토자</option>
	    			<option value="">유형명</option> <!-- reqPrdLstNm -->
	    		</select>
	    		<input type="text" id="selectedVal" name="selectedVal" class="wd60p"/>
	    		</td>
		    	<th class="wd10p">진행상태</th>
	    		<td>
	    			<select id="reqState" name="reqState" class="wd90p"></select>
	    		</td>
	    	</tr>
		</table>
	</form>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_lm0101S" class="w100p gridResize"></div>
</div>