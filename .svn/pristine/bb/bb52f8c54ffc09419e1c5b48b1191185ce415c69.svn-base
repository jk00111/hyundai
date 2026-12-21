<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var popFileObj;
$(document).ready(function() {
	var data = { "preCode":"labDept", "exCode1":"testMth",
		     "list":[{"preCode":"L20"},{"preCode":"L21"},{"preCode":"L22"}]
         		};

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	var dspsSeLst  = getCodeList(codeList, "L20"); //분주기
	var cumdSeLst  = getCodeList(codeList, "L21"); //배양기
	var clbhSeLst  = getCodeList(codeList, "L22"); //클린벤치

	dspsSeLst.unshift({code:"",codeName:"미사용"});
	cumdSeLst.unshift({code:"",codeName:"미사용"});
	clbhSeLst.unshift({code:"",codeName:"미사용"});

	jsonComboForm("dsps1Se", "${vo.dsps1Se}", "NON", "ad0101Pform", dspsSeLst);
	jsonComboForm("cumd1Se", "${vo.cumd1Se}", "NON", "ad0101Pform", cumdSeLst);
	jsonComboForm("clbh1Se", "${vo.clbh1Se}", "NON", "ad0101Pform", clbhSeLst);
	jsonComboForm("dsps2Se", "${vo.dsps2Se}", "NON", "ad0101Pform", dspsSeLst);
	jsonComboForm("cumd2Se", "${vo.cumd2Se}", "NON", "ad0101Pform", cumdSeLst);
	jsonComboForm("clbh2Se", "${vo.clbh2Se}", "NON", "ad0101Pform", clbhSeLst);

	init2Ad0101PGrid();
	initAd0101PGrid();
	fnSearch2Ad0101P();
	setTimeout(gridResize, 300);

	//엑셀
	$("#ad0101Pbtn99").click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid2_ad0101P");
		AUIGrid.setProperty("#grid_ad0101P", "exportURL", "export.lims");
		AUIGrid.exportToXlsx("#grid_ad0101P", true, { headers : [{
            text : "", height:20 // 첫행 빈줄
        },{
            text : selectedItems[0].item.itmNm, height:24, style :
                  { fontSize:20, textAlign:"center", fontWeight:"bold", underline:true, background:"#DAD9FF"}
        },{
            text : "", height:5, style : { background:"#555555"} // 빈줄 색깔 경계 만듬
        }]});
	});
});
function initPopFile(){
	var popFileOpt = fileUploadOpt("popFileInfoForm", "fileId", "popFileuploader");
	popFileObj  = $("#popFileuploader").uploadFile(popFileOpt);

	$("#popFileInfoForm").find('.ajax-file-upload-progress').hide();
	$("#popFileInfoForm").find('.ajax-upload-dragdrop').hide();      // 파일추가 버튼
	$("#popFileInfoForm").find('.ajax-file-upload-red').hide();  	// 삭제등 버튼
}
function init2Ad0101PGrid () {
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
	AUIGrid.create("#grid2_ad0101P", columnLayout, auiGridProps);
	AUIGrid.bind("#grid2_ad0101P", "cellClick", function(event) {
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		fnSearch3Ad0101P({reqNo:items.reqNo, itmCd:items.itmCd});
		fnSearchAd0101P({reqNo:items.reqNo, itmCd:items.itmCd});
	});
}
function initAd0101PGrid () {
	var columnLayout = [{
		dataField : "mcrnDiarIdx",
		headerText : "idx",
		visible:false
	},{
		dataField : "smpNm",
		headerText : "시료명",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "spec",
		headerText : "기준",
		width : "8%"
	},{
		dataField : "rstVal",
		headerText : "결과값",
		width : "10%"
	},{
		dataField : "cmplDt",
		headerText : "완료일",
		width : "12%"
	}];
	for(var i=0; i<20; i++) {
		columnLayout.push({
			dataField : "a"+i,  headerText : fnDayAdd("${ad01VO.veriDt}", i), style : "tbLft", width : "12%", renderer:{type:"TemplateRenderer"}, labelFunction : function ( rowIndex, columnIndex, value, headerText, item ) {
				return fnResultLavel(rowIndex, columnIndex, value, headerText, item);
			}
		});
	}
	var auiGridProps = {
		// singleRow 선택모드
		selectionMode : "multipleCells",
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		enableCellMerge : true,
		fixedColumnCount : 4,
		copyDisplayValue : true,
		noDataMessage:"배지 사용 이력이 없습니다."
	}
	AUIGrid.create("#grid_ad0101P", columnLayout, auiGridProps);
	AUIGrid.bind("#grid_ad0101P", "cellClick", function(event) {
		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
		if(items.smpNm == '양성대조군' || items.smpNm == '음성대조군'){
			$('#ad0101Pform').find('#spclCmt').val("");
			return;
		}
		fnSearchAd0101PEtc(items.mcrnDiarIdx);//성상출력

	});
}

