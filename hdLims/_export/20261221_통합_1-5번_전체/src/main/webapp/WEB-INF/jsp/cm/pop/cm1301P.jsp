<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd90p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>항목추가</h6>
			<div class="tbBtnBox">
				<button type="button"  id="popItm01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="popSearchForm" name="popSearchForm">
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th>시험항목그룹</th>
					<td>
						<select id="testitmLclasCd" name="testitmLclasCd">
							<option value=''>전체</option>
							<c:forEach var="item" items="${itmGrpLst}" varStatus="status">
								<option value='<c:out value='${item.code}'/>'><c:out value='${item.codeName}'/></option>
							</c:forEach>
						</select>
					</td>
					<th>시험항목한글명</th>
					<td>
						<input type="text" id="korNm" name="korNm" onkeyup="enterKey();">
					</td>
					<th>시험항목영문명</th>
					<td>
						<input type="text" id="engNm" name="engNm" onkeyup="enterKey();">
					</td>
				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>시험항목 목록</h6>
			<div class="tbBtnBox">
				<button type="button"  id="popItm02Btn" class="tbBtn">추가</button>
				<button type="button"  id="popItm03Btn" class="tbBtn">세부시험항목으로추가</button>
			</div>
		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<h6>선택시험항목 목록</h6>
			<div class="tbBtnBox">
				<button type="button"  id="popItm04Btn" class="tbBtn">행삭제</button>
			</div>
		</article>
		<div id="popGrid2_wrap" class="gridResize wd100P"></div>


		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="popItm05Btn" class="tbBtn">반영</button>
				<button type="button"  id="popItm07Btn" class="tbBtn">영문명반영</button>
				<input type="reset"    id="popItm06Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {
	//alert(gridHeight("popGrid_wrap"));
	popGrid();
	popEvent();
	gridResize();
});

function popGrid(){
	var columnLayout = [
	                    { dataField : "testitmCd",     headerText : "시험항목코드", 		visible : false},
	                    { dataField : "korNm",         headerText : "한글명", 			style : "tbLft"} ,
	                    { dataField : "engNm",         headerText : "영문명", 			style : "tbLft"} ,
	                    { dataField : "abrv",          headerText : "약어", 				style : "tbLft"} ,
	                    { dataField : "itmFee",        headerText : "항목수수료", 			visible : false} ,
	                    { dataField : "testitmNm",     headerText : "시험항목명", 			visible : false} ,
	                    { dataField : "useYn",         headerText : "사용여부", 			visible : false} ,
	                    { dataField : "ncknm",         headerText : "이명", 				visible : false} ,
	                    { dataField : "testitmLclasCd",headerText : "시험항목대분류코드", 	visible : false} ,
	                    { dataField : "testitmMlsfcCd",headerText : "시험항목중분류코드", 	visible : false} ,
	                    { dataField : "lKorNm",        headerText : "대분류한글명", 		visible : false} ,
	                    { dataField : "mKorNm",        headerText : "중분류한글명", 		visible : false} ,
	                    { dataField : "remnMttrDfn",   headerText : "잔류물질정의", 		visible : false}
	                   ];

	var columnLayout2 = [
						 { dataField : "itmGrpSeq",     headerText : "시험항목그룹번호", 			visible : false} ,
						 { dataField : "repsItmCd",     headerText : "대표시험항목코드", 			visible : false} ,
						 { dataField : "repsItmNm",     headerText : "대표시험항목(시험항목)", 		style : "tbLft"} ,
						 { dataField : "dtlItmYn",      headerText : "대표시험항목여부YN_Y대표", 		visible : false} ,
						 { dataField : "dtlItmYnTemp",  headerText : "세부시험항목YN_Y세부시험항목", 	visible : false} ,
	                     { dataField : "itmCd",         headerText : "시험항목코드", 				visible : false} ,
	                     { dataField : "itmNm",         headerText : "세부시험항목", 				style : "tbLft"} ,
	                     { dataField : "repsEngNm",     headerText : "대표시험영문명", 				style : "tbLft"} ,
	                     { dataField : "engNm",         headerText : "세부시험영문명", 				style : "tbLft"} ,
	                     { dataField : "abrv",          headerText : "약어", 						style : "tbLft"} ,
	                     { dataField : "itmFee",        headerText : "항목수수료"}
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	showRowCheckColumn : true,// 체크박스 표시 설정
    	rowNumHeaderText:"번호",
		noDataMessage:"시험항목이 없습니다."
    });

	AUIGrid.create("#popGrid2_wrap", columnLayout2, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	softRemoveRowMode:false, //소프트 제거 모드 사용 여부 즉, 그리드 상에 실제로 삭제될 지 또는 마크 될지 여부
    	showRowCheckColumn : true,// 체크박스 표시 설정
    	rowNumHeaderText:"번호",
		noDataMessage:"시험항목이 없습니다."
    });
}

var itmChkList  = function (getGrid, setGrid, dtItmYn, repsItmCd, repsItmNm, repsEngNm, itmGrpSeq){
	if(AUIGrid.getCheckedRowItems(getGrid).length > 0){

		var setList = _(AUIGrid.getGridData(setGrid)).map(function(value){
			delete value._$uid;
			return value
		});

		var getList = _(AUIGrid.getCheckedRowItems(getGrid)).pluck('item').map(function(value){
			delete value._$uid;
			return {
				    repsItmCd:(dtItmYn == 'Y')?repsItmCd:value.testitmCd,
					repsItmNm:(dtItmYn == 'Y')?repsItmNm:value.korNm,
					repsEngNm:(dtItmYn == 'Y')?repsEngNm:value.engNm,
					dtlItmYn:"N",
					dtlItmYnTemp:dtItmYn,
					itmCd:value.testitmCd,
					itmNm:(dtItmYn == 'Y')?value.korNm:'',
					engNm:(dtItmYn == 'Y')?value.engNm:'',
					abrv:value.abrv,
					itmFee:value.itmFee,
					itmGrpSeq:(fnIsEmpty(itmGrpSeq)?"":itmGrpSeq)
				}
		}).filter(function(value){
			var isSome = true;
			if(dtItmYn == 'Y' && value.itmCd == repsItmCd){
				return false;
			}

			$(setList).each(function(index, entry) {
				if(compare(value, entry)){
					isSome = false;
				}
			});
			return isSome;
		});
		return getList;
	}else{
		alert('체크된 건이 없습니다.');
		return [];
	}
}

