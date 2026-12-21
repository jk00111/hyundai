<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	fnDateSetting();

	//콤보 보관방법 L24
	var cstdMthSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L24'});
	jsonComboForm("cstdMthSe", "ALL", null,"rs0504Pform", cstdMthSeLst);

	initGrid(cstdMthSeLst);
	initBtnEvent();

	//기본 검색
	$('#rs0504Pbtn02').click();
});
function fnDateSetting() {
	var strDt = "${rs05VO.veriDt}";
	fnDatePickerImg("makeDt3");
	fnDatePickerImg("makeDt4");
	if(strDt === '' || strDt === undefined) {
		const today = new Date();
		strDt = today.getFullYear()
				+ '-'
				+ String('0' + (today.getMonth() + 1)).slice(-2)
				+ '-'
		        + String('0' + today.getDate()).slice(-2);
	}
	$('#makeDt3').val(fnDayAdd(strDt, -30));
	$('#makeDt4').val(strDt);
	//alert("${rs05VO.veriDt}");
}
function initGrid (cstdMthSeLst) {
	var columnLayout = [{
		dataField : "makeDt",
		headerText : "제조일자",
		visible : false
	},{
		dataField : "mdumCd",
		headerText : "배지코드",
		visible : false
	},{
		dataField : "mdumNm",
		headerText : "배지명",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "delYn",
		headerText : "삭제여부",
		width : "9%"
	},{
		dataField : "mdumBrandNm",
		headerText : "브랜드",
		style : "tbLft",
		width : "20%"
	},{
		dataField : "lotNo",
		headerText : "LOT번호",
		style : "tbLft",
		width : "20%"
	},{
		dataField : "makeQy",
		headerText : "제조량",
		width : "10%"
	},{
		dataField : "makeLotNo",
		headerText : "제조LOT NO.",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "makeId",
		headerText : "제조자아이디",
		visible : false
	},{
		dataField : "makeNm",
		headerText : "제조자",
		style : "tbLft",
		width : "12%"
	},{
		dataField : "cmplDt",
		headerText : "검증일",
		width : "12%"
	},{
		dataField : "cstdMthSe",
		headerText : "보관방법",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(cstdMthSeLst, value)
		}
	},{
		dataField : "skilId",
		headerText : "기술책임자아이디",
		visible : false
	},{
		dataField : "skilNm",
		headerText : "기술책임자",
		width : "10%"
	},{
		dataField : "skilCnfmDate",
		headerText : "확인일자",
		width : "12%"
	},{
		dataField : "chngId",
		headerText : "등록자아이디",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "등록자",
		width : "10%"
	},{
		dataField : "chngDate",
		headerText : "등록일",
		width : "12%"
	},{
		dataField : "etc",
		headerText : "비고",
		visible : false
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"배지 목록이 없습니다."
		//height:gridHeight("grid_rs0101M")
	};
	AUIGrid.create("#grid_rs0504P", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_rs0504P", "cellDoubleClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		var returnValue = {mdumMakeIdx:event.item.mdumMakeIdx
						  ,mdumCd:event.item.mdumCd
						  ,mdumNm:event.item.mdumNm
						  ,makeDt:event.item.makeDt
						  ,rowIndex:"${rs05VO.rowIndex}"};
		if(typeof getMdumMakeValue === 'function')
			getMdumMakeValue(returnValue);
		$('#rs0504Pbtn03').click();
	});

	//엔터조회 이벤트
	fn_Enter_Search("rs0504Pform", "rs0504Pbtn02");

}
function initBtnEvent () {
	//검색
	$('#rs0504Pbtn02').click(function(){
		fn_search_grid("rs/selectRs0501Mlist.lims", "rs0504Pform", "#grid_rs0504P");
	});
	//선택
	$('#rs0504Pbtn01').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_rs0504P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {mdumMakeIdx:selectedItems[0].item.mdumMakeIdx
							  ,mdumCd:selectedItems[0].item.mdumCd
							  ,mdumNm:selectedItems[0].item.mdumNm
							  ,makeDt:selectedItems[0].item.makeDt
							  ,rowIndex:"${rs05VO.rowIndex}"};
			if(typeof getMdumMakeValue === 'function')
				getMdumMakeValue(returnValue);
			$('#rs0504Pbtn03').click();
		}
	});
	$('#rs0504Pbtn03').click(function() {
		$('#popDialog').dialog( "close" );
	});
	$("#rs0504Pbtn04").click(function(){
		var returnValue = {mdumMakeIdx:""
						  ,mdumCd:""
						  ,mdumNm:""
						  ,makeDt:""
						  ,rowIndex:"${rs05VO.rowIndex}"};
		if(typeof getMdumMakeValue === 'function')
			getMdumMakeValue(returnValue);
		$('#rs0504Pbtn03').click();
	});
}
</script>
<div class="popup2 popContent2">
	<div id="popContent2">
		<article class="subConStit">
		<h6>배지제조목록</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0504Pbtn02" class="tbBtn">조회</button>
			<button type="button" id="rs0504Pbtn01" class="tbBtn">선택</button>
			<button type="button" id="rs0504Pbtn04" class="tbBtn">선택배지삭제</button>
			<input type="reset" id="rs0504Pbtn03" value="취소">
		</div>
		</article>
		<form id="rs0504Pform" name="rs0504Pform">
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd15p">제조일자</th>
					<td>
						<div class="dateBox"><input type="text" id="makeDt3" name="makeDt1" /></div>
						<span class="mgL5 mgR5"> ~ </span>
						<div class="dateBox"><input type="text" id="makeDt4" name="makeDt2" /></div>
					</td>
					<th class="wd15p">보관방법</th>
					<td>
						<select id="cstdMthSe" name="cstdMthSe" class="wd80p"></select>
					</td>
				</tr>
				<tr>
					<th>배지명</th>
					<td>
						<input type="text" id="mdumNm" name="mdumNm" class="wd80p"/>
					</td>
					<th class="wd15p">브랜드명</th>
					<td>
						<input type="text" id="mdumBrandNm" name="mdumBrandNm" class="wd80p"/>
					</td>
				</tr>
				<tr>
					<th>LOT번호</th>
					<td>
						<input type="text" id="lotNo" name="lotNo" class="wd80p"/>
					</td>
					<th class="wd15p">사용여부</th>
					<td>
						<select id="delYn" name="delYn" class="wd80p">
							<option value="">전체</option>
							<option value="N">사용</option>
							<option value="Y">사용안함</option>
						</select>
					</td>
				</tr>
			</table>
			<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
			<div id="grid_rs0504P" class="mgT5 w100p gridResize"></div>
		</form>
	</div>
</div>