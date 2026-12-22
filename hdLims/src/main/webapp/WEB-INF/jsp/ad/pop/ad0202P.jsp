<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	initAd0202PGrid();
	init2Ad0202PGrid();
	fnSearchAd0202P();

	setTimeout(gridResize, 300);
});
function init2Ad0202PGrid () {
	var columnLayout = [{
		  dataField : "reqNo",         	headerText : "의뢰번호" , visible : false},
        { dataField : "smpNo",         	headerText : "시료번호", width : 100},
        { dataField : "brandNm",        headerText : "브랜드" , style : "tbLft", width:"10%"},
        { dataField : "itmSeq",         headerText : "항목순번", width:"8%", visible : false} ,
        { dataField : "prdlstCd",       headerText : "시료유형코드" , visible : false},
        { dataField : "prdLstNm",       headerText : "시료유형명" , style : "tbLft", visible : false},
		{ dataField : "smpNm",         	headerText : "시료명" , style : "tbLft"},
		{ dataField : "fileNm",        	headerText : "파일명" , style : "tbLft"},
		{ dataField : "fileIdDtl",      headerText : "첨부파일", width:"10%",
			editable : false,
			labelFunction : fileLabel,
			renderer : {
				type : "IconRenderer",
				iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
				iconHeight : 16,
				iconPosition : "aisleRight",
				iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
					"default" : fileIcon // default
				},
				onclick : function(rowIndex, columnIndex, value, item) {
					if(fnIsEmpty(item.fileIdDtl) || item.fileIdDtl == '0') {
						alert('등록된 첨부파일이 없습니다.');
						return;
					}
					dialogOpen('/cm/cm0304P.lims', {fileId:item.fileIdDtl, fileSe:"AD02"}, "subWrap", 500, 380);
				}
			}
		},
		{ dataField : "etc",      headerText : "비고", style : "tbLft"
		}];
		AUIGrid.create("#grid2_ad0202P", columnLayout, { //시료 그리드
	    	selectionMode : "multipleCells",
	    	triggerSelectionChangeOnCell:true,
			noDataMessage:"시료 목록이 없습니다."
	    });
}
function initAd0202PGrid () {
	var columnLayout = [
		{ dataField : "reqNo",	headerText : "의뢰번호" , visible : false} ,
		{ dataField : "itmCd",  headerText : "시험항목코드" , visible : false} ,
		{ dataField : "itmNm",  headerText : "시험항목", style : "tbLft"} , //시험항목명
		{ dataField : "labCd",  headerText : "연구소부서" , visible : false}
	];
	var auiGridProps = {
		selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	editable:false, //수정여부
		showRowCheckColumn : false,// 체크박스 표시 설정
		noDataMessage:"조회 목록이 없습니다."
	}
	AUIGrid.create("#grid_ad0202P", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_ad0202P", "cellClick", function(event) {
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fnSearch2Ad0202P({reqNo:items.reqNo, itmCd:items.itmCd});
	});
}
function fnSearchAd0202P() {
	var grid1 = "#grid_ad0202P";
	var data = {reqNo:"${ad01VO.reqNo}", searchType:"${searchType}"};
	var gData = fn_search_grid_add("ad/selectListInputItmGrpAd.lims", grid1, data);

	AUIGrid.setGridData(grid1, gData);

	if(!fnIsEmpty("${ad01VO.itmCd}")) {
		var rows = AUIGrid.getRowIndexesByValue(grid1, "itmCd", ["${ad01VO.itmCd}"]);
		if(rows.length > 0)
			AUIGrid.setSelectionByIndex(grid1, rows[0], 2);
		else
			AUIGrid.setSelectionByIndex(grid1, 0, 2);
	}
	var selectedItems = AUIGrid.getSelectedItems(grid1);
	if(selectedItems.length <= 0)
		fnSearch2Ad0202P("");
	else
		fnSearch2Ad0202P({reqNo:selectedItems[0].item.reqNo, itmCd:selectedItems[0].item.itmCd});
}
function fnSearch2Ad0202P (data) {
	data.searchType="${searchType}";
	fn_search_grid_data("ad/selectItmSmpLst.lims", "#grid2_ad0202P", data);
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd90p hei700" id="popContent">
		<article class="subConStit">
		<h6>분석일지 확인</h6>
		<div class="tbBtnBox">
			<input type="reset" id="pop03Btn" value="닫기">
		</div>
		</article>

		<section class="subConArea mgT5">
			<div class="conLine hT gridResize" style="margin-right: 1%">
				<article class="subConStit">
	            	<h6>항목 목록</h6>
	            </article>
	            <div id="grid_ad0202P" class="gridResize hei550"></div>
			</div>
			<div class="conLine conLineBoxWdR2">
				<article class="subConStit">
	            	<h6>시료 목록</h6>
	            </article>
	            <div id="grid2_ad0202P" class="gridResize hei550"></div>
			</div>
		</section>
	</div>
</section>