function popEvent(){
	//조회
	$('#popItm01Btn').on("click", function(){
		var obj = $(".popupWrap").find('button, input[type=reset]');
		fn_search_grid("/cm13/selectListAnalysis.lims","popSearchForm", "#popGrid_wrap", obj);
	});
	//추가
	$('#popItm02Btn').on("click", function(){
		var chkLst = itmChkList("#popGrid_wrap", "#popGrid2_wrap", "N");
		AUIGrid.addRow("#popGrid2_wrap", chkLst, 'last');

		AUIGrid.setAllCheckedRows("#popGrid_wrap", false);
	});
	//시험항목 목록 더블클릭 시 해당 건만 바로 추가 (추가 버튼과 같은 형태, 이미 추가된 건은 제외)
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function(event){
		var value = event.item;
		if(fnIsEmpty(value)){
			return;
		}
		var addItem = {
			repsItmCd:value.testitmCd,
			repsItmNm:value.korNm,
			repsEngNm:value.engNm,
			dtlItmYn:"N",
			dtlItmYnTemp:"N",
			itmCd:value.testitmCd,
			itmNm:'',
			engNm:'',
			abrv:value.abrv,
			itmFee:value.itmFee,
			itmGrpSeq:""
		};
		var isSome = false;
		$(AUIGrid.getGridData("#popGrid2_wrap")).each(function(index, entry) {
			var target = $.extend({}, entry);
			delete target._$uid;
			if(compare(addItem, target)){
				isSome = true;
			}
		});
		if(!isSome){
			AUIGrid.addRow("#popGrid2_wrap", addItem, 'last');
		}
	});
	var toDateTime = getToDateTime();
	var itmGrpIdx  = 1;

	//세부시험항목추가
	$('#popItm03Btn').on("click", function(){
		var selectedItems = AUIGrid.getSelectedItems("#popGrid2_wrap");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('선택시험항목 목록의  시험항목을 한 건만 선택해주세요.');
		}else if("Y" == selectedItems[0].item.dtlItmYnTemp){
			alert('세부시험항목에는 추가할 수 없습니다.');
		}else{
			var itemGrpSeq = toDateTime+lpad(itmGrpIdx.toString(), 2, 0);
			var item = {dtlItmYn:"Y", itmGrpSeq:itemGrpSeq};
			var chkLst = itmChkList("#popGrid_wrap",
								    "#popGrid2_wrap",
								    item.dtlItmYn,
								    selectedItems[0].item.repsItmCd,
								    selectedItems[0].item.repsItmNm,
								    selectedItems[0].item.repsEngNm,
								    itemGrpSeq
								    );
			AUIGrid.updateRow("#popGrid2_wrap", item, "selectedIndex");    //대표시험항목으로 지정
			AUIGrid.addRow("#popGrid2_wrap", chkLst, 'selectionDown'); //세부시험항목 추가
			itmGrpIdx++;
		}
	});
	//행삭제
	$('#popItm04Btn').on("click", function(){
		//체크된 목록에서 대표시험항목인 경우 찾음
		var repsItmChkList = _(AUIGrid.getCheckedRowItems("#popGrid2_wrap")).pluck('item').filter(function(value){
			return value.dtlItmYn == 'Y'
		});
		AUIGrid.removeCheckedRows("#popGrid2_wrap");
		//대표시험항목의 세부시험항목 체크 후 삭제
		_(repsItmChkList).map(function(value){
			AUIGrid.setCheckedRowsByValue("#popGrid2_wrap", "itmGrpSeq", value.itmGrpSeq);
			AUIGrid.removeCheckedRows("#popGrid2_wrap");
		});

	});
	//반영
	$('#popItm05Btn').on("click", function(){
		if(AUIGrid.getGridData("#popGrid2_wrap").length == 0){
			alert('추가된 시험항목 목록이 없습니다.');
		}else if(confirm('선택시험항목 목록을 반영하시겠습니까.')){
			if(typeof popResultSubmit === 'function'){
				popResultSubmit(_(AUIGrid.getGridData("#popGrid2_wrap")).map(function(value){
					delete value._$uid;
					return value;
				}));
			}
			$('#popItm06Btn').click();
		}
	});
	//영문명반영
	$("#popItm07Btn").click(function(){
		if(AUIGrid.getGridData("#popGrid2_wrap").length == 0){
			alert('추가된 시험항목 목록이 없습니다.');
		}else if(confirm('선택시험항목 목록을 반영하시겠습니까.')){
			if(typeof popResultSubmit === 'function'){
				popResultSubmit(_(AUIGrid.getGridData("#popGrid2_wrap")).map(function(value){
					value.repsItmNm = fnIsEmpty($.trim(value.repsEngNm))?value.repsItmNm:value.repsEngNm;
					value.itmNm = fnIsEmpty($.trim(value.engNm))?value.itmNm:value.engNm;
					delete value._$uid;
					return value;
				}));
			}
			$('#popItm06Btn').click();
		}
	});
}
function enterKey(){
	if(window.event.keyCode == 13){
		$('#popItm01Btn').click();
	}
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



