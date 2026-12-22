<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<style type="text/css">
</style>
<script type="text/javascript">
$(document).ready(function() {
	initBtnEventlm0101C();
	initGridLm0101C1();
	initGridLm0101C2();
	//기본 조회
	searchGridLm0101C1();
	//detail hide
	$('#lm0101C2detailDiv').hide();
});
function initGridLm0101C1 () {
	var columnLayout = [{
		dataField : "labelCd",
		headerText : "표시사항코드",
		visible : false
	},{
		dataField : "labelTy",
		headerText : "유형명",
		width : "20%",
		style : "tbLft"
	},{
		dataField : "delYn",
		headerText : "삭제여부",
		width : "6%",
		renderer : {
			type : "CheckBoxEditRenderer",
			showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
			editable : true, // 체크박스 편집 활성화 여부(기본값 : false)
			checkValue : 'Y', // true, false 인 경우가 기본
			unCheckValue : 'N'
		}
	},{
		dataField : "labelDesc",
		headerText : "기타",
		style : "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : false,
		editable : true,
		showStateColumn : true,
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		softRemovePolicy : "exceptNew",
		height : 185,
		noDataMessage:"표시할 내용이 없습니다."
	};
	AUIGrid.create("#grid_lm0101C1", columnLayout, auiGridProps);
	// 선택
	AUIGrid.bind("#grid_lm0101C1", "selectionChange", function(event) {
		//detail hide
		if($('#lm0101C2detailDiv').css('display') == 'block')
			$('#lm0101C2detailDiv').hide();

		var items = event.selectedItems[0].item;
		if(!fnIsEmpty(items.labelCd)) {
			$('#lm0101CForm2').find('#labelCd').val(items.labelCd);
			$('#lm0101CForm2').find('#labelTy').val(items.labelTy);
			//버튼 show
			$('#tbBtnBox2').show();
			//표시사항상세목록조회
			searchGridLm0101C2("#grid_lm0101C2");
		} else {
			$('#lm0101CForm2').find('#labelTy').val("");
			//버튼 hide
			$('#tbBtnBox2').hide();
			AUIGrid.setGridData("#grid_lm0101C2", []);
		}
	});
}
function initGridLm0101C2 () {
	var columnLayout = [{
		dataField : "labelCd",
		headerText : "표시사항코드",
		visible : false
	},{
		dataField : "labelIemSeq",
		headerText : "표시사항항목코드",
		visible : false
	},
	{
		dataField : "iemDiv",
		headerText : "구분",
		width : "9%",
		cellMerge : true,
		style : "tbLft"
	},
	{
		dataField : "iemNm",
		headerText : "항목명",
		width : "20%",
		style : "tbLft"
	},
	{
		dataField : "printty",
		headerText : "활자",
		width : 80,
		style : "tbLft"
	},{
		dataField : "labelOrder",
		headerText : "정렬순서",
		width : 55
	},{
		dataField : "piam",
		headerText : "단서조항",
		style : "tbLft"
	},{
		dataField : "essntlYn",
		headerText : "필수여부",
		width : 55,
		renderer : {
			type : "CheckBoxEditRenderer",
			showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
			checkValue : 'Y', // true, false 인 경우가 기본
			unCheckValue : 'N'
		}
	},{
		dataField : "iemCeck",
		headerText : "항목별주요체크사항",
		style : "tbLft"
	},{
		dataField : "etc",
		headerText : "비고",
		style : "tbLft",
		width : "10%"
	},{
		dataField : "useAt",
		headerText : "사용여부",
		width : 55,
		renderer : {
			type : "CheckBoxEditRenderer",
			showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
			checkValue : 'Y', // true, false 인 경우가 기본
			unCheckValue : 'N'
		}
	}];
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호",
		enableCellMerge : true,
		height:(gridHeight("grid_lm0101C2"))
	};
	// 실제로 #grid_lm0101A1 에 그리드 생성
	AUIGrid.create("#grid_lm0101C2", columnLayout, auiGridProps);
	// 선택
	AUIGrid.bind("#grid_lm0101C2", "selectionChange", function(event) {
		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0){
			return;
		}
		const rowInfo = selectedItems[0].item; // 행 정보

		const obj = {
				essntlYn : rowInfo.essntlYn,
				etc : rowInfo.etc,
				iemCeck : rowInfo.iemCeck,
				iemDiv : rowInfo.iemDiv,
				iemNm : rowInfo.iemNm,
				labelCd : rowInfo.labelCd,
				labelIemSeq : rowInfo.labelIemSeq,
				labelOrder : rowInfo.labelOrder,
				piam : rowInfo.piam,
				printty : rowInfo.printty,
				useAt : rowInfo.useAt,
		}

		fn_form_bind("lm0101C2DetailForm", obj);
		if($('#lm0101C2detailDiv').css('display') == 'none')
			$("#lm0101C2detailDiv").show();

		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:true 		//수정버튼 권한
		});
	});
}
function searchGridLm0101C1() {
	fn_search_grid("lm/selectLableMstList.hdwp", "lm0101CForm1", "#grid_lm0101C1");
	//버튼 숨김
	$('#tbBtnBox2').hide();
}
//표시사항상세목록조회
function searchGridLm0101C2 (grid) {
	fn_search_grid("lm/selectLableDtlList.hdwp", "lm0101CForm2", grid);
}
function initBtnEventlm0101C () {
	//추가
	$('#lm0101CBtn01').click(function(){
		var item = new Object();
		item.labelTy = "";
		item.delYn = "N";
		item.labelDesc = "";
		AUIGrid.addRow('#grid_lm0101C1', item, 'last');
	});
	//디테일 추가
	$('#lm0101CBtn04').click(function(){
		//detail show
		if($('#lm0101C2detailDiv').css('display') == 'none')
			$('#lm0101C2detailDiv').show();
		//key... hidden은 reset이 안되서
		$('#lm0101C2DetailForm').find('#labelCd').val($('#lm0101CForm2').find('#labelCd').val());
		$('#lm0101C2DetailForm').find('#labelIemSeq').val("");
		$('#lm0101C2DetailForm').each(function(){
			this.reset();
		});
		//사용여부
		$('#lm0101C2DetailForm').find('#useAt1').prop('checked', true);
		//edit모드
		$('#subWrap').viewMode({
			mode:'edit' 	//edit, view
		});
	});
	//디테일 수정 버튼
	$('#lm0101CBtn06').click(function(){
		//edit모드
		$('#subWrap').viewMode({
			mode:'edit' 	//edit, view
		});
	});
	//삭제
	$('#lm0101CBtn03').click(function(){
		AUIGrid.removeRow('#grid_lm0101C1', "selectedIndex");
	});
	//저장
	$('#lm0101CBtn02').click(function(){
		var data = {};
		//수정, 삭제, 추가 아이템들 얻기
		var addedRowItems = AUIGrid.getAddedRowItems("#grid_lm0101C1");
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_lm0101C1");
		var removedRowItems = AUIGrid.getRemovedItems("#grid_lm0101C1");

		if(addedRowItems.length > 0)
			data.addGridList = addedRowItems;

		if(editedRowItems.length > 0)
			data.updateGridList = editedRowItems;

		if(removedRowItems.length > 0)
			data.delGridList = removedRowItems;
		//GridvalidationCheck
		if(!fnIsEmpty(data))  {
			var chckCol = ["labelTy", "delYn"];
			if(gridValidationCheck("#grid_sc0601C", chckCol))
				return;
		}
		//저장
		data.userId = '${session.userId}';
		var saveType = fnAjaxAction2("lm/insertLmLabelMst.hdwp",JSON.stringify(data),'POST');
		if(Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
			//다시 조회
			searchGridLm0101C1();
		}
	});
	//상세정보 저장
	$('#lm0101CBtn05').click(function(){
		if(formValidationCheck("lm0101C2DetailForm"))
			return;

		if(!confirm("저장하시겠습니까?"))
			return;

		if($('#lm0101C2DetailForm').find('#essntlYn').prop('checked'))
			$('#lm0101C2DetailForm').find('#essntlYn').val('Y');
		else
			$('#lm0101C2DetailForm').find('#essntlYn').val('N');

		//디테일단 저장
		var data = $("#lm0101C2DetailForm").serializeFormJSON();

		var saveType = fnAjaxAction("lm/lmLabelDtlsave.hdwp", data);
		if(Math.abs(saveType) > 0) {
			alert("저장되었습니다.");
			//디테일 그리드 조회
			searchGridLm0101C2("#grid_lm0101C2");
			//div숨김
			$('#lm0101C2detailDiv').hide();
		}
	});
	//정렬순서 숫자만 가능
	$('#labelOrder').on("change keyup paste", function(){
		$(this).val($(this).val().replace(/[^0-9]/gi, ""));
	});
	//아래
	$("#lm0101CBtn07").click(function(){
		AUIGrid.moveRowsToDown("#grid_lm0101C2");
	});
	//위
	$("#lm0101CBtn08").click(function(){
		AUIGrid.moveRowsToUp("#grid_lm0101C2");
	});
	//순서저장
	$('#lm0101CBtn09').click(function(){
		var gridData = AUIGrid.getGridData("#grid_lm0101C2");
		var param = {};
		var list = [];
		for(var i=0, len=gridData.length; i<len; i++) {
			var data = {};
			data.labelCd = gridData[i].labelCd;
			data.labelIemSeq = gridData[i].labelIemSeq;
			data.labelOrder = (i+1);
			list.push(data);
		}
		param.updateGridList = list;
		var saveType = fnAjaxAction2("lm/updateLabelOrderLst.hdwp", JSON.stringify(param),'POST');
		if(saveType != null && saveType > 0) {
			alert("정렬순서가 저장되었습니다.");
			//표시사항상세목록조회
			searchGridLm0101C2("#grid_lm0101C2");
		}
	});
}
</script>
<div id="lm0101CDiv">
	<form id="lm0101CForm1" onsubmit="return false;">
		<article class="subConStit">
		<h6>표시사항마스터조회</h6>
		<div class="tbBtnBox" id="tbBtnBox1">
			<button id="lm0101CBtn01" class="tbBtn">추가</button>
			<button id="lm0101CBtn03" class="tbBtn">삭제</button>
			<button id="lm0101CBtn02" class="tbBtn">저장</button>
		</div>
		</article>
		<div id="grid_lm0101C1" class="w100p gridResize"></div>
	</form>
	<form id="lm0101CForm2" onsubmit="return false;">
		<article class="subConStit">
		<h6>표시사항상세조회</h6>
		<div class="tbBtnBox" id="tbBtnBox2">
			<input type="hidden" id="labelCd" name="labelCd" />
			<input type="hidden" id="labelTy" name="labelTy" readonly="readonly"/>
			<button type="button" id="lm0101CBtn07" class="oneBtn">▼</button>
			<button type="button" id="lm0101CBtn08" class="oneBtn">▲</button>
			<button type="button" id="lm0101CBtn09" class="tbBtn">정렬순서일괄저장</button>
			<button id="lm0101CBtn04" class="tbBtn">추가</button>
		</div>
		</article>
		<div id="grid_lm0101C2" class="w100p gridResize"></div>
	</form>
	<div id="subWrap">
		<div class="w100p" id="lm0101C2detailDiv">
			<article class="subConStit">
			<h6>표시사항상세정보</h6>
			</article>
			<form id="lm0101C2DetailForm" onsubmit="return false;">
				<input type="hidden" id="labelCd" name="labelCd"/>
				<input type="hidden" id="labelIemSeq" name="labelIemSeq"/>
				<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="ensTh wd9p">항목명</th>
			    <td>
			    	<input type="text" id="iemNm" name="iemNm" class="wd100p inputCheck"/>
			    </td>
			    <th class="ensTh wd10p">사용여부</th>
			    <td>
			    	<input type="radio" id="useAt1" name="useAt" value="Y" checked="checked" class="wd15p"/>YES
			    	<input type="radio" id="useAt2" name="useAt" value="N" class="wd15p"/>NO
			    </td>
			    <th class="wd7p">활자</th>
			    <td>
			    	<input type="text" id="printty" name="printty" class="wd100p"/>
			    </td>
			    <th class="wd8p">정렬순서</th>
			    <td>
			    	<input type="text" id="labelOrder" name="labelOrder" class="wd50p"/>
			    </td>
			    </tr>
			    <tr>
   		        <th class="wd8p">항목구분</th>
			    <td>
			    	<select id="iemDiv" name="iemDiv" class="wd100p">
			    		<option value="" >선택</option>
 				    	<option value="주표시면">주표시면</option>
  				    	<option value="정보표시면">정보표시면</option>
			    	</select>
			    </td>
			    <th>단서조항</th>
			    <td colspan="5">
			    	<input type="text" id="piam" name="piam" class="wd91p"/>
			    	<input type="checkbox" id="essntlYn" name="essntlYn" checked="checked"/>필수
			    </td>
			    </tr>
			    <tr>
				<th class="ensTh">항목별<br/>&nbsp;주요<br/>체크사항</th>
				<td colspan="7">
					<textarea id="iemCeck" name="iemCeck" class="inputCheck"></textarea>
				</td>
			    </tr>
			    <tr>
				<th>비고</th>
				<td colspan="7">
					<textarea id="etc" name="etc"></textarea>
				</td>
			    </tr>
				</table>
				<article class="subConStit">
				<div class="tbBtnBox" id="tbBtnBox3">
					<button id="lm0101CBtn06" class="tbBtn">수정</button>
					<button id="lm0101CBtn05" class="tbBtn">저장</button>
				</div>
				</article>
			</form>
		</div>
	</div>
</div>