<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ad/anaInput.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	var data = { "preCode":"labDept", "exCode1":"testMth",
		     "list":[{"preCode":"L01"}, {"preCode":"L02"}, {"preCode":"L03"},
		             {"preCode":"L09"}, {"preCode":"L25"}, {"preCode":"L26"},
		             {"preCode":"L27"}, {"preCode":"L28"}, {"preCode":"L11"},
		             {"preCode":"L29"},{"preCode":"L34"}, {"preCode" : "L37"},
		             {"preCode" : "L38"},
		            ]
          };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	initSearch(codeList);
	initGrid(codeList);
	initEvent();
	initAdFile("ad0201MsmpForm");

	//기본조회
	$('#ad0201Mbtn01').click();
});
function initSearch(codeList){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	fnDatePickerImg("veriDt");
	$('#ad0201MsearchForm').find('#reqDtStr').val(fnGetToday(6,0));
	$('#ad0201MsearchForm').find('#reqDtEnd').val(fnGetToday(0,0));

	var reqSe1Lst       = getCodeList(codeList, "L01"); //의뢰구분1_L01
	var reqSe2Lst       = getCodeList(codeList, "L02"); //의뢰구분2_L02
	var reqSe3Lst       = getCodeList(codeList, "L03"); //의뢰구분3_L03


	var reqStateLst       = getCodeList(codeList, "L09"); //의뢰구분3_L03

	//var reqStateLst     = _.filter(getCodeList(codeList, "L09"), function(value){
	//	return value.code == 'L09050' || value.code == 'L09051'
	//}); //의뢰진행상태


	jsonComboForm("reqSe1", 	"ALL" , 	null, 		"ad0201MsearchForm", reqSe1Lst);
	jsonComboForm("reqSe2", 	"ALL" , 	null, 		"ad0201MsearchForm", reqSe2Lst);
	jsonComboForm("reqSe3", 	"ALL" , 	null, 		"ad0201MsearchForm", reqSe3Lst);
	jsonComboForm("reqState", 	"L09050", 	"ALLNAME", 	"ad0201MsearchForm", reqStateLst);
}
function initGrid(codeList) {
	let reqGridId = "#grid_ad0201M";
	let itmGrpGridId = "#grid2_ad0201M";
	let mcrnDiarGridId = "#grid3_ad0201M";
	let addInfoGridId =  "#grid_addInfo_ad0201M";

	initReqGird(reqGridId, codeList);
	initItmGrpGird(itmGrpGridId, 300);
	initMcrnDiarGird(mcrnDiarGridId, 2);
	initAddInfoGrid(addInfoGridId, codeList);

	//의뢰정보 선택
	AUIGrid.bind(reqGridId, "cellClick", function(event) {
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fn_search_grid_data("ad/selectListInputItmGrp.lims", itmGrpGridId, {reqNo:items.reqNo});
		fn_search_grid_data("ad/selectAddInfoList.lims", "#grid_addInfo_ad0201M", {reqNo:items.reqNo});
		AUIGrid.setGridData(mcrnDiarGridId, []);
	});
	//항목목록 선택
	AUIGrid.bind(itmGrpGridId, "cellClick", function(event) {
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		//시료별 항목리스트 조회
		fnItmSmpSearch(items);
	});
	fn_Enter_Search("ad0201MsearchForm", "ad0201Mbtn01");

}
function fnItmSmpSearch (items) {
	fn_search_grid_data("ad/selectItmSmpLst.lims", "#grid3_ad0201M", {reqNo:items.reqNo, itmCd:items.itmCd});
}
//첨부파일 삭제
function fnDelItmDiarFile(fileId, reqNo, smpNo, itmSeq, gridId) {
	if(!confirm("파일을 삭제하시겠습니까?"))
		return;
	//DB 삭제
	var param = {fileId:fileId, fileSe:"AD02", reqNo:reqNo, smpNo:smpNo, itmSeq:itmSeq};
	var rVal = fnAjaxAction2("ad/deleteAdItmDiarFileId.lims", JSON.stringify(param), 'POST');
	if(rVal > 0) {
		AUIGrid.updateRow(gridId, {fileIdDtl:"", fileNm:""}, "selectedIndex");
	}
}
//파일 LIST보기
function fnAddItmDiarFile (fileId, fileSe, gridId) {
	if(fnIsEmpty($.trim(fileId)) || Number(fileId) === 0) {
		alert("등록된 첨부파일이 없습니다.\n첨부파일추가 버튼을 통해서 첨부파일을 추가해주세요.");
		return;
	}
	fnAddDiarFilePop("DETAIL", fileId);
}
function fnAddDiarFilePop(searchType, fileId) {
	var selItem = AUIGrid.getSelectedItems("#grid2_ad0201M");
	if(selItem.length <= 0) {
		alert("항목이 선택되어 있지 않습니다.");
		return;
	}
	var smpData = AUIGrid.getGridData("#grid3_ad0201M");
	if(smpData.length <= 0) {
		alert("파일을 첨부할 시료 목록이 없습니다.");
		return;
	} else {
		//의뢰 진행상태 DB 확인!
		var reqState = fnAjaxAction2("ad/checkArReqState.lims", JSON.stringify({reqNo:smpData[0].reqNo}), 'POST');
		var sState = "";
		if(reqState == null || (reqState != "L09050" && reqState != "L09051"))
			sState = "NOEDIT";

		if(searchType == "NEW") {
			if(sState === "NOEDIT") {
				alert("결과입력단계가 아닙니다.");
				return;
			}
			var cnt = false;
			for(var i in smpData) {
				if(fnIsEmpty($.trim(smpData[i].fileIdDtl)) || Number(smpData[i].fileIdDtl) === 0) {
					cnt = true;
					break;
				}
			}
			if(!cnt) {
				alert("첨부파일이 모두 등록되어 있습니다. 각각의 시료에서 수정하세요.");
				return;
			}
		}
	}
	//var ad0201Pop = new LayerPop('popDiv', '/ad/ad0201P.lims');
	//ad0201Pop.open($.param({reqNo:selItem[0].item.reqNo, itmCd:selItem[0].item.itmCd, searchType:searchType, mState:sState, fileIdDtl:fileId}));
	new LayerPop('popDiv', 'ad/ad0201P.lims?reqNo='+selItem[0].item.reqNo+'&itmCd='+selItem[0].item.itmCd+'&searchType='+searchType+'&mState='+sState+'&fileIdDtl='+fileId).open();
}
//팝업 파일 추가 return
function popDiarFileSaveReturn(param) {
	//시료별 항목리스트 조회
	fnItmSmpSearch(param);
}
function initEvent () {
	dialogPop();
	var ad0202Pop = new LayerPop('popDiv', '/ad/ad0202P.lims');
	$('#ad0201Mbtn01').click(function(){
		var str = $('#ad0201MsearchForm').serializeFormJSON();
		str.srcMenuCd = '030100';
		fn_search_grid_data("ad/selectListInputReq.lims", "#grid_ad0201M", str);
		AUIGrid.setGridData("#grid_addInfo_ad0201M", []); // 추가정보 목록 초기화
		AUIGrid.setGridData("#grid2_ad0201M", []); // 시험항목 목록 초기화
		AUIGrid.setGridData("#grid3_ad0201M", []); // 시료 목록 초기화
	});
	//첨부파일추가
	$('#ad0201Mbtn02').click(function() {
		fnAddDiarFilePop("NEW", "");
	});
	$("#ad0201Mbtn99").click(function(){
		AUIGrid.setProperty("#grid_ad0201M", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_ad0201M", false, {});
	});
	//이화학분석일지 팝업
	$("#ad0201Mbtn07").click(function(){
		//시료 list가 없을 경우 팝업 안띄움
		var selItem = AUIGrid.getSelectedItems("#grid2_ad0201M");
		if(selItem.length == 0) {
			alert("항목이 선택되어 있지 않습니다.");
			return;
		}
		var items = AUIGrid.getGridData("#grid3_ad0201M");
		if(items == 0) {
			alert("시료 목록이 없습니다.");
			return;
		}
		ad0202Pop.open($.param({reqNo:selItem[0].item.reqNo, itmCd:selItem[0].item.itmCd, searchType:"AD"}));
	});
	//의뢰서 출력
	$("#ad0201Mbtn98").click(function(){
		var reqNo ="";
		var selectedItems = AUIGrid.getSelectedItems("#grid_ad0201M");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
		}else{
			reqNo = selectedItems[0].item.reqNo;
			rdArView(reqNo);
		}
	});

	// 추가정보 그리드 행 추가
	$("#ad0201MAddInfoBtn").click(function(){
		let selItem = AUIGrid.getSelectedItems("#grid_ad0201M");
		if(!!selItem[0]){
			AUIGrid.addRow("#grid_addInfo_ad0201M", {reqNo:selItem[0].item.reqNo , addDiv: "L38001", rmk : ""}, 'last');
		}else{
			alert('한 건의 의뢰를 선택해주세요.');
		}
	});

	// 추가정보 그리드 행 삭제
	$("#ad0201MRemoveInfoBtn").click(function(){
		var checkedItems = AUIGrid.getCheckedRowItems("#grid_addInfo_ad0201M");

		if(checkedItems.length <= 0 ) {
			alert("체크된 항목이 없습니다.");
			return;
		}

		AUIGrid.removeCheckedRows("#grid_addInfo_ad0201M");
	});

	// 추가정보 그리드 저장
	$("#ad0201MSaveInfoBtn").click(function(){
		let data = {};
		let addedRowItems = AUIGrid.getAddedRowItems("#grid_addInfo_ad0201M");
		let editedRowItems = AUIGrid.getEditedRowItems("#grid_addInfo_ad0201M");
		let removedRowItems = AUIGrid.getRemovedItems("#grid_addInfo_ad0201M");

		data.insAddInfoList = addedRowItems;
		data.updAddInfoList = editedRowItems;
		data.delAddInfoList = removedRowItems;

		if((addedRowItems.length + editedRowItems.length + removedRowItems.length) == 0){
			return alert('수정된 항목이 없습니다.')
		}
		var saveType = fnAjaxAction2("ad/saveAddInfoList.lims", JSON.stringify(data), 'POST');
		if(saveType > 0) {
			alert('저장이 완료되었습니다.');
			initEvent();
		}
	});
}
//RD출력 의뢰서
function rdArView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdReqView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>의뢰 목록</h6>
		<div class="tbBtnBox">
			<button type="button" id="ad0201Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="ad0201Mbtn99" class="tbBtn">엑셀</button>
			<button type="button" id="ad0201Mbtn98" class="tbBtn">의뢰서보기</button>
		</div>
	</article>

	<form id="ad0201MsearchForm" name="ad0201MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>의뢰구분</th>
				<td colspan="3">
					<select id="reqSe1" name="reqSe1" class="wd30p"></select>
					<select id="reqSe2" name="reqSe2" class="wd30p"></select>
					<select id="reqSe3" name="reqSe3" class="wd30p"></select>
				</td>
				<th>의뢰일</th>
				<td>
					<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
				    <span class="mgL5 mgR5"> ~ </span>
				    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
				</td>
			</tr>
			<tr>
				<th class="wd10p">의뢰번호</th>
				<td>
					<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
				</td>
				<th class="wd10p">의뢰업체명</th>
				<td>
					<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
				</td>
				<th class="wd10p">진행상태</th>
				<td>
					<select id="reqState" name="reqState"></select>
				</td>
			</tr>
			<tr>
				<th>의뢰부서</th>
				<td>
					<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
				</td>
				<th>제목</th>
				<td colspan="3">
					<input type="text" id="reqTitle" name="reqTitle" class="wd90p"/>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_ad0201M" class="gridResize"></div>

	<div class="conLine hT gridResize" style="margin-right: 1%">
		<article class="subConStit">
           	<h6>항목 목록</h6>
           </article>
		<div id="grid2_ad0201M" class="gridResize"></div>
	</div>

	<div class="conLine conLineBoxWdR2 psR">
    	<article class="subConStit">
        	<h6>시료 목록</h6>
        	<div class="tbBtnBox">
            	<button class="tbBtn" id="ad0201Mbtn02">첨부파일추가</button>
            	<button type="button" id="ad0201Mbtn07" class="tbBtn">분석일지</button>
            </div>
       	</article>
		<form id="ad0201MsmpForm" name="ad0201MsmpForm" onsubmit="return false;">
			<input type="hidden" id="saveType" name="saveType" />
			<input type="hidden" id="minDt" name="minDt" />
			<input type="hidden" id="maxDt" name="maxDt" />
			<input type="hidden" id="reqNo" name="reqNo" />
			<input type="hidden" id="itmCd" name="itmCd" />
		</form>
		<div id="grid3_ad0201M" style= "position: static;" class="gridResize"></div>
	</div>

	<article class="subConStit" style="clear:both">
       	<h6>추가 정보 목록</h6>
  			<div class="tbBtnBox">
				<button type="button" id="ad0201MAddInfoBtn" class="tbBtn">추가</button>
				<button type="button" id="ad0201MRemoveInfoBtn" class="tbBtn">삭제</button>
				<button type="button" id="ad0201MSaveInfoBtn" class="tbBtn">저장</button>
			</div>
    </article>

	<div id="grid_addInfo_ad0201M" class="gridResize"></div>

	<div id="popDiv"></div>
	<div id="popDialog"></div>
</div>