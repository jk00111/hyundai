<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var fileObj;
$(document).ready(function() {
	var docIdx = "";
	var d = new Date();
	var year = d.getFullYear();
	var day = d.getDate().toString();
	var month = (d.getMonth()+1).toString();

	if (day.length == 1) {
		day = '0' + day;
	}

	if (month.length == 1) {
		month = '0' + month
	}

	//달력
	fnDatePickerImg("chngDt1");
	fnDatePickerImg("chngDt2");
	$('#chngDt1').val((year-4) + '-' + month + '-' + day);
	$('#chngDt2').val(fnGetToday(0, 0));
	fnDatePickerImg("enfmDt");
	fnDatePickerImg("enreDt");

	//구분
	var docSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L13'});
	jsonComboForm("docSe",'ALLNAME', null, "dc0101MsearchForm", docSeLst);
	//이력구분
	var hisSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L14'});
	jsonComboForm("hisSe", null, null, "dc0101MdetailForm", hisSeLst);

	initGrid(docSeLst);
	initGrid02();
	initGridHis(hisSeLst);
	initBtn();
	initDc0101MFile();

	//개정이력 상세보기 숨김
	$('#dc0101MdetailDiv').hide();
	$('#dc0101Mbtn04').hide();
	$('#dc0101Mbtn07').hide();

	//기본 조회
	$('#dc0101Mbtn01').click();
	//진행상태
    var tkawyStateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:"P04"});
    jsonComboForm("tkawyState", "null", null,"dc0101MsearchForm", tkawyStateLst);

});
function initDc0101MFile () {
	var fileOptions = fileUploadOpt("dc0101MdetailForm", "fileId", "fileuploader");
	fileObj  = $("#fileuploader").uploadFile(fileOptions);
}
function initGridHis(hisSeLst) {
	var columnLayout = [{
		dataField : "docIdx",
		headerText : "문서IDX",
		visible : false
	},{
		dataField : "docHisSeq",
		headerText : "문서이력번호",
		visible : false
	},{
		dataField : "num",
		headerText : "번호",
		width : "5%"
	},{
		dataField : "hisSe",
		headerText : "이력구분",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(hisSeLst, value)
		},
	},{
		dataField : "enreDt",
		headerText : "제·개정일",
		width : "10%"
	},{
		dataField : "enfmDt",
		headerText : "시행일자",
		width : "10%"
	},{
		dataField : "reas",
		headerText : "사유",
		style : "tbLft"
	},{
		dataField : "chngId",
		headerText : "등록자아이디",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "등록자",
		visible: true,
	},{
		dataField : "managerNm",
		headerText : "담당자명",
		width : "10%",
		visible: false,
	},
	//,{
	//	dataField : "chngDate",
	//	headerText : "등록일",
	//	width : "10%"
	//},
	{
		dataField : "fileId",
		headerText : "첨부파일아이디",
		visible : false
	}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : false,
		rowNumHeaderText:"번호",
		noDataMessage:"제정·개정·폐지 이력이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid2_dc0101M", columnLayout, auiGridProps);
	//클릭 디테일
	AUIGrid.bind("#grid2_dc0101M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		//detail reset
		fnHisDetailReset ();
		fn_form_bind("dc0101MdetailForm", event.item);
		//파일조회
		initDc0101MFile();
		//제개정삭제버튼
		$('#dc0101Mbtn06').show();
		//이력구분에 포커스
		$('#dc0101MdetailForm').find('#hisSe').focus();
		$('#dc0101MdetailDiv').show();
	});
}
function initGrid(docSeLst) {
	var columnLayout = [{
		dataField : "docIdx",
		headerText : "문서IDX",
		visible : false
	},{
		dataField : "docSe",
		headerText : "구분",
		width : "10%",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(docSeLst, value)
		},
		editRenderer : {
			type : "DropDownListRenderer",
			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
			autoCompleteMode : true, // 자동완성 모드 설정
			easyMode : false,
			list : docSeLst, //key-value Object 로 구성된 리스트
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
		}
	},{
		dataField : "docNm",
		headerText : "문서명",
		style : "tbLft"
	},{
		dataField : "docNo",
		headerText : "문서번호",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "chngId",
		headerText : "등록자아이디",
		width : "10%",
		visible : false
	},{
		dataField : "chngNm",
		headerText : "등록자",
		visible: false
	},{
		dataField : "managerNm",
		headerText : "담당자명",
		width : "10%"
	},{
		dataField : "tkawyState", headerText : "진행상태", editable: false,
		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
			if(value == "P04001") {
				return "승인";
			} else if(value == "P04002") {
				return "반려";
			} else if(value == "P04003") {
				return "대결";
			} else if(value == "P04004") {
				return "대기";
			} else {
				return "";
			}
			return value;
		}
	}];


	//,{
	//	dataField : "chngDate",
	//	headerText : "등록일자",
	//	width : "0%",
	//	dataType : "date",
		editRenderer : calendarRenderer
	//}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		editable : true,
		showStateColumn : true,
		noDataMessage:"조회 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_dc0101M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_dc0101M", "cellClick", function( event ) {
		//var selectedItems = AUIGrid.getSelectedItems("#grid_dc0101M");
		//var item = selectedItems[0].item;
		docIdx = event.item.docIdx;

		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		if(fnIsEmpty($.trim(event.item.docIdx))) {
			AUIGrid.setGridData("#grid2_dc0101M", []);
			return;
		}
		//셀 클릭시 결재 라인 불러오기
		if (event.item.apprId =='' || event.item.apprId ==null ){
    		fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_dc0101M_2", event.item); //결재포지션 디폴트
    	}else if(event.item.apprId !=''){
    		fn_search_grid_data("/dc/apprDcSelect.lims", "#grid_dc0101M_2", {apprId:event.item.apprId});	//등록이 아닐경우 결재라인 가져옴
    	};
		fnDcDocHisSearch(event.item.docIdx);
		//제개정추가버튼
		$('#dc0101Mbtn04').show();
		$('#dc0101Mbtn07').show();

		fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
    	//dc0101Mbtn04.style.display = "none";
    	//dc0101Mbtn07.style.display = "none";
	});
	//날짜입력 유효성검사
	AUIGrid.bind("#grid_dc0101M", "cellEditEndBefore", function(event){
		if(event.dataField == 'chngDate'){
			return calendarValidator(event);
		}else{
			return event.value;
		}
	});
}
//결재라인 그리드 추가
function initGrid02(){
	var apprName = fnAjaxAction("dc/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false},
		            	{ dataField : "apprUserId", headerText : "승인자명",
							labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
								if(item.prosState == "P04001"||item.prosState == "P04003")
									return item.userNm
								else
									var retStr = "";
									for(var i in apprName) {
										if(apprName[i]["code"] == value) {
											retStr = apprName[i]["codeName"];
											break;
										}
									}
									return retStr == "" ? value : retStr;
						},
						editRenderer : {
							type : "DropDownListRenderer",
							showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
							list : apprName,
							keyField : "code", // key 에 해당되는 필드명
							valueField : "codeName" // value 에 해당되는 필드명
						}},
		            	{ dataField : "substNm", headerText : "대결자명", editable: false},
		            	{ dataField : "rtnReas", headerText : "코멘트", editable: false},
		            	{ dataField : "apprDt", headerText : "승인일자", editable: false, visible : false},
		            	{ dataField : "prosState", headerText : "진행상태", editable: false,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "P04001") {
		            				return "승인";
		            			} else if(value == "P04002") {
		            				return "반려";
		            			} else if(value == "P04003") {
		            				return "승인";
		            			} else if(value == "P04004") {
		            				return "대기";
		            			}
		            			return value;
		            		}}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_dc0101M_2", columnLayout, {
		selectionMode : "multipleCells",
		editable : true,
		triggerSelectionChangeOnCell:true,
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		height:159
    });
}
function fnDcDocHisSearch (pDocIdx) {
	fn_search_grid_data("dc/selectDcDocHisLst.lims", "#grid2_dc0101M", {docIdx:pDocIdx});
}
function dc0101MhisSave () {
	//chngId 는 userId
	$('#dc0101MdetailForm').find('#chngId').val("${session.userId}");

	var data = $("#dc0101MdetailForm").serializeFormJSON();

	var saveType = fnAjaxAction("dc/doc0101MhisSave.lims", data);
	if(saveType > 0) {
		fnDcDocHisSearch($('#dc0101MdetailForm').find('#docIdx').val());
		fnHisDetailReset();
		$('#dc0101MdetailDiv').hide();
		alert("저장되었습니다.");
		$('#dc0101Mbtn07').hide();
	}
}
function fnHisDetailReset () {
	//파일 리셋
	if(fileObj != null)
		fileObj.reset();

	$('#dc0101MdetailForm')[0].reset();
	$('#dc0101MdetailForm').find('#docIdx').val("");
	$('#dc0101MdetailForm').find('#docHisSeq').val("");
	$('#dc0101MdetailForm').find('#fileId').val("");

	//삭제버튼 숨김
	$('#dc0101Mbtn06').hide();
}
function initBtn() {
	//조회
	$('#dc0101Mbtn01').click(function(){
		var data = $("#dc0101MsearchForm").serializeFormJSON();
		fn_search_grid("dc/selectDcDocLst.lims", "dc0101MsearchForm", "#grid_dc0101M");
		fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_dc0101M_2", data); //결재포지션조회

		AUIGrid.setGridData("#grid2_dc0101M",[]);
    	fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
    	dc0101Mbtn04.style.display = "none";
    	dc0101Mbtn07.style.display = "none";
	});
	//추가
	$('#dc0101Mbtn02').click(function(){
		var data = {};
		data.docSe = "";
		data.docNm = "";
		data.docNo = "";
		data.chngId = "${session.userId}";
		data.chngNm = "${session.userNm}";
		data.managerNm = "";
		data.chngDate = fnGetToday(0, 0);
		AUIGrid.addRow("#grid_dc0101M", data,"last");

		AUIGrid.setGridData("#grid2_dc0101M", []);
		//아래 디테일에 이력, 이력상세정보가 열려있을 경우 DIV RESET 후 숨김
		if($('#dc0101MdetailDiv').css('display') == 'block') {
			fnHisDetailReset ();
			$('#dc0101MdetailDiv').hide();
		}
	});
	//저장
	$('#dc0101Mbtn03').click(function(){
		if(!confirm("저장하시겠습니까?"))
			return;
		//grid validation
		var chckCol = ["docSe", "docNm"];
		gridValidationCheck("#grid_dc0101M", chckCol);
		var data = {};
		//추가, 삭제, 저장
		var addItms = AUIGrid.getAddedRowItems("#grid_dc0101M");
		var editItms = AUIGrid.getEditedRowItems("#grid_dc0101M");
		var delItems = AUIGrid.getRemovedItems("#grid_dc0101M");

		var isEditabled = true;
		var rowIdxList = [];
		for(var i = 0 ; i < editItms.length ; i ++){
			if(editItms[i].tkawyState !="P04005" && editItms[i].tkawyState !="P04002" ){
				isEditabled = false;
				rowIdxList.push(AUIGrid.getRowIndexesByValue("#grid_dc0101M", "docIdx", editItms[i].docIdx));
			}
		}

		if(!isEditabled){
			AUIGrid.restoreEditedRows("#grid_dc0101M", rowIdxList);
			alert("결재가 완료되었거나 진행중인 건은 수정할 수 없습니다.");
			return;
		}

		var saveType = null;
		if(addItms.length > 0) {
			data.addGridLst = addItms;
			saveType += 'C';
		}
		if(editItms.length > 0) {
			data.uptGridLst = editItms;
			saveType += 'U';
		}
		if(delItems.length > 0) {
			data.delGridLst = delItems;
			saveType += 'D';
		}

		if(saveType == null) {
			alert("저장할 문서가 없습니다.");
		} else {
			data.saveType = saveType;
			//DB저장
			var saveType = fnAjaxAction2("dc/dc0101MSave.lims",JSON.stringify(data),'POST');
			if(saveType > 0) {
				alert('저장이 완료되었습니다.');
				//아래 디테일에 이력, 이력상세정보가 열려있을 경우 DIV RESET 후 숨김
				if($('#dc0101MdetailDiv').css('display') == 'block') {
					fnHisDetailReset ();
					$('#dc0101MdetailDiv').hide();
				}
				$('#dc0101Mbtn07').hide();
				//다시 조회
				$('#dc0101Mbtn01').click();
			}
		}
	});
	//제정개정추가
	$('#dc0101Mbtn04').click(function(){
		//선택된 문서정보가 없을경우 return
		var selectedItems = AUIGrid.getSelectedItems("#grid_dc0101M");
 		if(selectedItems.length <= 0) {
 			alert("선택된 문서가 없습니다.");
 			return;
 		} else if(fnIsEmpty($.trim(selectedItems[0].item.docIdx))) {
 			alert("저장되지 않은 문서입니다.\n문서정보를 먼저 저장해주세요.");
 			return;
 		}
 		//detail reset
 		fnHisDetailReset ();
 		$('#dc0101MdetailForm').find('#docIdx').val(selectedItems[0].item.docIdx);

		$('#dc0101MdetailDiv').show();

		//이력구분에 포커스
		$('#dc0101MdetailDiv').find('#hisSe').focus();
	});
	//제정개정저장버튼 클릭
	$('#dc0101Mbtn05').click(function(){
		//validation check
		if(formValidationCheck("dc0101MdetailForm"))
			return;

		//파일업로드
		fileObj.callBack = function(){dc0101MhisSave();}
		fileObj.startUpload();
	});
	//삭제
	$('#dc0101Mbtn06').click(function(){
		var docIdx = $.trim($('#dc0101MdetailForm').find('#docIdx').val());
		var docHisSeq = $.trim($('#dc0101MdetailForm').find('#docHisSeq').val());
		if(fnIsEmpty(docIdx) || fnIsEmpty(docHisSeq)) {
			alert("삭제할 제정·개정·폐지 이력정보가 정확하지 않습니다.");
			return;
		}

		if(!confirm("삭제하시겠습니까?"))
			return;

		var saveType = fnAjaxAction2("dc/doc0101MhisDel.lims", JSON.stringify({docIdx:docIdx, docHisSeq:docHisSeq}), 'POST');
		if(saveType > 0) {
			fnDcDocHisSearch(docIdx);
			fnHisDetailReset();
			$('#dc0101MdetailDiv').hide();
			alert("삭제되었습니다.");
			$('#dc0101Mbtn07').hide();
		}
	});

	//문서삭제
	$('#dc0101Mbtn07').click(function(){
		//var docIdx = $.trim($('#dc0101MdetailForm').find('#docIdx').val());
		var selectedItems = AUIGrid.getSelectedItems("#grid_dc0101M");
		var docIdx = ($.trim(selectedItems[0].item.docIdx))
		if(!confirm("삭제하시겠습니까?"))
			return;

		var saveType = fnAjaxAction2("dc/doc0101MDel.lims", JSON.stringify({docIdx:docIdx}), 'POST');
		if(saveType > 0) {
			fnDcDocHisSearch(docIdx);
			fnHisDetailReset();
			$('#dc0101MdetailDiv').hide();
			$('#dc0101Mbtn07').hide();
			alert("삭제되었습니다.");
		}
		//다시 조회
		$('#dc0101Mbtn01').click();
	});
	//결재라인 초기화
	$('#btnApprReset').click(function() {
		var data = $("#dc0101MsearchForm").serializeFormJSON();
    	fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_dc0101M_2", data); //결재포지션 디폴트
    });
	//승인요청
	$('#btnAppr').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_dc0101M");
		if(selectedItems[0].item.chngId != "${session.userId}"){
			alert("해당 문서 등록자만 승인요청이 가능합니다.");
			return;
		}
		if(!confirm("승인요청 하시겠습니까?"))
			return;
		if(selectedItems.length == 0) {
			alert("문서 목록을 선택해주세요.");
			return;
		}
		if(selectedItems[0].item.tkawyState !="P04005" && selectedItems[0].item.tkawyState !="P04002"){
    		alert("결재가 완료되었거나 진행중입니다.");
    		return;
    	}
		var checks = AUIGrid.getCheckedRowItems("#grid_dc0101M_2");

		var data = {};

		var checks = AUIGrid.getCheckedRowItems("#grid_dc0101M_2");
		if(checks.length == 0){
			alert("결재 라인을 선택해주세요.");
    		return;
		}

		for(var i=0, len = checks.length; i<len; i++) {
			rowItem = checks[i];
			if(typeof rowItem.item.apprUserId == 'undefined'){
				alert('승인자명을 선택해주세요');
				return;
			};
		}

		if(checks.length > 0)
			var gridData = [];
		for(i in checks){
			gridData.push({apprUserId:checks[i].item.apprUserId,rsfcNm:checks[i].item.rsfcNm});
			//alert(checks[i].item.apprUserId,"checks[i].item.apprUserId");
		}
		//gridData.push({docIdx:selectedItems[0].item.docIdx});
		data.gridData = gridData;
		data.docIdx = docIdx;


		var apprId = fnAjaxAction2("dc/dcApprSave.lims",JSON.stringify(data),'POST');
		//data.apprId = apprId;
		//var saveType = fnAjaxAction2("dc/dcApprDtlSave.lims",JSON.stringify(data),'POST');
		//var saveType2 = fnAjaxAction2("dc/dcApprDtlPosSave.lims",JSON.stringify(data),'POST');
		//var saveType3 = fnAjaxAction2("dc/dcApprIdSave.lims",JSON.stringify(data),'POST');
		if(apprId > 0){
    		alert('승인요청 되었습니다');
		}
		$('#dc0101Mbtn01').click();
    	AUIGrid.setGridData("#grid2_dc0101M",[]);
    	fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
    	dc0101Mbtn04.style.display = "none";
    	dc0101Mbtn07.style.display = "none";
	});

}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>문서목록</h6>

		<div class="tbBtnBox">
			<button type="button" id="dc0101Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="dc0101Mbtn02" class="tbBtn">추가</button>
			<button type="button" id="dc0101Mbtn03" class="tbBtn">저장</button>
			<button type="button" id="dc0101Mbtn07" class="tbBtn">삭제</button>
		</div>
	</article>
	<form id="dc0101MsearchForm" name="dc0101MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>구분</th>
				<td>
					<select id="docSe" name="docSe" class="wd98p"></select>
				</td>
				<th>문서명</th>
				<td>
					<input type="text" id="docNm" name="docNm" class="wd98p"/>
				</td>
				<th>문서번호</th>
				<td>
					<input type="text" id="docNo" name="docNo" class="wd60p"/>
				</td>
			</tr>
			<tr>
				<th>문서등록일</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="chngDt1" name="chngDt1" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="chngDt2" name="chngDt2" /></div>
				</td>
				<th>담당자명</th>
				<td>
					<input type="text" id="managerNm" name="managerNm" class="wd60p"/>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_dc0101M" class="mgT5 w100p gridResize"></div>
	</form>
	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="btnAppr" class="tbBtn">승인요청</button>
			<button id="btnApprReset" class="tbBtn">결재라인 초기화</button>
		</div>
		</article>
	<div id="grid_dc0101M_2" class="gridResize"></div>
	<article class="subConStit">
		<h6>제정·개정·폐지 이력</h6>
		<div class="tbBtnBox">
			<button type="button" id="dc0101Mbtn04" class="tbBtn">추가</button>
		</div>
	</article>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid2_dc0101M" class="mgT5 w100p gridResize"></div>
	<!-- detail show hide -->
	<div id="dc0101MdetailDiv">
		<article class="subConStit">
			<h6>제정·개정·폐지 이력 상세정보</h6>
			<div class="tbBtnBox">
				<button type="button" id="dc0101Mbtn05" class="tbBtn">저장</button>
				<button type="button" id="dc0101Mbtn06" class="tbBtn">삭제</button>
			</div>
		</article>
		<form id="dc0101MdetailForm" name="dc0101MdetailForm" onsubmit="return false;">
			<input type="hidden" id="docIdx" name="docIdx"/>
			<input type="hidden" id="docHisSeq" name="docHisSeq"/>
			<input type="hidden" id="chngId" name="chngId"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh">이력구분</th>
					<td>
						<select id="hisSe" name="hisSe" class="wd90p inputCheck"></select>
					</td>
					<th class="ensTh">시행일</th>
					<td>
						<div class="dateBox"><input type="text" id="enfmDt" name="enfmDt" readonly="readonly" class="inputCheck"/></div>
					</td>
					<th class="ensTh">제·개정일</th>
					<td>
						<div class="dateBox"><input type="text" id="enreDt" name="enreDt" readonly="readonly" class="inputCheck"/></div>
					</td>
				</tr>
				<tr>
					<th>사유</th>
					<td colspan="5">
						<input type="text" id="reas" name="reas" class="wd100p"/>
					</td>
				</tr>
				<tr>
					<th>첨부파일</th>
				    <td colspan="5">
				    	<input type="hidden" id="fileId" name="fileId"/>
				    	<input type="hidden" id="fileSe" name="fileSe" value="DC01"/>
						<div id="fileManageDiv">
							<div id="fileuploader">파일추가</div>
							<div id="fileuploaderOutput"></div>
						</div>
				    </td>
				</tr>
			</table>
		</form>
	</div>

</div>