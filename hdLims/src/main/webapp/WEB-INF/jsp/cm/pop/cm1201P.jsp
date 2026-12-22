<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<section class="popupWrap">
<!-- TODO : 자사 대표:상세 아이템그룹번호 처리 -->
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd98p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<section class="subConArea hei600">
			<div class="conLine gd_w50p">
				<article class="subConStit">
	            	<h6>식약처 식품 유형 선택</h6>
	            	<div class="tbBtnBox">
						<button type="button"  id="cm12Btn01" class="tbBtn">조회</button>
	           		</div>
	            </article>

	            <form id="popSearchForm01" name="popSearchForm01">
	            	<table class="tb02 mgT10 mgB20">
	            		<tr>
	            			<th>대분류</th>
	            			<td>
	            				<select id="hrnkPrdlstCd" name="hrnkPrdlstCd"></select>
	            			</td>
	            			<th>유형명</th>
	            			<td><input type="text" id="prdlstSe" name="prdlstSe" value="<c:out value='${prdlstNm}'/>"></td>
	            		</tr>
	            	</table>
	            </form>

				<div id="popGrid01" class="gridResize"></div>
			</div>

			<div class="conLine gd_w50p">
				<article class="subConStit">
	            	<h6>자사유형 선택</h6>
	                <div class="tbBtnBox">
						<button type="button"  id="cm12Btn02" name="cm12Btn02" class="tbBtn">조회</button>
	           		</div>
	            </article>

	            <form id="popSearchForm02" name="popSearchForm02">
	            	<table class="tb02 mgT10 mgB20">
	            		<tr>
	            			<th>대분류</th>
	            			<td>
	            				<select id="hrnkPrdlstCd" name="hrnkPrdlstCd"></select>
	            			</td>
	            			<th>유형명</th>
	            			<td><input type="text" id="prdlstSe" name="prdlstSe" value="<c:out value='${prdlstNm}'/>" onkeyup="enterKey();"></td>
	            		</tr>
	            	</table>
	            </form>

				<div id="popGrid02" class="gridResize"></div>
			</div>

			<div id="kaDiv" class="conLine mgT15 wd100p">
				<form id="popKaInfo" name="popKaInfo">
				<table class="tb02 mgT10 mgB5">
					<tr>
						<th>식약처 유형</th>
						<td>
							<label>
								<input type="checkBox" id="cmSpecYn" name="cmSpecYn" > 공통기준규격 포함
							</label>
							<label>
								<input type="checkBox" id="emphsPrsecTestitmYn" name="emphsPrsecTestitmYn" > 중점검사
							</label>
							<label>
								<input type="checkBox" id="montrngTestitmYn" name="montrngTestitmYn" > 감시항목
							</label>
							<label>
								<input type="checkBox" id="injryYn" name="injryYn" > 위해여부
							</label>
							<label>
								<input type="checkBox" id="ntrPrsecItmYn" name="ntrPrsecItmYn" > 자가품질검사
							</label>

						</td>
					</tr>
				</table>
				</form>
			</div>

			<div id="kdDiv" class="conLine mgT15 wd100p" style="display: none;">
				<form id="popKdInfo" name="popKdInfo">
				<table class="tb02 mgT10 mgB5">
					<tr>
						<th>자사 유형</th>
					</tr>
				</table>
				</form>
			</div>

			<div class="conLine mgT15 wd100p">
				<article class="subConStit">
		     	  	<h6>시험항목</h6>
		   			<div class="tbBtnBox">
				   		<button type="button"  id="cm12Btn03"  class="tbBtn">행삭제</button>
				   	</div>
		   		</article>
				<div id="popGrid03" class="gridResize" ></div>
				<div class="mgT15 tbBtnBox" style="position: relative; float: right;">
					<button type="button"  id="cm12Btn04"  class="tbBtn">반영</button>
					<button type="button"  id="cm12Btn06"  class="tbBtn">영문명반영</button>
					<input type="reset"    id="cm12Btn05"  value="취소">
				</div>
			</div>
		</section>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {
	var data = {"list":[{"preCode":"L25"},{"preCode":"L26"},
		                {"preCode":"L27"},{"preCode":"L28"},{"preCode":"L29"}]
	           };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');
	var codeList2 = fnAjaxAction2("cm01/selectListPrdBigOrder.lims", JSON.stringify(data), 'POST');

	initPopSearch(codeList2);
	initPopGrid(codeList);
	initPopEvent();

	$('.popContent').css("left", ($(window).width() / 2) - ($('.popContent').outerWidth() / 2));
	$('.popContent').css('marginTop', "50px");
	$(window).trigger('resize');
});

