<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
	<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd60p">
		<!-- 팝업 내부 컨텐츠 시작 -->
		<div id="popContent">
			<article class="subConStit">
				<h6>항목정보</h6>
			</article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<input type="hidden" id="reqNo"    name="reqNo"     value="<c:out value='${arItmVO.reqNo}'/>"  >
				<input type="hidden" id="smpNo"    name="smpNo"     value="<c:out value='${arItmVO.smpNo}'/>" >
				<input type="hidden" id="itmSeq"   name="itmSeq"    value="<c:out value='${arItmVO.itmSeq}'/>" >
				<input type="hidden" id="rstVal"   name="rstVal"    value="<c:out value='${arItmVO.rstVal}'/>" >
				<input type="hidden" id="jdgFomCd" name="jdgFomCd"  value="<c:out value='${arItmVO.jdgFomCd}'/>" > <!-- 결과유형 -->
				<input type="hidden" id="itmJdg"   name="itmJdg"    value="<c:out value='${arItmVO.itmJdg}'/>" >  <!-- 판정 -->

				<input type="hidden" id="mcrn2n" name="mcrn2n" value="<c:out value='${arItmVO.mcrn2n}'/>" ><!-- 검사시료수 -->
				<input type="hidden" id="mcrn2m" name="mcrn2m" value="<c:out value='${arItmVO.mcrn2m}'/>" ><!-- 허용기준 -->
				<input type="hidden" id="mcrn2c" name="mcrn2c" value="<c:out value='${arItmVO.mcrn2c}'/>" ><!-- 최대허용시료수 -->
				<input type="hidden" id="mcrn3m" name="mcrn3m" value="<c:out value='${arItmVO.mcrn3m}'/>" ><!-- 최대허용한계치 -->

				<table class="tb02 mgT10 mgB20">
					<tr>
						<th class="wd100">시료명</th>
						<td class="wd29p">
							<c:out value='${arItmVO.smpNm}'/>
						</td>
						<th class="wd100">시험항목명</th>
						<td colspan="3">
							<c:out value='${arItmVO.itmNm}'/>
						</td>
					</tr>
					<tr>
						<th class="wd100">결과값</th>
						<td><label for="rstVal" id="rstValLabel"><c:out value='${arItmVO.rstVal}'/></label></td>
						<th class="wd100">판정</th>
						<td class="wd10p"><label for="itmJdg" id="itmJdgLabel"></label></td>
						<th class="wd100">n(검사시료수)</th>
						<td class="wd10p"><label for="mcrn2n" id="mcrn2nLabel"><c:out value='${arItmVO.mcrn2n}'/></label></td>
					</tr>
					<tr>
						<th class="wd100">c(최대허용시료수)</th>
						<td><label for="mcrn2c" id="mcrn2cLabel"><c:out value='${arItmVO.mcrn2c}'/></label></td>
						<th class="wd100">m(허용기준)</th>
						<td><label for="mcrn2m" id="mcrn2mcLabel"><c:out value='${arItmVO.mcrn2m}'/></label></td>
						<th class="wd100">M(최대허용한계치)</th>
						<td><label for="mcrn3m" id="mcrn3mcLabel"><c:out value='${arItmVO.mcrn3m}'/></label></td>
					</tr>
				</table>
			</form>

			<article class="subConStit">
				<h6>실험결과목록</h6>
				<div class="tbBtnBox">
					<button type="button"  id="pop01Btn" class="tbBtn" >정성법</button>
					<button type="button"  id="pop02Btn" class="tbBtn" >단일결과지정</button>
				</div>
			</article>
			<div id="popGrid_wrap" class="gridResize wd100P"></div>

			<article class="subConStit">
				<div class="tbBtnBox">
					<button type="button" id="pop03Btn" class="tbBtn">저장</button>
					<input type="reset" id="pop04Btn" value="취소">
				</div>
			</article>
		</div>
		<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">

