<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var fileObj;
$(document).ready(function() {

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
		width : "10%"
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
		//$('#dc0101Mbtn06').show();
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
		}},{
		dataField : "apprId",
		headerText : "승인id",
		visible : false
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
		editable : false,
		showStateColumn : true,
		noDataMessage:"조회 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_dc0101M", columnLayout, auiGridProps);

	AUIGrid.bind("#grid_dc0101M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		if(fnIsEmpty($.trim(event.item.docIdx))) {
			AUIGrid.setGridData("#grid2_dc0101M", []);
			return;
		}
		fnDcDocHisSearch(event.item.docIdx);
		//셀 클릭시 결재 라인 불러오기
		var searchData = fn_search_grid_data("/dc/apprDcSelect.lims", "#grid_dc0101M_2", {apprId:event.item.apprId});	//등록이 아닐경우 결재라인 가져옴

		//var data = $("#dc0101MsearchForm").serializeFormJSON();
    	apprId = event.item.apprId;
		createId = dc0101MsearchForm.createId.value;//등록자
		substId = dc0101MsearchForm.createId.value;//대리자
    	var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:createId});

	    dc0101MsearchForm.apprId.value = apprId;
	    dc0101MsearchForm.apprSeq.value = data2.apprSeq;
	    dc0101MsearchForm.apprNo.value = data2.apprNo;
	    dc0101MsearchForm.prosState.value = data2.prosState;

	    var data3 = fnAjaxAction("dc/apprUserSelect.lims", {apprId:apprId,apprSeq:data2.apprSeq,apprNo:data2.apprNo});
	    if(createId == data3.apprUserId){//사용자 = 결재자일때
	    	dc0101MsearchForm.outYn.value = 'N';
	    }else if(createId != data3.apprUserId){//대결자 일때
	    	dc0101MsearchForm.outYn.value = 'Y';
	    	dc0101MsearchForm.substId.value = createId;
	    };
	    //alert(dc0101MsearchForm.outYn.value);

  		fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
    	dc0101Mbtn04.style.display = "none";
    	dc0101Mbtn07.style.display = "none";
	});
}
//결재라인 그리드 추가
function initGrid02(){
	var apprName = fnAjaxAction("dc/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false},
		            	{ dataField : "userNm", headerText : "승인자명", editable: false},
		            	{ dataField : "apprUserId", headerText : "승인자ID", editable: false, visible : false},
		            	{ dataField : "substNm", headerText : "대결자명", editable: false},
		            	{ dataField : "substId", headerText : "대결자ID", editable: false, visible : false},
		            	{ dataField : "rtnReas", headerText : "코멘트" },
		            		/* labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			value = ' ';
		            			return value;
		            		}}, */
		            	{ dataField : "apprDt", headerText : "승인일자", editable: false, visible : false},
		            	{ dataField : "apprId", headerText : "apprId", editable: false, visible : false},
		            	{ dataField : "apprSeq", headerText : "apprSeq", editable: false, visible : false},
		            	{ dataField : "apprNo", headerText : "apprNo", editable: false, visible : false},
		            	{ dataField : "prosState", headerText : "prosState", editable: false, visible : false},
		            	{ dataField : "prosState2", headerText : "진행상태", editable: false,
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
function fnHisDetailReset () {
	//파일 리셋
	if(fileObj != null)
		fileObj.reset();

	$('#dc0101MdetailForm')[0].reset();
	$('#dc0101MdetailForm').find('#docIdx').val("");
	$('#dc0101MdetailForm').find('#docHisSeq').val("");
	$('#dc0101MdetailForm').find('#fileId').val("");

	//삭제버튼 숨김
	//$('#dc0101Mbtn06').hide();
}
function initBtn() {
	//조회
	$('#dc0101Mbtn01').click(function(){
		/* var data = $("#dc0101MsearchForm").serializeFormJSON();
		var outYn = fnAjaxAction2("dc/userOutYnSelect.lims",JSON.stringify(data),'POST');//부재여부 조회
		dc0101MsearchForm.outYn.value = outYn.outYn;
		dc0101MsearchForm.substId.value = outYn.substId; */
		var data = $("#dc0101MsearchForm").serializeFormJSON();
		fn_search_grid_data("/dc/dcSelectAppr.lims", "#grid_dc0101M", data);

		AUIGrid.setGridData("#grid2_dc0101M",[]);
    	fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
	});

	//승인
	$('#btnAppr').click(function(){
		if(!confirm("승인 하시겠습니까?"))
			return;
		var data = $("#dc0101MsearchForm").serializeFormJSON();
		if(dc0101MsearchForm.prosState.value == 'P04004'){
			if(dc0101MsearchForm.outYn.value == 'N'){	//대결 아닐경우
	    		var saveType = fnAjaxAction2("dc/dcApprUpdate.lims",JSON.stringify(data),'POST');
	 		}else if (dc0101MsearchForm.outYn.value == 'Y'){ //대결일 경우
	 			var saveType = fnAjaxAction2("dc/dcApprUpdateOutY.lims",JSON.stringify(data),'POST');
	 		}
		}
    	if(saveType != 0){
    		alert('저장이 완료되었습니다.');
		}
    	var data = fnAjaxAction("dc/selectMaxSeq.lims", {apprId:apprId}); //마지막결재인지 확인하기 위해서
    	dc0101MsearchForm.maxApprSeq.value = data.apprSeq;

    	if(dc0101MsearchForm.maxApprSeq.value == dc0101MsearchForm.apprSeq.value){
 	    	var data = $("#dc0101MsearchForm").serializeFormJSON();
 	    	var saveType = fnAjaxAction2("dc/dcApprCplUpdate.lims",JSON.stringify(data),'POST');// 마지막결재인경우 상태값 완료로.
 	    };
 	    $('#dc0101Mbtn01').click();
		AUIGrid.setGridData("#grid_dc0101M_2",[]);
    	AUIGrid.setGridData("#grid2_dc0101M",[]);

    	fnHisDetailReset ();
    	$('#dc0101MdetailDiv').hide();
    	dc0101Mbtn04.style.display = "none";
    	dc0101Mbtn07.style.display = "none";
	});

	//반려
    $('#btnApprBack').click(function() {
    	if(!confirm("반려하시겠습니까?"))
			return;
		if(dc0101MsearchForm.apprSeq.value =='1'){//1차결재자의 반려처리
    		var data = $("#dc0101MsearchForm").serializeFormJSON();
		   	var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_dc0101M_2");
   		   	if(editedRowItems03.length > 0) {
   		   		data.updateGridData03 = editedRowItems03;
   		   	}
		   	var saveType = fnAjaxAction2("dc/dcApprBack.lims",JSON.stringify(data),'POST');
	    	if(saveType != 0){
	    		alert('반려가 완료되었습니다.');
			}

    	}else if(dc0101MsearchForm.apprSeq.value =='2' ||
    			dc0101MsearchForm.apprSeq.value =='3' ||
    			dc0101MsearchForm.apprSeq.value =='4' ||
    			dc0101MsearchForm.apprSeq.value =='5' ){//2,3,4,5차결재자의 반려처리

    		var data = $("#dc0101MsearchForm").serializeFormJSON();
    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_dc0101M_2");
   		   	if(editedRowItems03.length > 0) {
   		   		data.updateGridData03 = editedRowItems03;
   		   	}
		   	var saveType = fnAjaxAction2("dc/dcApprBack2.lims",JSON.stringify(data),'POST');
	    	if(saveType != 0){
	    		alert('반려가 완료되었습니다.');
			}
    	}

    	/* if(dc0101MsearchForm.apprSeq.value =='1'){//1차결재자의 반려처리
    		var data = $("#dc0101MsearchForm").serializeFormJSON();

    		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_dc0101M_2");
    		   	if(editedRowItems03.length > 0) {
    		   		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("dc/dcApprBack.lims",JSON.stringify(data),'POST');
    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}
    	}else if(dc0101MsearchForm.apprSeq.value =='2' ||
    			dc0101MsearchForm.apprSeq.value =='3' ||
    			dc0101MsearchForm.apprSeq.value =='4' ||
    			dc0101MsearchForm.apprSeq.value =='5' ){//2,3,4,5차결재자의 반려처리

    		var data = $("#dc0101MsearchForm").serializeFormJSON();

    			var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_dc0101M_2");
    		   	if(editedRowItems03.length > 0) {
    		   		data.updateGridData03 = editedRowItems03;
    		   	}

    		   	var saveType = fnAjaxAction2("dc/dcApprBack2.lims",JSON.stringify(data),'POST');

    	    	if(saveType != 0){
    	    		alert('반려가 완료되었습니다.');
    			}

    	}*/
    	$('#dc0101Mbtn01').click();
    	AUIGrid.setGridData("#grid2_dc0101M",[]);
    	AUIGrid.setGridData("#grid_dc0101M_2",[]);
    	//$('#dc0101MsearchForm')[0].reset();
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
		</div>
	</article>
	<form id="dc0101MsearchForm" name="dc0101MsearchForm" onsubmit="return false;">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<input type="hidden" id="apprId" name="apprId"/>
		<input type="hidden" id="outYn" name="outYn"/>
		<input type="hidden" id="substId" name="substId"/>
		<input type="hidden" id="apprSeq" name="apprSeq"/>
		<input type="hidden" id="apprNo" name="apprNo"/>
		<input type="hidden" id="prosState" name="prosState"/>
		<input type="hidden" id="maxApprSeq" name="maxApprSeq"/>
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
				<th>등록자</th>
				<td>
					<input type="text" id="chngNm" name="chngNm" class="wd60p"/>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_dc0101M" class="mgT5 w100p gridResize"></div>
	</form>
	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="btnAppr" class="tbBtn">승인</button>
			<button id="btnApprBack" class="tbBtn">반려</button>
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
				<!-- <button type="button" id="dc0101Mbtn05" class="tbBtn">저장</button> -->
				<!-- <button type="button" id="dc0101Mbtn06" class="tbBtn">삭제</button> -->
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
						<select id="hisSe" name="hisSe" class="wd90p inputCheck" disabled="disabled"></select>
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
						<input type="text" id="reas" name="reas" class="wd100p" disabled="disabled"/>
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