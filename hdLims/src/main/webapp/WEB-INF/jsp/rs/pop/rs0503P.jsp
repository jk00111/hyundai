<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	//combo
	var cultCnterSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L12'});
	jsonComboForm("cultCnterSe", "ALL", null,"rs0503Pform", cultCnterSeLst);

	fnDateSetting();

	initGrid();
	initBtnEvent();

	//기본 검색되도록
	searchGridRs0503P('#grid_rs0503P');
});
function fnDateSetting() {
	fnDatePickerImg("cultDt1");
	fnDatePickerImg("cultDt2");
	$('#cultDt1').datepicker("option", "buttonImage", "../../../img/caleIcn.png");
	$('#cultDt2').datepicker("option", "buttonImage", "../../../img/caleIcn.png");
}
function initGrid () {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "strinMstCd",
		headerText : "표준균주코드",
		visible : false
	},{
		dataField : "strinNm",
		headerText : "표준균주명",
		width:"25%",
		style: "tbLft"
	},{
		dataField : "cultCnterSe",
		headerText : "도입(분리)처코드",
		visible : false
	},{
		dataField : "cultCnterNm",
		headerText : "도입(분리)처",
		width:"10%"
	},{
		dataField : "strinNo",
		headerText : "균주번호",
		width:"8%"
	},{
		dataField : "stdCd",
		headerText : "분양",
		width:"5%"
	},{
		dataField : "workCd",
		headerText : "보관",
		width:"5%"
	},{
		dataField : "pasgCd",
		headerText : "계대코드",
		visible : false
	},{
		dataField : "pasgNo",
		headerText : "작업",
		width:"5%"
	},{
		dataField : "strinNngNo",
		headerText : "관리번호",
		style: "tbLft"
	},{
		dataField : "cultDt",
		headerText : "도입(분리)일자",
		width:"12%"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"대조균주 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0503P", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0503P", "cellDoubleClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		var returnValue = {pasgCd:event.item.pasgCd,strinNngNo:event.item.strinNngNo};
		if(typeof getPasgReturnValue === 'function')
			getPasgReturnValue(returnValue);
		$('#rs0503Pbtn03').click();
	});
}
function searchGridRs0503P () {
	fn_search_grid("rs/selectRs0503Plist.lims", "rs0503Pform", "#grid_rs0503P");
}
function initBtnEvent () {
	$('#rs0503Pbtn02').click(function(){
		searchGridRs0503P();
	});
	//선택
	$('#rs0503Pbtn01').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_rs0503P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {pasgCd:selectedItems[0].item.pasgCd,strinNngNo:selectedItems[0].item.strinNngNo};
			if(typeof getPasgReturnValue === 'function')
				getPasgReturnValue(returnValue);
			$('#rs0503Pbtn03').click();
		}
	});
	$('#rs0503Pbtn03').click(function(){
		$('#popDialog').dialog( "close" );
	});
	//선택균주삭제버튼 추가 211126
	$('#rs0503Pbtn04').click(function(){
		var returnValue = {pasgCd:"",strinNngNo:""};
		if(typeof getPasgReturnValue === 'function')
			getPasgReturnValue(returnValue);
		$('#rs0503Pbtn03').click();
	});
}
</script>
<div class="popup2 popContent2">
	<div id="popContent2">
		<article class="subConStit">
		<h6>대조균주목록</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0503Pbtn01" class="tbBtn">선택</button>
			<button type="button" id="rs0503Pbtn02" class="tbBtn">조회</button>
			<button type="button" id="rs0503Pbtn04" class="tbBtn">선택균주삭제</button>
			<input type="reset" id="rs0503Pbtn03" value="취소">
		</div>
		</article>
		<form id="rs0503Pform">
			<!-- 계대불러올 기준날짜 -->
			<input type="hidden" id="veriDt" name="veriDt" value="${rs05VO.veriDt}"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd15p">표준균주명</th>
					<td>
						<input type="text" id="strinNm" name="strinNm" class="wd60p"/>
					</td>
					<th class="wd15p">관리번호</th>
					<td>
						<input type="text" id="strinNngNo" name="strinNngNo"/>
					</td>
				</tr>
				<tr>
					<th class="wd15p">도입(분리)처</th>
					<td>
						<select id="cultCnterSe" name="cultCnterSe" class="wd60p"></select>
					</td>
					<th class="wd15p">균주번호</th>
					<td>
						<input type="text" id="strinNo" name="strinNo"/>
					</td>
				</tr>
				<tr>
					<th class="wd15p">분양일자</th>
					<td colspan="3">
						<div class="dateBox"><input type="text" id="cultDt1" name="cultDt1" /></div>
						<span class="mgL5 mgR5"> ~ </span>
						<div class="dateBox"><input type="text" id="cultDt2" name="cultDt2" /></div>
					</td>
				</tr>
				<tr>
				</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_rs0503P" class="mgT5 w100p gridResize"></div>
		</form>
		※ 표준균주관리 지침서(HGF-TI-06) 개정에
		따라 문구 변경 적용(16.12.2 부 적용) : 보관 → 분양, 작업 → 보관, 계대 → 작업
	</div>
</div>