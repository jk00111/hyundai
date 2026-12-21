<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {

	var data = {"list":[{"preCode":"L26"},{"preCode":"L27"},{"preCode":"L28"},
	   	                {"preCode":"L34"},{"preCode":"L29"},{"preCode":"L25"}
		                ]
	           };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	initGrid(codeList);
    btnEvent();

    searchGrid("#grid_wrap");

});

// 그리드 초기세팅
function initGrid(codeList){
	var gridId = "#grid_wrap";

	var col = [
			    { dataField : "rowId", headerText : "rowId", visible : false },
			    { dataField : "prdlstCd", headerText : "유형코드", visible : false},
				{ dataField : "korNm", headerText : "유형명", style : "tbLft"}
	          ];

	var mimmSeLst   = getCodeList(codeList, "L26"); //하한구분
	var mxmmSeLst	= getCodeList(codeList, "L27"); //상한구분
	var choicLst    = getCodeList(codeList, "L28"); //적합/부적합구분
	var intmLst     = getCodeList(codeList, "L34"); //장비
	var unitLst     = getCodeList(codeList, "L29"); //단위
	var jdgFomLst   = getCodeList(codeList, "L25"); //결과유형

	mimmSeLst.unshift({code:"",codeName:" "}); //하한구분 null 선택 추가
	mxmmSeLst.unshift({code:"",codeName:" "}); //상한구분 null 선택 추가
	choicLst.unshift({code:"",codeName:" "});	 //적합/부적합구분
	unitLst.unshift({code:"",codeName:" "});	 //단위

	var col2 = [
				{ dataField : "prdlstCd",      headerText : "품목코드", 		visible : false} ,
	            { dataField : "kdSpecSeq",     headerText : "자사기준일련번호", 	visible : false} ,
	            { dataField : "testitmCd",     headerText : "시험항목코드", 	visible : false} ,
	            { dataField : "itmGrpSeq",     headerText : "아이템그룹번호", 	visible : false} ,
	            { dataField : "itmOrder",      headerText : "항목정렬순서", 	visible : false} ,
	            { dataField : "repsItmCd",     headerText : "대표시험항목코드", 	visible : false} ,
	            { dataField : "repsItmNm",     headerText : "항목명", 		editable : false} ,
	            { dataField : "itmNm",         headerText : "세부항목", 		editable : false} ,
	            { dataField : "dtlItmYn",      headerText : "상세시험험항목YN_N없음", visible : false} ,
	            { dataField : "piamKorNm",     headerText : "단서조항명"} ,
	            { dataField : "specVal",       headerText : "기준규격"} ,
	            { dataField : "specValSumup",  headerText : "기준규격요약"} ,
	            { dataField : "jdgFomCd",      headerText : "결과유형",
	              labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				  		return gridComboLabel(jdgFomLst, value);
				  },
				  editRenderer : ddlLstRenderer(jdgFomLst)
	            } , //판정형식L25
	            { dataField : "choicFit",      headerText : "기준적합값",
	              labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			         	return gridComboLabel(choicLst, value);
			      },
			      editRenderer : ddlLstRenderer(choicLst)
	            } , //선택형적합L28
	            { dataField : "choicImpropt",  headerText : "기준부적합", width:100,
	            	labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			        	return gridComboLabel(choicLst, value);
			   	 	},
			    	editRenderer : ddlLstRenderer(choicLst)
	            } , //선택형부적합L28
	            { dataField : "mcrn2n",        headerText : "n(검사시료수)" , dataType : "numeric", editRenderer : numberRenderer} ,
				{ dataField : "mcrn2m",        headerText : "m(허용기준)",
					 editRenderer : {
						type : "InputEditRenderer",
					 }
				} ,
				{ dataField : "mcrn2c",        headerText : "c(최대허용시료수)" , dataType : "numeric", width:90, editRenderer : numberRenderer} ,
				{ dataField : "mcrn3m",        headerText : "M(최대허용한계치)" , dataType : "numeric", width:90,
				  editRenderer : demicalRenderer
				} ,
				{ dataField : "mimmVal",       headerText : "기준하한", dataType : "numeric",
					 editRenderer : demicalRenderer
				} , //하한값
				{ dataField : "mimmSe",        headerText : "하한구분",
					labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
						return gridComboLabel(mimmSeLst, value);
				    },
				    editRenderer : ddlLstRenderer(mimmSeLst)
				} , //하한구분L26
				{ dataField : "mxmmVal",       headerText : "기준상한",
					 editRenderer : demicalRenderer
				} , //상한값
				{ dataField : "mxmmSe",        headerText : "상한구분",
					labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				         	return gridComboLabel(mxmmSeLst, value);
				    },
				    editRenderer : ddlLstRenderer(mxmmSeLst)
				} , //상한구분L27
	            { dataField : "valdManli",     headerText : "유효자리", dataType : "numeric", dataType : "numeric", editRenderer : numberRenderer} ,
				{ dataField : "unitCd",        headerText : "단위",
					  labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
					  		return gridComboLabel(unitLst, value);
					  },
					  editRenderer : ddlLstRenderer(unitLst)
				}
	           ];

	 // 실제로 #grid_wrap 에 그리드 생성
  	AUIGrid.create(gridId, col, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		showRowNumColumn: false,
		rowIdField : "rowId",
		displayTreeOpen : false,
		treeColumnIndex : 2,
		flat2tree : true, // 일반 데이터를 트리로 표현할지 여부(treeIdField, treeIdRefField 설정 필수)
		treeIdField : "prdlstCd",// 트리의 고유 필드명
		softRemoveRowMode : false,
		treeIdRefField : "hrnkPrdlstCd",// 계층 구조에서 내 부모 행의 treeIdField 참고 필드명
		height:gridHeight("grid_wrap")
    });

    AUIGrid.create("#grid_wrap02", col2, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	softRemoveRowMode:false,
		showRowCheckColumn : true,// 체크박스 표시 설정
		enableSorting:false, //정렬 가능 여부
    	noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		editable : true,
		headerHeight: 34,
		height:gridHeight("grid_wrap") + 35
    });

    AUIGrid.bind(gridId, "cellClick", function(event) {

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fn_search_grid_data("/sl/selectListKdSpec.lims", '#grid_wrap02', {prdlstCd:items.prdlstCd});
	});
}