function fnSearchAd0101PEtc (mcrnDiarIdx) {
	var etc = fnAjaxAction2("ad/selectAd0101PEtc.lims", JSON.stringify({mcrnDiarIdx:mcrnDiarIdx}), 'POST');
	if(etc == 'xx'){
		$('#ad0101Pform').find('#spclCmt').val("");
		return;
	}else{
		var prtEct = etc.replace(/##/gi, '\n');
		$('#ad0101Pform').find('#spclCmt').val(prtEct);
	}



}
function fnSearch2Ad0101P () {
	var grid2 = "#grid2_ad0101P";


	var data = {reqNo:"${ad01VO.reqNo}", searchType:"${searchType}"};
	var gData = fn_search_grid_add("ad/selectListInputItmGrpAd.lims", grid2, data);

	AUIGrid.setGridData(grid2, gData);

	if(!fnIsEmpty("${ad01VO.itmCd}")) {
		var rows = AUIGrid.getRowIndexesByValue(grid2, "itmCd", ["${ad01VO.itmCd}"]);
		if(rows.length > 0)
			AUIGrid.setSelectionByIndex(grid2, rows[0], 2);
		else
			AUIGrid.setSelectionByIndex(grid2, 0, 2);
	}
	var selectedItems = AUIGrid.getSelectedItems(grid2);
	if(selectedItems.length <= 0) {
		fnSearch3Ad0101P("");
		fnSearchAd0101P("");
	} else {
		fnSearch3Ad0101P({reqNo:selectedItems[0].item.reqNo, itmCd:selectedItems[0].item.itmCd});
		fnSearchAd0101P({reqNo:selectedItems[0].item.reqNo, itmCd:selectedItems[0].item.itmCd});
	}
}
function fnSearch3Ad0101P(data) {
	$("#ad0101Pform").find("#veriDt").html("");
	$("#ad0101Pform").find("#cultTprt").html("");
	$("#ad0101Pform").find("#userNm").html("");
	$("#ad0101Pform")[0].reset();
	data.searchType="${searchType}";
	var rData = fnAjaxAction("ad/selectAd0101Pdefault.lims", data);
	fn_form_bind("ad0101Pform", rData);

	//file reset
	if(popFileObj != null)
		popFileObj.reset();

	//파일조회
	if(!fnIsEmpty(rData.fileId)) {
		$("#popFileInfoForm").find("#fileId").val(rData.fileId);
		initPopFile();
	}
}
function fnSearchAd0101P (data) {
	var strDt = fnIsEmpty($("#ad0101Pform").find("#veriDt").html())?'1000-01-01':$("#ad0101Pform").find("#veriDt").html();
	if(fnIsEmpty(data))
		AUIGrid.setGridData("#grid_ad0101P", []);
	else {
		data.searchType="${searchType}";
		var gData = fn_search_grid_add("ad/selectAd0101PLst.lims", "#grid_ad0101P", data);
		AUIGrid.setGridData("#grid_ad0101P", gData);
		if(gData != null && gData.length > 0)
			strDt = gData[0].veriDt;
	}
	strDt = fnIsEmpty(strDt)?"1000-01-01":strDt;
	//grid head맞춤
	for(var i=0; i<20; i++)
		AUIGrid.setColumnProp( "#grid_ad0101P", i+5, { headerText : fnDayAdd(strDt, i).substring(2)} );
}
function fnResultLavel ( rowIndex, columnIndex, value, headerText, item ) {
	value = ($.trim(value)=="/")?"":value;
	var strText = '<span>'+value+'</span>';
	if(!fnIsEmpty($.trim(value))) {
		var arr = value.split("ㆄ");
		if(arr != null && arr.length > 1) {
			strText = ($.trim(arr[0])=="/")?"":arr[0];
			if(parseInt($.trim(arr[1])) > 0)
				strText = '<span onclick=fnAddDiarDtlFilePop('+arr[1]+',"'+item.mcrnDiarIdx+'") class="grid-icon-file fL pdR5"></span>' + strText;
			else
				strText = '<span>'+strText+'</span>';
		}
	}
	return strText;
}
/*
 * 그리드 첨부파일 팝업
 */
function fnAddDiarDtlFilePop (fileId, diarIdx) {
	if(fnIsEmpty(diarIdx)) {
		alert('첨부파일을 찾을 수 없습니다.');
		return;
	}
	//new LayerPop2('popDiv', '/cm/cm0304P.lims').open($.param({fileId:fileId, fileSe:"LM01"}));
	dialogOpen('/cm/cm0304P.lims', {fileId:fileId, fileSe:"LM01"}, "subWrap", 500, 380);
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd90p hei820" id="popContent">
<!-- 	<div class="popup2 popContent2"> -->
		<article class="subConStit">
		<h6>미생물 분석일지</h6>
		<div class="tbBtnBox">
			<button type="button" id="ad0101Pbtn99" class="tbBtn">엑셀</button>
			<input type="reset" id="pop03Btn" value="닫기">
		</div>
		</article>

		<section class="subConArea mgT5">
			<div class="conLine hT gridResize" style="margin-right: 1%">
				<article class="subConStit">
	            	<h6>분석 항목</h6>
	            </article>
				<div id="grid2_ad0101P" class="gridResize hei690"></div>
			</div>

			<div class="conLine conLineBoxWdR2">
				<form id="ad0101Pform" name="ad0101Pform" onsubmit="return false;">
					<table class="tb02 mgT10">
			        	<tr>
			            	<th class="wd15p">샘플링일자</th>
			                <td class="wd30p">
				                <div class="dateBox">
				                	<label id="veriDt"></label>
				                </div>
			                </td>
			                <th rowspan="3" class="wd15p">사용장비</th>
			                <th class="wd15p">분주기</th>
			                <td>
			                	<select id="dsps1Se" name="dsps1Se" class="wd45p" disabled="disabled"></select>
			                	<select id="dsps2Se" name="dsps2Se" class="wd45p" disabled="disabled"></select>
			                </td>
			       		</tr>
			       		<tr>
			            	<th>배양온도</th>
			                <td>
			                	<label id="cultTprt" class="mgR5"></label>℃
			                </td>
			                <th>배양기</th>
			                <td>
			                	<select id="cumd1Se" name="cumd1Se" class="wd45p" disabled="disabled"></select>
			                	<select id="cumd2Se" name="cumd2Se" class="wd45p" disabled="disabled"></select>
			                </td>
			       		</tr>
			       		<tr>
			                <th>담당자</th>
			                <td>
			                	<label id="userNm"></label>
			                </td>
			                <th>클린벤치</th>
			                <td>
			                	<select id="clbh1Se" name="clbh1Se" class="wd45p" disabled="disabled"></select>
			                	<select id="clbh2Se" name="clbh2Se" class="wd45p" disabled="disabled"></select>
			                </td>
			       		</tr>

			       		 <tr>
			                <th>성상/기타사항</th>
			                <td colspan="4">
			                	<textarea style="min-height:100px;" id="spclCmt" name="spclCmt" ></textarea>
			                </td>


			       		</tr>
			     	</table>
				</form>
				<div id="grid_ad0101P" class="mgT10 gridResize hei400"></div>
				<form id="popFileInfoForm" name="popFileInfoForm">
					<div id="fileManageDiv">
						<input type="hidden" id="fileId" name="fileId"/>
				    	<input type="hidden" id="fileSe" name="fileSe" value="AD01"/>
						<div id="popFileuploader" class="mgT10"></div>
						<label class="pdT5 mgL5">파일확인</label>
						<div id="popFileuploaderOutput" style="overflow-x:hidden; overflow-y: auto;height: 65px;"></div>
					</div>
				</form>
			</div>
		</section>
	</div>
</section>