<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	$('#rs0501PsaveDiv').hide();

	initGrid();
	initBtn();

	//기본 검색되도록
	searchGridRs0501P('#grid_rs0501P');
});
function initGrid () {
	var columnLayout = [{
		dataField : "mdumCd",
		headerText : "배지코드",
		visible : false
	},{
		dataField : "mdumNm",
		headerText : "배지명",
		style : "tbLft"
	},{
		dataField : "mdumBrandNm",
		headerText : "브랜드명",
		style : "tbLft"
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
		noDataMessage:"배지 목록이 없습니다.",
	};
	AUIGrid.create("#grid_rs0501P", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0501P", "cellClick", function( event ) {
		var items = event.item; // 선택 아이템들

		if(items == null || items.length <= 0){
			return;
		}
		fn_form_bind("rs0501PsaveForm", items);
		$('#rs0501PsaveForm').find('#saveType').val('U');
		$('#rs0501PsaveDiv').show();
	});
	AUIGrid.bind("#grid_rs0501P", "cellDoubleClick", function( event ) {
		if(event.item.delYn == 'Y') {
			alert("삭제된 배지입니다.");
			return;
		}
		var returnValue = {mdumCd:event.item.mdumCd,mdumNm:event.item.mdumNm,mdumBrandNm:event.item.mdumBrandNm, delYn:event.item.delYn};
		if(typeof getMdumReturnValue === 'function')
			getMdumReturnValue(returnValue);
		$('#pop03Btn').click();
	});
}
function initBtn () {
	//검색
	$('#rs0501Pbtn01').click(function(){
		searchGridRs0501P('#grid_rs0501P');
	});
	//선택
	$('#rs0501Pbtn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_rs0501P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {mdumCd:selectedItems[0].item.mdumCd,mdumNm:selectedItems[0].item.mdumNm,mdumBrandNm:selectedItems[0].item.mdumBrandNm,delYn:selectedItems[0].item.delYn};
			if(typeof getMdumReturnValue === 'function')
				getMdumReturnValue(returnValue);
			$('#pop03Btn').click();
		}
	});
	//등록
	$('#rs0501Pbtn03').click(function(){
		//reset
		fnSaveDivReset();
		$('#rs0501PsaveDiv').show();
	});
	//저장
	$('#rs0501Pbtn04').click(function(){
		if(formValidationCheck("rs0501PsaveForm"))
    		return;
		var data = $("#rs0501PsaveForm").serializeFormJSON();

		if(!confirm("저장하시겠습니까?"))
			return;

		var saveType = fnAjaxAction("rs/rs0501Psave.lims",data);
		if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			fnSaveDivReset();
			$('#rs0501PsaveDiv').hide();
			//재검색
			$('#rs0501Pbtn01').click();
		}
	});
}
function fnSaveDivReset () {
	$('#rs0501PsaveForm').each(function(){
		this.reset();
	});
	//hidden값들
	$('#rs0501PsaveForm').find('#saveType').val("I");
	$('#rs0501PsaveForm').find('#mdumCd').val("");
	$('#rs0501PsaveForm').find('#userId').val("${session.userId}");
}
function searchGridRs0501P (grid) {
	fn_search_grid("rs/selectRs0501Plist.lims", "rs0501Pform", grid);
}
</script>

<section class="popupWrap">
	<div class="popup popContent wd800 hei420">
		<div id="popContent">
			<article class="subConStit">
			<h6>배지 관리</h6>
			<div class="tbBtnBox">
				<button id="rs0501Pbtn01" class="tbBtn">조회</button>
				<button id="rs0501Pbtn02" class="tbBtn">선택</button>
				<button id="rs0501Pbtn03" class="tbBtn">등록</button>
				<input type="reset" id="pop03Btn" value="취소">
			</div>
			</article>
			<form id="rs0501Pform">
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th class="wd15p">배지명</th>
				    <td>
				    	<input type="text" id="mdumNm" name="mdumNm" class="wd100p"></input>
				    </td>
				    <th class="wd15p">브랜드</th>
				    <td>
				    	<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd100p"></input>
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
			<div id="grid_rs0501P" class="w100p gridResize"></div>
			<div id="rs0501PsaveDiv">
				<article class="subConStit">
				<h6>표준균주 등록</h6>
				<div class="tbBtnBox">
					<button id="rs0501Pbtn04" class="tbBtn">저장</button>
				</div>
				</article>
				<form id="rs0501PsaveForm">
					<input type="hidden" id="saveType" name="saveType" value="I"/>
					<input type="hidden" id="userId" name="userId" value="${session.userId}"/>
					<table class="tb02 mgT5 mgB5">
						<tr>
							<th class="wd15p ensTh">배지명</th>
							<td>
								<input type="hidden" id="mdumCd" name="mdumCd"></input>
								<input type="text" id="mdumNm" name="mdumNm" class="wd100p inputCheck"/>
							</td>
							<th class="wd15p ensTh">브랜드</th>
						    <td>
						    	<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd100p inputCheck"></input>
						    </td>
							<th class="wd15p ensTh">사용여부</th>
							<td>
								<select id="delYn" name="delYn" class="wd80">
						    		<option value="N">사용</option>
						    		<option value="Y">미사용</option>
						    	</select>
							</td>
						</tr>
					</table>
				</form>
			</div>
		</div>
	</div>
</section>