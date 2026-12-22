<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">
	<article class="subConStit">
		<h6>결과입력(항목별)</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar10MBtn03" class="tbBtn">조회</button>
			<button type="button"  id="ar14MBtn01" class="tbBtn">성적서미리보기</button>

			<button type="button"  id="ar10MBtn21" class="tbBtn">분석일지(미생물)</button>
		 	<button type="button"  id="ar10MBtn22" class="tbBtn">분석일지</button>

			<button type="button"  id="ar10MBtn01" class="tbBtn">의뢰정보</button>
			<button type="button"  id="ar10MBtn80" class="tbBtn">분석의견</button>
			<button type="button"  id="ar10MBtn11" class="tbBtn">분석취소</button>
			<button type="button"  id="ar10MBtn09" class="tbBtn">최종결과 결재상신</button>

		</div>
	</article>

	<form id="ar10SearchForm" name="ar10SearchForm" onsubmit="return false;">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th>의뢰구분</th>
			<td colspan="3">
				<select id="reqSe1" name="reqSe1" class="wd30p"></select>
				<select id="reqSe2" name="reqSe2" class="wd30p"></select>
				<select id="reqSe3" name="reqSe3" class="wd30p"></select>
			</td>
			<th class="wd8p">의뢰일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰번호</th>
			<td>
				<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
			</td>
			<th class="wd8p">제목</th>
			<td>
				<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
			</td>
			<th class="wd8p">의뢰업체명</th>
			<td>
				<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰부서</th>
			<td>
				<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
			</td>
			<th class="wd8p">진행상태</th>
			<td colspan="3">
				<select id="reqState" name="reqState"></select>
			</td>
		</tr>
	</table>
	</form>

	<div id="grid01_wrap" class="gridResize"></div>
	<div>
	<section class="subConArea mgT10">
		<div class="conLine hT">
			<article class="subConStit">
            	<h6>항목 목록</h6>
            </article>
			<div id="grid02_wrap" class="gridResize"></div>
		</div>
		<div class="conLine conLineBoxWdR2" style="float: right;">
			<article class="subConStit">
            	<h6>결과 목록</h6>
                <div class="tbBtnBox">
                	<button type="button"  id="ar09MBtn12" class="tbBtn">판정</button>
                	<button type="button"  id="ar10MBtn04" class="tbBtn">수치형기준보기</button>
					<button type="button"  id="ar10MBtn05" class="tbBtn">선택형기준보기</button>
					<button type="button"  id="ar10MBtn06" class="tbBtn">2/3군법기준보기</button>
					<button type="button"  id="ar10MBtn07" class="tbBtn">서술형기준보기</button>
					<button type="button"  id="ar10MBtn08" class="tbBtn">2/3군법결과입력</button>
					<button type="button"  id="ar10MBtn10" class="tbBtn">저장</button>
           		</div>
            </article>
			<div id="grid03_wrap" class="gridResize"></div>
		</div>
	</section>
	</div>

	<div id="popDiv"></div>

</div>
<script type="text/javascript">
$(document).ready(function() {

	var data = { "preCode":"labDept", "exCode1":"testMth",
			     "list":[{"preCode":"L01"}, {"preCode":"L02"}, {"preCode":"L03"},
			             {"preCode":"L09"}, {"preCode":"L25"}, {"preCode":"L26"},
			             {"preCode":"L27"}, {"preCode":"L28"}, {"preCode":"L11"},
			             {"preCode":"L29"},{"preCode":"L34"}
			            ]
	           };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	initSearch(codeList);
	initGrid(codeList);
	initEvent(codeList);

	$('#ar10MBtn03').click();
});

function initSearch(codeList){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#ar10SearchForm').find('#reqDtStr').val(fnGetToday(6,0));
	$('#ar10SearchForm').find('#reqDtEnd').val(fnGetToday(0,0));

	var reqSe1Lst       = getCodeList(codeList, "L01"); //의뢰구분1_L01
	var reqSe2Lst       = getCodeList(codeList, "L02"); //의뢰구분2_L02
	var reqSe3Lst       = getCodeList(codeList, "L03"); //의뢰구분3_L03
	var reqStateLst     = _.filter(getCodeList(codeList, "L09"), function(value){
		return value.code == 'L09050' || value.code == 'L09051'
	}); //의뢰진행상태

	reqStateLst.unshift({code:"ALL5051",codeName:"분석전체"}); //진행상태 전체 선택 추가

	jsonComboForm("reqSe1", "ALL", null, "ar10SearchForm", reqSe1Lst);
	jsonComboForm("reqSe2", "ALL", null, "ar10SearchForm", reqSe2Lst);
	jsonComboForm("reqSe3", "ALL", null, "ar10SearchForm", reqSe3Lst);
	jsonComboForm("reqState", "NON", null, "ar10SearchForm", reqStateLst);
}