$(document).ready(function() {
	$('.popContent').css('left',"250px");
	var data = { "list":[{"preCode":"L11"}]};
	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	//2군법일시 기본 정량법, 3군법일시 기본 정성법 ---> 2군법일시 정성,3군법일시 정량으로 수정 211122
	var jdgFomCd = $('#searchForm').find('#jdgFomCd').val();
	var allInputEditor = null;
	if(jdgFomCd == 'L25003'){
		allInputEditor = true;
		$('#pop01Btn').text('정성법');
	}else if(jdgFomCd == 'L25004'){
		allInputEditor = false;
		$('#pop01Btn').text('정량법');
	}

	popGrid(allInputEditor, codeList);
	popEvent();
	gridResize();
	searchList();



});

function popGrid(allInputEditor, codeList) {

	//2군법일시 기본 정량법, 3군법일시 기본 정성법
	var jdgFomCd = $('#searchForm').find('#jdgFomCd').val();

	var numberEdit = {
			type : "InputEditRenderer",
			validator : function(oldValue, newValue, rowItem, dataField) {
				var isValid = false;
				var matcher = /^\d*[0-9](\.\d*[0-9])?$/; // 정규식

				if(matcher.test(newValue)) {
					isValid = true;
				}
				// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
				return { "validate" : isValid, "message"  : "숫자만 입력가능합니다.소숫점" };
			}
	};

	var codeLst = [{code:"음성",codeName:"음성"}, {code:"양성",codeName:"양성"}];
	var comboEdit = {
			type : "DropDownListRenderer",
			list : codeLst,
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
	};

	var comboFunc = function(  rowIndex, columnIndex, value, headerText, item ) {
						return gridComboLabel(codeLst, value);
	};

	var columnLayout = [
						{ dataField : "reqNo",         headerText : "의뢰번호", visible : false} ,
	                    { dataField : "smpNo",         headerText : "시료번호", visible : false} ,
	                    { dataField : "itmSeq",        headerText : "시험항목순번", visible : false} ,
	                    { dataField : "reptitCnt",     headerText : "반복카운트", visible : false} ,
	                    { dataField : "rstVal",        headerText : "결과값", style : "tbLft",
	                    	editRenderer : {
	                    		type : "ConditionRenderer", // 조건에 따라 editRenderer 사용하기. conditionFunction 정의 필수
	                    		conditionFunction : function(rowIndex, columnIndex, value, item, dataField) {

	                    			if(allInputEditor){
	                    				return numberEdit;
	                    			}else{
	                    				return comboEdit;
	                    			}

	                    			// 특정 조건에 따라 미리 정의한 editRenderer 반환.
	                				if(jdgFomCd == "L25004") {
	                					return numberEdit;
	                				} else if(jdgFomCd == "L25003") {
	                					return comboEdit;
	                				}
	                    		}
	                    	}
	                    }
	                   ];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
		selectionMode:"multipleCells",
		editable:true, //수정여부
	});
	AUIGrid.clearSelection("#popGrid_wrap");
	//반복실험결과값
	AUIGrid.bind("#popGrid_wrap", "cellEditEnd", function( event ) {
		//alert(event.dataField);
		if(event.dataField == 'rstVal'){
			var value = _.pluck(AUIGrid.getGridData("#popGrid_wrap"), 'rstVal').filter(function(value){
				return !fnIsEmpty(value);
			});
			$('#searchForm').find('#rstVal').val(value.toString());
			$('#searchForm').find('#rstValLabel').text(value.toString());
			reptitTestJdg(codeList); //반복실험결과 판정
		}
	});

	//정량법/정성법 변환 정량법:음성/양성 콤보, 정성법:text수치
	$('#pop01Btn').click(function() {
		btnText = $(this).text();
		AUIGrid.forceEditingComplete("#popGrid_wrap", "", true); // 에디팅 취소
		if(btnText == '정성법'){//정성/정량 반대로 나오는것 수정 211122 강서하
			allInputEditor = false;
			AUIGrid.setColumnProp( "#popGrid_wrap", 4, { labelFunction:comboFunc} );
			$(this).text('정량법');
		}else if(btnText =='정량법'){
			allInputEditor = true;
			AUIGrid.setColumnProp( "#popGrid_wrap", 4, { labelFunction:false } );
			$(this).text('정성법');
		}
	});

}

