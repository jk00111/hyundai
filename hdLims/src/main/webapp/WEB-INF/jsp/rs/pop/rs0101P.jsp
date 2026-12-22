<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	$('#rs0101PsaveDiv').hide();
	initGrid();
	initBtn();

	//기본 검색되도록
	searchGridRs0101P('#grid_rs0101P');
});
function initGrid() {
	var columnLayout = [{
		dataField : "strinMstCd",
		headerText : "표준균주코드",
		visible : false
	},{
		dataField : "strinNm",
		headerText : "표준균주명",
		style : "tbLft"
	},{
		dataField : "strinAbrv",
		headerText : "표준균주약어",
		style : "tbLft",
		width : "25%"
	},{
		dataField : "delYn",
		headerText : "삭제여부",
		visible : false
	},{
		dataField : "useYn",
		headerText : "사용여부",
		width : "8%"
	},{
		dataField : "chngDate",
		headerText : "등록일",
		width : "15%"
	},{
		dataField : "chngId",
		headerText : "등록자아이디",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "등록자",
		width : "10%"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표준균주 목록이 없습니다."
	};
	AUIGrid.create("#grid_rs0101P", columnLayout, auiGridProps);
	//클릭
	AUIGrid.bind("#grid_rs0101P", "cellClick", function( event ) {
		var items = event.item; // 선택 아이템들

		if(items == null || items.length <= 0){
			return;
		}
		fn_form_bind("rs0101PsaveForm", items);
		$('#rs0101PsaveForm').find('#saveType').val('U');
		$('#rs0101PsaveDiv').show();
	});
	AUIGrid.bind("#grid_rs0101P", "cellDoubleClick", function( event ) {
		if(event.item.delYn == 'Y') {
			alert("사용하지 않는 표준균주입니다.");
			return;
		}
		var returnValue = {strinMstCd:event.item.strinMstCd,strinNm:event.item.strinNm,strinAbrv:event.item.strinAbrv};
		if(typeof getStrinReturnValue === 'function')
			getStrinReturnValue(returnValue);
		$('#pop03Btn').click();
	});
}
function fnSaveDivResetPop01 () {
	$('#rs0101PsaveForm').each(function(){
		this.reset();
	});
	//hidden값들
	$('#rs0101PsaveForm').find('#saveType').val("I");
	$('#rs0101PsaveForm').find('#strinMstCd').val("");
	$('#rs0101PsaveForm').find('#chngId').val("${session.userId}");
}
function initBtn () {
	//등록
	$('#rs0101Pbtn03').click(function(){
		//reset
		fnSaveDivResetPop01();
		$('#rs0101PsaveDiv').show();
	});
	//저장
	$('#rs0101Pbtn04').click(function(){
		if(formValidationCheck("rs0101PsaveForm"))
    		return;
		var data = $("#rs0101PsaveForm").serializeFormJSON();

		if(!confirm("저장하시겠습니까?"))
			return;

		var saveType = fnAjaxAction("rs/rs0101Psave.lims",data);
		if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			fnSaveDivResetPop01();
			$('#rs0101PsaveDiv').hide();
			//재검색
			$('#rs0101Pbtn01').click();
		}
	});
	//검색
	$('#rs0101Pbtn01').click(function(){
		searchGridRs0101P('#grid_rs0101P');
	});
	//선택
	$('#rs0101Pbtn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_rs0101P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {strinMstCd:selectedItems[0].item.strinMstCd,strinNm:selectedItems[0].item.strinNm,strinAbrv:selectedItems[0].item.strinAbrv};
			if(typeof getStrinReturnValue === 'function')
				getStrinReturnValue(returnValue);
			$('#pop03Btn').click();
		}
	});
}
function searchGridRs0101P (grid) {
	fn_search_grid("rs/selectRs0101Plist.lims", "rs0101Pform", grid);
}
</script>

<section class="popupWrap">
	<div class="popup popContent wd800 hei450">
		<div id="popContent">
			<article class="subConStit">
			<h6>표준균주 관리</h6>
			<div class="tbBtnBox">
				<button id="rs0101Pbtn01" class="tbBtn">조회</button>
				<button id="rs0101Pbtn02" class="tbBtn">선택</button>
				<button id="rs0101Pbtn03" class="tbBtn">등록</button>
				<input type="reset" id="pop03Btn" value="취소">
			</div>
			</article>
			<form id="rs0101Pform">
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th class="wd15p">표준균주명</th>
				    <td>
				    	<input type="text" id="strinNm" name="strinNm"></input>
				    </td>
				    <th class="wd15p">표준균주약어</th>
				    <td>
				    	<input type="text" id="strinAbrv" name="strinAbrv"></input>
				    </td>
				    <th class="wd15p">사용여부</th>
				    <td>
				    	<select id="delYn" name="delYn" class="wd80">
				    		<option value="">전체</option>
				    		<option value="N">사용</option>
				    		<option value="Y">미사용</option>
				    	</select>
				    </td>
				    </tr>
				</table>
			</form>
			<div id="grid_rs0101P" class="w100p gridResize"></div>
			<div id="rs0101PsaveDiv">
				<article class="subConStit">
				<h6>표준균주 등록</h6>
				<div class="tbBtnBox">
					<button id="rs0101Pbtn04" class="tbBtn">저장</button>
				</div>
				</article>
				<form id="rs0101PsaveForm">
					<input type="hidden" id="saveType" name="saveType" value="I"/>
					<table class="tb02 mgT5 mgB5">
						<tr>
							<th class="wd15p ensTh">표준균주명</th>
							<td colspan="3">
								<input type="hidden" id="strinMstCd" name="strinMstCd"></input>
								<input type="text" id="strinNm" name="strinNm" class="wd100p inputCheck"/>
							</td>
							<th class="wd15p ensTh">사용여부</th>
							<td>
								<select id="delYn" name="delYn" class="wd80">
						    		<option value="N">사용</option>
						    		<option value="Y">미사용</option>
						    	</select>
							</td>
						</tr>
						<tr>
							<th class="ensTh">표준균주약어</th>
							<td colspan="3">
								<input type="text" id="strinAbrv" name="strinAbrv" class="wd100p inputCheck"/>
							</td>
							<th class="ensTh">등록자</th>
							<td>
								<input type="hidden" id="chngId" name="chngId" class="inputCheck" value="${session.userId}"/>
								<input type="text" id="chngNm" name="chngNm" readonly="readonly" class="wd80 inputCheck" value="${session.userNm}"/>
							</td>
						</tr>
					</table>
				</form>
			</div>
		</div>
	</div>
</section>