function initGrid(codeList){
	var reqGridId    = "#grid01_wrap";
	var itmGrpGridId = "#grid02_wrap";
	var itmGridId    = "#grid03_wrap";
	initReqGird(reqGridId, codeList);
	initItmGrpGird(itmGrpGridId);
	initItmGird(itmGridId, codeList, "ar10");

	AUIGrid.showColumnByDataField(itmGridId, ["smpNm"] );
	AUIGrid.showColumnByDataField(itmGridId, ["smpNo"] );

	//의뢰정보 선택
	AUIGrid.bind(reqGridId, "cellClick", function(event) {

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fn_search_grid_data("/ar10/selectListInputItmGrp.lims", itmGrpGridId, {reqNo:items.reqNo});
		AUIGrid.setGridData(itmGridId, []); // 시험항목 목록 초기화
	});

	//항목목록(그룹) 선택
	AUIGrid.bind(itmGrpGridId, "cellClick", function(event) {

		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fn_search_grid_data("/ar10/selectListInputSmpItm.lims", itmGridId, {reqNo:items.reqNo, itmCd:items.itmCd});
		itmLayout(itmGridId, "05");
	});
	fn_Enter_Search("ar10SearchForm", "ar10MBtn03");

}

function initEvent(codeList){
	var reqGridId = "#grid01_wrap";
	var itmGridId = "#grid03_wrap";

	//판정
	$('#ar09MBtn12').click(function() {

		var gData = AUIGrid.getGridData("#grid03_wrap");
		var gDataRow  = null;
		for(var i in gData) {
			gDataRow = gData[i];
			if(gDataRow.rstVal != null){
				var resultJdg = autoJdg(gDataRow);
				var choicLst    = getCodeList(codeList, "L28"); //적합/부적합구분
				var markVal   = markValChange(gDataRow, choicLst);
				AUIGrid.updateRow("#grid03_wrap", {itmJdg:resultJdg , markVal:markVal}, i);
			}
    	}
		//alert(JSON.stringify(selectedItems));
	});

	//조회
	$('#ar10MBtn03').click(function() {
		rstIntReqSearch();
	});

	//수치형기준보기
	$('#ar10MBtn04').click(function() {
		itmLayout(itmGridId, "01");
	});

	//선택형기준보기
	$('#ar10MBtn05').click(function() {
		itmLayout(itmGridId, "02");
	});

	//2/3군법기준보기
	$('#ar10MBtn06').click(function() {
		itmLayout(itmGridId, "03");
	});

	//서술형
	$('#ar10MBtn07').click(function() {
		itmLayout(itmGridId, "04");
	});

	var repeatPop2 = new LayerPop('popDiv', '/ar/ar0901P.lims');

	//2/3군법결과입력
	$('#ar10MBtn08').click(function() {
		var selectedItems = AUIGrid.getSelectedItems(itmGridId);
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 항목을 선택해주세요.');
			return;
		}
		var data = selectedItems[0].item;
		delete data._$uid;
		if(data.mcrn2n == 0){
			alert('검사시료수가 입력되지 않았습니다.');
		    return ;
		}
		data.itmNm = (fnIsEmpty(data.itmNm))?data.repsItmNm:data.itmNm;
		repeatPop2.open($.param(data));
	});

	//결과확인
	$('#ar10MBtn09').click(function() {
		rstIntStatePopOpen("1");
	});

	//반려
	$('#ar10MBtn11').click(function() {
		rstIntStatePopOpen("2");
	});

	//저장
	$('#ar10MBtn10').click(function() {
		saveRstInt();
	});

	//의뢰정보
	$('#ar10MBtn01').click(function() {
		var selectedItems = AUIGrid.getSelectedItems(reqGridId);
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
			return;
		}
		var item = selectedItems[0].item;
		gfncShowWindow("/ar/ar0201P.lims?"+$.param(item),"의뢰정보",1000,600,"scrollbars=yes", null);

	});

	//분석의견
	var repeatPop = new LayerPop('popDiv', '/ar/ar1201P.lims');
	$("#ar10MBtn80").click(function(){
		//분석의견
		var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
			return;
		}
		repeatPop.open({cmtSe:"4", reqNo:selectedItems[0].item.reqNo, apprNo:selectedItems[0].item.apprNo, apprId:selectedItems[0].item.apprId, apprSeq:selectedItems[0].item.apprSeq, apprDtlCount:selectedItems[0].item.apprDtlCount});
	});

	//성적서 발행
	$('#ar14MBtn01').click(function() {
		var reqNo ="";
    	var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 의뢰를 선택해주세요.');
    	}else{
    		reqNo = selectedItems[0].item.reqNo;
    		rdArView(reqNo);
    	}
	});

	var ad0202Pop = new LayerPop('popDiv', '/ad/ad0202P.lims');
	var ad0101Pop = new LayerPop('popDiv', '/ad/ad0101P.lims');
	//미생물 확인
	$("#ar10MBtn21").click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0)
    		alert('한 건의 의뢰를 선택해주세요.');
    	else
    		ad0101Pop.open($.param({reqNo:selectedItems[0].item.reqNo, itmCd:"NON", veriDt:"1000-01-01", searchType:"AR"}));
	});
	//분석일지
	$("#ar10MBtn22").click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0)
    		alert('한 건의 의뢰를 선택해주세요.');
    	else
    		ad0202Pop.open($.param({reqNo:selectedItems[0].item.reqNo, itmCd:"NON", searchType:"AR"}));
	});
}



