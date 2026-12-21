<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	fnOrdrYrCombo("rs0401MrightForm");
	//해당 월 셋팅
	fnOrdrMonthCombo();

	initGridL();
	initGridR();
	initBtn();

	//기본 조회
	$('#rs0401Mbtn01').click();
});
function fnOrdrMonthCombo(){
	var d = new Date();
	var mt = (d.getMonth()+1);
	$('#month').val(mt); //option:selected
}
/*
 * 구매년도 콤보
 */
function fnOrdrYrCombo(formId) {
	var d = new Date();
	var year = d.getFullYear();
	var ordrYrLst = fnComboLst(year);
	jsonComboForm("year", year, "NON", formId, ordrYrLst);
}
//구매년도 콤보
function fnComboLst(year) {
	var lst = [];
	for(var i=year-10; i<=year+10; i++) {
		var data = {};
		data.code = i;
		data.codeName = i;
		lst.push(data);
	}
 	return lst;
}
function initGridR () {
	var columnLayout = [{
		dataField : "sun",
		headerText : "일",
	},{
		dataField : "mon",
		headerText : "월",
	},{
		dataField : "tue",
		headerText : "화",
	},{
		dataField : "wed",
		headerText : "수",
	},{
		dataField : "thu",
		headerText : "목",
	},{
		dataField : "fri",
		headerText : "금",
	},{
		dataField : "sat",
		headerText : "토",
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : false,
		showRowNumColumn : false,
		noDataMessage:"계대일정이 없습니다.",
		height:gridHeight("grid_rs0401Mright")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0401Mright", columnLayout, auiGridProps);
}
function initGridL () {
	var columnLayout = [{
		dataField : "strinNo",
		headerText : "균주번호",
		width: "30%"
	},{
		dataField : "strinMstCd",
		headerText : "표준균주코드",
		visible : false
	},{
		dataField : "pcouCd",
		headerText : "분양코드",
		visible : false
	},{
		dataField : "strinNm",
		headerText : "표준균주명",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"균주 목록이 없습니다.",
		height:gridHeight("grid_rs0401Mleft")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0401Mleft", columnLayout, auiGridProps);
	AUIGrid.bind("#grid_rs0401Mleft", "cellClick", function(event) {
		AUIGrid.setGridData("#grid_rs0401Mright", []);
		var items = event.item;
		if(items.length <= 0 || items.length > 0)
			return;
		fnSearchRightGrid(items);
	});
}
function fnSearchRightGrid(items) {
	var param = $('#rs0401MrightForm').serializeFormJSON();
	param.strinMstCd = items.strinMstCd;
	param.pcouCd = items.pcouCd;
	fn_search_grid_data("rs/selectRs0401MRightLst.lims", "#grid_rs0401Mright", param);
}
function initBtn() {
	//균주목록 조회
	$('#rs0401Mbtn01').click(function(){
		fn_search_grid("rs/selectRs0401MleftLst.lims", "rs0401MleftForm", "#grid_rs0401Mleft");
	});
	//계대일정 조회
	$('#rs0401Mbtn02').click(function(){
		//수정.... 바꿔줄것!!
		var items = AUIGrid.getSelectedItems("#grid_rs0401Mleft");
		if(items.length <= 0 || items.length > 1) {
			alert("균주를 선택해주세요.");
			AUIGrid.setGridData("#grid_rs0401Mright", []);
		} else
			fnSearchRightGrid(items[0].item);
	});
}
</script>
<div id="rs0401Mdiv">
	<div id="leftRs0401M" class="wd40p" style="float: left">
		<form id="rs0401MleftForm" name="rs0401MleftForm" onsubmit="return false;">
			<article class="subConStit">
				<div style="float: left; width: 50%">
					<h6>균주목록</h6>
				</div>
				<div style="float: left; width: 50%" align="right">
					<button id="rs0401Mbtn01" class="tbBtn">조회</button>
				</div>
			</article>
			<table class="tb02 mgT20 mgB10">
				<tr>
			    <td>
			    	<select id="searchObj" name="searchObj" class="wd30p">
			    		<option value="strinNo">균주번호</option>
			    		<option value="strinNm">표준균주명</option>
			    	</select>
			    	<input type="text" id="searchObjNm" name="searchObjNm" class="wd60p"/>
			    </td>
			  	</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_rs0401Mleft" class="mgT10 w100p gridResize"></div>
		</form>
	</div>
	<div id="rightRs0401M" class="wd58p" style="float: left; margin-left: 2%">
		<form id="rs0401MrightForm" name="rs0401MrightForm" onsubmit="return false;">
			<article class="subConStit">
				<div style="float: left; width: 50%">
					<h6>계대일정</h6>
				</div>
				<div style="float: left; width: 50%" align="right">
					<button id="rs0401Mbtn02" class="tbBtn">조회</button>
				</div>
			</article>
			<table class="tb02 mgT20 mgB10">
				<tr>
			    <td>
			    	<select id="year" name="year" class="wd12p"></select>
			    	년도&nbsp;
			    	<select id="month" name="month" class="wd10p">
						<c:forEach begin="1" end="12" varStatus="sc">
							<option value="${sc.count}">${sc.count}</option>
						</c:forEach>
					</select>
			    	월
			    </td>
			  	</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_rs0401Mright" class="mgT10 w100p gridResize"></div>
		</form>
	</div>
</div>