function initPopSearch(codeList){
	var kaLst   = getCodeList(codeList, "ka"); //식약처 대분류
	var kdLst   = getCodeList(codeList, "kd"); //자사 대분류
	jsonComboForm("hrnkPrdlstCd", "C0000000000000", "NON",  "popSearchForm01", kaLst);
	jsonComboForm("hrnkPrdlstCd", "A000000000", "NON",  "popSearchForm02", kdLst);
	//jsonComboForm("hrnkPrdlstCd", "NON", null, "popSearchForm02", kdLst);
}

function initPopGrid(codeList){
	var grid01 = "#popGrid01";
	var grid02 = "#popGrid02";
	var grid03 = "#popGrid03";

	var jdgFomLst   = getCodeList(codeList, "L25"); //결과유형
	var mimmSeLst   = getCodeList(codeList, "L26"); //하한구분
	var mxmmSeLst	= getCodeList(codeList, "L27"); //상한구분 l27
	var choicLst    = getCodeList(codeList, "L28"); //적합/부적합구분
	var unitLst     = getCodeList(codeList, "L29"); //단위

	var columnLayout = [
						{ dataField : "prdlstSe",     headerText : "식품유형 분류", style : "tbLft"},
						{ dataField : "prdlstNm",     headerText : "식품유형", style : "tbLft"} ,
						{ dataField : "prdlstCd",     headerText : "식품유형코드", visible : false} ,
	                   ];

	var itmColLayout = [
			 			{ dataField : "itmGrpSeq",     headerText : "아이템그룹번호", visible : false} ,
						{ dataField : "repsItmCd",     headerText : "대표시험항목코드", visible : false} ,
						{ dataField : "repsItmNm",     headerText : "항목명", editable:false, style : "tbLft"} , //대표시험항목명
						{ dataField : "repsEngNm",     headerText : "영문명", editable:false, style : "tbLft"} ,
						{ dataField : "dtlItmYn",      headerText : "상세시험험항목YN_N없음", visible : false} ,
						{ dataField : "itmCd",         headerText : "시험항목코드" , visible : false} ,
						{ dataField : "itmNm",         headerText : "세부항목", editable:false, style : "tbLft"} , //시험항목명
						{ dataField : "engNm",         headerText : "세부영문명", editable:false, style : "tbLft"} ,
						{ dataField : "piamKorNm",     headerText : "단서조항명", editable:false, style : "tbLft"} ,
						{ dataField : "prdlstCdNm",    headerText : "기준유형명", editable:false} ,
						{ dataField : "cmSpecYn",      headerText : "공통기준", editable:false} ,
						{ dataField : "sorc",          headerText : "출처", editable:false} ,
						{ dataField : "jdgFomCd",      headerText : "결과유형",
		                       labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				               		return gridComboLabel(jdgFomLst, value);
				               }
		                } , //판정형식L25
		                { dataField : "specVal",       headerText : "기준값"} , //기준규격
	                     { dataField : "unitCd",        headerText : "단위",
	           			  labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	           			  		return gridComboLabel(unitLst, value);
	           			  }
	           			 } ,
	                     { dataField : "valdManli",     headerText : "유효자리", dataType : "numeric", editRenderer : numberRenderer} ,
	                     { dataField : "mimmVal",       headerText : "기준하한", dataType : "numeric", editRenderer : numberRenderer} , //하한값
	                     { dataField : "mimmSe",        headerText : "하한구분",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(mimmSeLst, value);
			                 }
	                     } , //하한구분L27
	                     { dataField : "mxmmVal",       headerText : "기준상한", dataType : "numeric", editRenderer : numberRenderer} , //상한값
	                     { dataField : "mxmmSe",        headerText : "상한구분",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(mxmmSeLst, value);
			                 }
	                     } , //상한구분L27
	                     { dataField : "choicFit",      headerText : "기준적합값",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(choicLst, value);
			                 }
	                     } , //선택형적합L28
	                     { dataField : "choicImpropt",  headerText : "기준부적합" ,width:100,
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(choicLst, value);
			                 }
	                     } , //선택형부적합L28
	                     { dataField : "mcrn2n",        headerText : "n(검사시료수)" , dataType : "numeric"} ,
	        			 { dataField : "mcrn2m",        headerText : "m(허용기준)",
	        				 editRenderer : {
	        					type : "InputEditRenderer",
	        				 }
	        			 } ,
	        			 { dataField : "mcrn2c",        		headerText : "c(최대허용시료수)" ,	dataType : "numeric"} ,
	        			 { dataField : "mcrn3m",        		headerText : "M(최대허용한계치)" ,	dataType : "numeric"} ,
	        			 { dataField : "emphsPrsecTestitmYn",   headerText : "중점검사", 		editable:false} , //단서조항명
						 { dataField : "montrngTestitmYn",     	headerText : "감시항목", 		editable:false} , //단서조항명
						 { dataField : "injryYn",     			headerText : "위해여부", 		editable:false} , //단서조항명
						 { dataField : "ntrPrsecItmYn",     	headerText : "자가품질", 		editable:false} , //단서조항명
	                   ];


	AUIGrid.create(grid01, columnLayout, {
    	selectionMode : "multipleCells",// 선택모드
    	triggerSelectionChangeOnCell:true,
    	noDataMessage:"식약처 식품 유형이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.create(grid02, columnLayout, {
    	selectionMode : "multipleCells",// 선택모드
    	triggerSelectionChangeOnCell:true,
    	noDataMessage:"자사 유형이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.create(grid03, itmColLayout, {
    	selectionMode : "multipleCells",// 선택모드
    	showRowCheckColumn : true,// 체크박스 표시 설정
    	softRemoveRowMode:false,
    	noDataMessage:"시험항목이 없습니다.",
		rowNumHeaderText:"번호"
    });

	AUIGrid.bind(grid01, "selectionChange", function( event ) {
		var selectedItems = event.selectedItems;
	    if(selectedItems.length <= 0) return;
	    if(selectedItems.length > 1) return;

	    $('#kaDiv').show();
	    $('#kdDiv').hide();

		AUIGrid.clearSelection(grid02);
		getKaItmLst(selectedItems[0].item.prdlstCd);
	});

	AUIGrid.bind(grid02, "selectionChange", function( event ) {
		var selectedItems = event.selectedItems;
	    if(selectedItems.length <= 0) return;
	    if(selectedItems.length > 1) return;

	    $('#kdDiv').show();
	    $('#kaDiv').hide();

		AUIGrid.clearSelection(grid01);
		getKdItmLst(selectedItems[0].item.prdlstCd);
	});

}