function btnEvent(){
	var gridId = "#grid_wrap";
	var grid02Id = "#grid_wrap02";
	var itemPop = new LayerPop('popDiv', '/cm13/cm1301P.lims');

    //추가
    $('#sl02MBtn01').click(function() {
    	var selectedItems = AUIGrid.getSelectedItems(gridId);
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 자사유형을 선택해주세요.');
		}else{
			itemPop.open();
		}
    });

    //삭제
    $('#sl02MBtn02').click(function() {
    	var repsItmChkList = [];
		var chkItmGrid = _(AUIGrid.getCheckedRowItems(grid02Id)).pluck('item').map(function(value){
			if(value.dtlItmYn == 'Y'){
				repsItmChkList.push({prdlstCd:value.prdlstCd, kdSpecSeq:value.kdSpecSeq, itmGrpSeq:value.itmGrpSeq});
			}
			return {prdlstCd:value.prdlstCd, kdSpecSeq:value.kdSpecSeq, itmGrpSeq:value.itmGrpSeq};
		});


    	if(chkItmGrid.length == 0){
    		alert('선택된 자사기준 시험항목이 없습니다.');
    	}else{

    		var tmpLst = [];
			for(var idx in repsItmChkList){
				tmpLst = tmpLst.concat(_(AUIGrid.getGridData(grid02Id)).filter(function(value){
					return !fnIsEmpty(value.itmGrpSeq) && repsItmChkList[idx].itmGrpSeq == value.itmGrpSeq;
				}));
			}
			if(tmpLst.length > 0){
				chkItmGrid = chkItmGrid.concat(tmpLst);
			}
			var result = fnAjaxAction2("sl/deleteKdSpecs.lims", JSON.stringify({delList:chkItmGrid}), 'POST');
    		if(result.message == 'success'){
    			AUIGrid.removeCheckedRows(grid02Id);

    			for(var idx in repsItmChkList){
					AUIGrid.setCheckedRowsByValue(grid02Id, "itmGrpSeq", repsItmChkList[idx].itmGrpSeq);
					AUIGrid.removeCheckedRows(grid02Id);
				}
    		}
    	}
    });

    //저장
    $('#sl02MBtn03').click(function() {
    	var selectedItems = AUIGrid.getSelectedItems(gridId);
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 자사유형을 선택해주세요.');
		}else{
			var addList  = AUIGrid.getAddedRowItems(grid02Id);
			var editList = AUIGrid.getEditedRowItems(grid02Id);
			addList = _(addList).map(function(value){
				value.itmOrder = AUIGrid.rowIdToIndex(grid02Id, value._$uid);
				return value;
			});
			if(addList.length == 0 && editList.length == 0){
				alert('추가되거나 수정된 자사유형이 없습니다.');
				return;
			}

			var data = {
					addList:addList ,
					editList:editList
			};

			var result = fnAjaxAction2("sl/saveKdSpecs.lims", JSON.stringify(data), 'POST');
			if(result.message == 'success'){
				fn_search_grid_data("/sl/selectListKdSpec.lims", grid02Id, {prdlstCd:selectedItems[0].item.prdlstCd});
				alert('저장되었습니다.');
			}
		}
    });
	//유형명 검색
	$("#sl02MBtn04").click(function(){
		var options = {
			direction : true, // 검색 방향  (true : 다음, false : 이전 검색)
			caseSensitive : false, // 대소문자 구분 여부 (true : 대소문자 구별, false :  무시)
			wholeWord : false, // 온전한 단어 여부
			wrapSearch : true, // 끝에서 되돌리기 여부
		};

		AUIGrid.search("#grid_wrap", "korNm", $("#prdKorNm").val(), options);
	});
	//유형명 엔터
	$("#prdKorNm").keypress(function(e){
		if(e.keyCode == 13) {
			$("#sl02MBtn04").click();
		}
	});
}
//항목추가 팝업반영
function popResultSubmit(returnVal){
	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
	var itmGridId = "#grid_wrap02";
	var itmGrid = AUIGrid.getGridData(itmGridId);

	AUIGrid.addRow(itmGridId, _(returnVal).map(function(value){
		value.prdlstCd  = selectedItems[0].item.prdlstCd;
		value.testitmCd = value.itmCd;
		value.useYn = 'Y';
		return value;
	}), 'last');
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid_data("sl/selectListKdPrdlstCl.lims", grid, {useYn:"Y"});
};

</script>
<div id="subWrap">
	<section class="subConArea">
		<div class="conLine hT">
			<article class="subConStit">
            	<h6>자사유형 목록</h6>
            </article>
            <form id="sl0201Msearch" name="sl0201Msearch" onsubmit="return false;">
            	<table class="tb02 mgT10 mgB5">
            		<tr>
            			<td>
            				<input type="text" id="prdKorNm" name="prdKorNm" class="wd60p"/>
            				<button type="button"  id="sl02MBtn04" class="tbBtn">조회</button>
            			</td>
            		</tr>
            	</table>
            </form>
			<div id="grid_wrap" class="gridResize"></div>
		</div>
		<div class="conLine conLineBoxWdR2" style="float: right;">
			<article class="subConStit">
            	<h6>자사기준 목록</h6>
                <div class="tbBtnBox">
                	<button type="button"  id="sl02MBtn01" class="tbBtn">추가</button>
                	<button type="button"  id="sl02MBtn02" class="tbBtn">삭제</button>
       				<button type="button"  id="sl02MBtn03" class="tbBtn">저장</button>
           		</div>
            </article>
			<div id="grid_wrap02" class="gridResize"></div>
		</div>
	</section>

	<div id="popDiv"></div>
</div>