function rdArView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdArView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
}

/*
 * 결과입력 저장
 */
function saveRstInt(){
	var reqGridId    = "#grid01_wrap";
	var itmGrpGridId = "#grid02_wrap";
	var itmGridId    = "#grid03_wrap";

	//결과확인시 전체 데이터 변경/ 저장시 수정데이터만 변경
	var itmGrid = AUIGrid.getGridData(itmGridId);

	if(AUIGrid.getEditedRowItems(itmGridId).length == 0){
		alert('수정할 시험항목이 없습니다.');
		return ;
	}

	var result = fnAjaxAction2("/ar09/updateRstInt.lims",
			JSON.stringify({
							reqNo:itmGrid[0].reqNo,
							smpNo:itmGrid[0].smpNo,
							brofcId:itmGrid[0].brofcId,
							rstCnfmYn:'N',
							itmLst:itmGrid}), 'POST');

	if(result.message == 'SUCESS'){
		alert('저장되었습니다.');
		fn_search_grid_data("/ar10/selectListInputSmpItm.lims", itmGridId, {srcMenuCd:"030100",reqNo:result.reqNo, itmCd:itmGrid[0].itmCd});

		//audit
		var	editGrid = AUIGrid.getEditedRowColumnItems(itmGridId)

		fnAuditTrail( "","","",JSON.stringify({
			reqNo:itmGrid[0].reqNo,
			smpNo:itmGrid[0].smpNo,
			brofcId:itmGrid[0].brofcId,
			rstCnfmYn:'N',
			itmLst:editGrid}),"결과입력(항목별)>결과목록 저장","");
	}else{
		alert('저장에 실패했습니다.');
	}

}

//결과입력진행상황 팝업오픈(num 1:확인,2:반려)
function rstIntStatePopOpen(num){
	var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
	if(selectedItems.length > 1 || selectedItems.length == 0){
		alert('한 건의 의뢰를 선택해주세요.');
		return;
	}
	var rstIntStatePop = new LayerPop('popDiv', '/ar/ar0902P.lims');
	rstIntStatePop.open({reqNo:selectedItems[0].item.reqNo, popNum:num, brofcId:selectedItems[0].item.brofcId});
}

//결과입력확인/반려 리턴
function popRstStateReturn(){
	rstIntReqSearch();
}

//항목별 결과입력 의뢰조회
function rstIntReqSearch(){
	var str = $('#ar10SearchForm').serializeFormJSON();
	str.srcMenuCd = '030100';
	fn_search_grid_data("/ar09/selectListInputReq.lims", "#grid01_wrap", str);
	AUIGrid.setGridData("#grid03_wrap", []); // 시험항목 목록 초기화
	AUIGrid.setGridData("#grid02_wrap", []); // 시료 목록 초기화
}
</script>