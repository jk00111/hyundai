<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initEvent();

	//점검일자 조건 달력
	fnDatePickerImg("searchDate1");
	fnDatePickerImg("searchDate2");
	$('#searchDate1').val(fnGetToday(0,0));
	$('#searchDate2').val(fnGetToday(0,0));

	//최조조회
	$('#sm0601MBtn01').click();
});
function initGrid() {
	var columnLayout = [{
		dataField : "useId",
		headerText : "사용자ID",
		width : "10%",
		style : "tbLft"
	},{
		dataField : "useNm",
		headerText : "사용자",
		style : "tbLft",
		width : "13%"
	},{
		dataField : "useDate",
		headerText : "사용일자",
		width : "17%",
	},{
		dataField : "useMenuNm",
		headerText : "사용메뉴명",
		style : "tbLft"
	},{
		dataField : "useIp",
		headerText : "사용IP",
		width : "15%"
	},{
		dataField : "etc",
		headerText : "비고",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sm0601M")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sm0601M", columnLayout, auiGridProps);
}
function initEvent() {
	//조회
	$('#sm0601MBtn01').click(function(){
		fn_search_grid("sm/selectWpUseLog.hdwp", "sm0601Mform", "#grid_sm0601M");
	});
}
</script>
<div id="sm0601MDiv">
	<article class="subConStit">
	<h6>웹포탈사용로그</h6>
	<div class="tbBtnBox">
		<button id="sm0601MBtn01" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="sm0601Mform" name="sm0601Mform" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>사용일자</th>
			    <td colspan="7">
					 <div class="dateBox"><input type="text" id="searchDate1" name="searchDate1"/></div>
				     <span class="mgL5 mgR5"> ~ </span>
				     <div class="dateBox"><input type="text" id="searchDate2" name="searchDate2"/></div>

			    </td>
			</tr>
			<tr>
				<th>사용자아이디</th>
				<td>
					<input type="text" class="wd100p" name="useId" id="useId"/>
				</td>
				<th>사용자명</th>
				<td>
					<input type="text" class="wd100p" name="useNm" id="useNm"/>
				</td>
				<th>사용IP</th>
				<td>
					<input type="text" class="wd100p" name="useIp" id="useIp"/>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_sm0601M" class="mgT5 w100p gridResize"></div>
</div>