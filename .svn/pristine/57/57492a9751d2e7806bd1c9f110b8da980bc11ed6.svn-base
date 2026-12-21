<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	fnDatePickerImg("chngDate");
	fnDatePickerImg("chngDate2");
	$('#chngDate').val(fnGetToday(1,0));
	$('#chngDate2').val(fnGetToday(0,0));

	$('#sm1201Btn').click();
});

function initGrid(){
	var columnLayout = [
	                    { dataField : "auditIdx",     headerText : "순번", visible : false},
	                    { dataField : "chngCud",     headerText : "변경구분CUD", visible : false},
	                    { dataField : "chngCls",     headerText : "변경클래스", visible : false},
	                    { dataField : "chngTx",     headerText : "구분명",style:"tbLft"},
	                    { dataField : "etc",     headerText : "비고"},
	                    { dataField : "chngId",     headerText : "변경자ID", width : 90},
	                    { dataField : "chngIp",     headerText : "변경IP", width : 100},
	                    { dataField : "chngDate",     headerText : "변경일자", width : 110},
	                    { dataField : "chngCn",     headerText : "변경내용", width : 80},
	                    { dataField : "keyValues",     headerText : "변경키", visible : false}
	                   ];

	AUIGrid.create("#grid_wrap", columnLayout, {
    	selectionMode : "multipleRows",
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}

function btnEvent(){
	//조회
	$('#sm1201Btn').click(function() {
		fn_search_grid("/sm/selectListAudittrail.lims","searchForm", "#grid_wrap");
	});
}

</script>
	<article class="subConStit">
	<h6>AUDITTRAIL</h6>
	<div class="tbBtnBox">
		<button id="sm1201Btn" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="searchForm" name="searchForm" onsubmit="return false;">
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th>변경자ID</th>
					<td>
						<input type="text" id="chngId" name="chngId" >
					</td>
					<th>구분명</th>
					<td>
						<input type="text" id="chngTx" name="chngTx" >
					</td>
					<th class="wd10p">변경일자</th>
					<td>
						<div class="dateBox dateBox1"><input type="text" id="chngDate" name="chngDate" /></div>
					    <span class="mgL5 mgR5"> ~ </span>
					    <div class="dateBox dateBox2"><input type="text" id="chngDate2" name="chngDate2" /></div>
					</td>
				</tr>
			</table>
		</form>

	<div id="grid_wrap" class="gridResize wd100P"></div>