function initPopEvent(){
	var popGrid01 = "#popGrid01";
	var obj = $(".popupWrap").find('button, input[type=reset], input:checkbox');
	//식약처 유형 선택 목록 조회
	$('#cm12Btn01').on("click", function(){
		fn_search_grid("/cm12/selectListKaPrdlstSe.lims","popSearchForm01", popGrid01, obj);
	});

	//자사 유형 선택 목록 조회
	$('#cm12Btn02').on("click", function(){
		fn_search_grid("/cm12/selectListKdPrdlstSe.lims","popSearchForm02", "#popGrid02", obj);
	});

	//행삭제
	$('#cm12Btn03').on("click", function(){

		var gridId = "#popGrid03";
		//체크된 목록에서 대표시험항목인 경우 찾음
		var repsItmChkList = _(AUIGrid.getCheckedRowItems(gridId)).pluck('item').filter(function(value){
			return value.dtlItmYn == 'Y'
		});

		AUIGrid.removeCheckedRows(gridId);

		//대표시험항목의 세부시험항목 체크 후 삭제
		_(repsItmChkList).map(function(value){
			AUIGrid.setCheckedRowsByValue(gridId, "itmGrpSeq", value.itmGrpSeq);
			AUIGrid.removeCheckedRows(gridId);
		});

	});
	//영문명 반영
	$("#cm12Btn06").click(function(){
		var addItem = getReturnItem(2);
		if(addItem != null)
			popResultSubmit(addItem);

		$('#cm12Btn05').click();
	});

	//반영
	$('#cm12Btn04').on("click", function(){
		var addItem = getReturnItem(1);
		if(addItem != null)
			popResultSubmit(addItem);

		$('#cm12Btn05').click();
	});

	//checkBox
	$('#popKaInfo').find('input:checkBox').click(function(){
		if($(this).prop('checked')){
			$(this).val('Y');
		}else{
			$(this).val('N');
		}

		var selectedItems = AUIGrid.getSelectedItems(popGrid01);
		if(!(selectedItems.length > 1 || selectedItems.length == 0)){
			getKaItmLst(selectedItems[0].item.prdlstCd);
		}

	});

	$('#popKaInfo').on("keydown", "input:text", function(event){
		if(event.keyCode == 13){
			var selectedItems = AUIGrid.getSelectedItems(popGrid01);
			if(!(selectedItems.length > 1 || selectedItems.length == 0)){
				getKaItmLst(selectedItems[0].item.prdlstCd);
			}
		}
	});

}
/*
 * 반영 type : 1 한글명반영, 2 영문명반영
 */
 function getReturnItem(type) {
	 if(typeof popResultSubmit === 'function'){
		var itemLst = AUIGrid.getGridData("#popGrid03");
		if(itemLst.length == 0){
			alert('반영할 시험항목이 없습니다.');
			return null;
		}
		//주의 대표와 세부시험항목 order by가 선행되어야함(기준규격 view에서 잘못된 오버바이 존재시 처리불가..)
		var toDateTime = getToDateTime();
		var tmpItmGrpSeq = "";
		var idx = 0;
		var addItem = _(itemLst).map(function(value){

			delete value._$uid;
			delete value.cmSpecYn;
			delete value.specValSumup;
			delete value.emphsPrsecTestitmYn;
			delete value.montrngTestitmYn;
			delete value.injryYn;
			delete value.ntrPrsecItmYn;

			if(type == 2) {
				value.repsItmNm = value.repsEngNm;
				value.itmNm = value.engNm;
			}

			delete value.repsEngNm;
			delete value.engNm;

			for(var i in value){
				value[i] = (fnIsEmpty(value[i]))?"":value[i];
			}

			if(value.dtlItmYn == 'Y'){
				tmpItmGrpSeq    = value.itmGrpSeq;
				idx++;
				value.itmGrpSeq = toDateTime+lpad(idx.toString(), 2, 0);
			}

			if(value.itmCd != value.repsItmCd && tmpItmGrpSeq == value.itmGrpSeq){
				value.itmGrpSeq = toDateTime+lpad(idx.toString(), 2, 0);
			}

			if(value.dtlItmYn == 'N' && value.itmCd == value.repsItmCd ){
				value.itmGrpSeq = '';
			}
			return value;
		});
		return addItem;
	}
	return null;
}

/*
 * 식약처 유형 선택 별 시험항목 목록
 */
function getKaItmLst(prdlstCd){
	var obj = $(".popupWrap").find('button, input[type=reset], input:checkbox');
	var data = $('#popKaInfo').serializeFormJSON();
	data.prdlstCd = prdlstCd;
	fn_search_grid_data("/cm12/selectListKaPrdlstItm.lims", "#popGrid03", data, obj);
}

/*
 * 자사 유형 선택 별 시험항목 목록
 */
function getKdItmLst(prdlstCd){
	var obj = $(".popupWrap").find('button, input[type=reset]');
	var data = {prdlstCd:prdlstCd};
	fn_search_grid_data("/cm12/selectListKdPrdlstItm.lims", "#popGrid03",data, obj);
}

function enterKey(){
	if(window.event.keyCode == 13){
		$('#cm12Btn02').click();
	}
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