//반복실험결과 판정
function reptitTestJdg(codeList){
	/* jdgFomCd:결과유형, mcrn2m:허용기준(이하), mcrn2c:최대허용시료수(이하), mcrn3m:최대허용한계치(초과) */
	var data = $('#searchForm').serializeFormJSON(); //alert(JSON.stringify(data));
	var reptitGrid = AUIGrid.getGridData("#popGrid_wrap"); //반복실험결과 그리드 전체행
	var notCnt = 0; //부적합 갯수

	var mcrn2m = null;
	var mcrn2mLength = data.mcrn2m.length;
	var mcrn3mAt = false;

	var matcher = /^\d*[0-9](\.\d*[0-9])?$/; // 정규식 숫자(소숫점)

	//자료형확인
	if(data.mcrn2m.charAt(0) == "<" && matcher.test(data.mcrn2m.substring(1,mcrn2mLength))){
		mcrn2m = data.mcrn2m.replace("<","<="); //ex  <3 , <2
	}else if(data.mcrn2m.charAt(0) == "<" && !matcher.test(data.mcrn2m.substring(1,mcrn2mLength))){
		mcrn2m = " >= 0"; //ex)  <3aw
	}else if(matcher.test(data.mcrn2m)){
		mcrn2m = "<= "+data.mcrn2m;
	}else{
		mcrn2m = " >= 0"; //ex) adf or 0/25g
	}


	_.each(reptitGrid, function(value){
		if(_.contains(["음성","양성"], value.rstVal)){
			if(value.rstVal == "양성"){
				notCnt++;
			}
		}else{
			if(value.rstVal && !eval(value.rstVal + mcrn2m)){ //허용기준치 비교
				notCnt++;
			}

			if(data.jdgFomCd =="L25003" && value.rstVal > data.mcrn3m){ //3군법 and 최대허용한계치 비교
				mcrn3mAt = true;
			}
		}
	});

	//console.log("mcrn2m : "+mcrn2m+"  notCnt :"+notCnt+" mcrn3mAt :"+mcrn3mAt);
	if(mcrn3mAt){ //최대 허용한계치 초과시 부적합
		$('#searchForm').find('#itmJdg').val("L11002");
		$('#searchForm').find('#itmJdgLabel').text("부적합");
		return;
	}
	var itmJdg = ( notCnt <= data.mcrn2c)?"L11001":"L11002";

	$('#searchForm').find('#itmJdg').val(itmJdg);
	$('#searchForm').find('#itmJdgLabel').text(( itmJdg == "L11001")?"적합":"부적합");

}

function popEvent() {

	//단일결과지정
	$('#pop02Btn').click(function() {
		var popGridId = "#popGrid_wrap";
		var selectedItems = AUIGrid.getSelectedItems(popGridId);
		if(selectedItems.length <= 0){
			alert('단일결과로 지정할 반복실험 결과값을 선택해주세요.');
			return;
		}else if(fnIsEmpty(selectedItems[0].item.rstVal)){
			alert('선택한 반복실험 행의 결과 값이 입력되지 않았습니다.');
			return;
		}
		AUIGrid.updateAllToValue(popGridId, "rstVal", selectedItems[0].item.rstVal);
		$('#searchForm').find('#rstVal').val(selectedItems[0].item.rstVal);
		$('#searchForm').find('#rstValLabel').text(selectedItems[0].item.rstVal);
	});

	//저장
	$('#pop03Btn').click(function() {
		AUIGrid.resetUpdatedItems("#popGrid_wrap");
		var data = $('#searchForm').serializeFormJSON(); //alert(JSON.stringify(data));
		data.markVal = data.rstVal;
		data.reptitLst = _(AUIGrid.getGridData("#popGrid_wrap")).map(function(value){
			delete value._$uid;
			return value;
		});//반복실험결과 그리드 전체행
		//alert(JSON.stringify(data));
		var result = fnAjaxAction2("/ar09/insertItmReptit.lims", JSON.stringify(data), 'POST');
		if(result.message == 'SUCESS'){
			alert('저장되었습니다.');
			if(typeof popItmReptitSubmit === 'function'){
				popItmReptitSubmit(data);
				$('#pop04Btn').click();
			}
		}

	});
}

function searchList(){
	fn_search_grid("/ar09/selectListItmReptit.lims", "searchForm", "#popGrid_wrap");
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



