<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {
	//달력
	fnDatePickerImg("chngDt1");
	fnDatePickerImg("chngDt2");
	$('#chngDt1').val(fnGetToday(12, 0));
	$('#chngDt2').val(fnGetToday(0, 0));
	//fnDatePickerImg("judgeDt");

	//구분
	var judge1SeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L15'});
	jsonComboForm("judge1Se", 'ALLNAME', null, "dc0201MsearchForm", judge1SeLst);
	jsonComboForm("judge1Se", 'ALLNAME', null, "dc0201MdetailForm", judge1SeLst);
	var judge2SeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L16'});
	jsonComboForm("judge2Se", 'ALLNAME', null, "dc0201MsearchForm", judge2SeLst);
	jsonComboForm("judge2Se", 'ALLNAME', null, "dc0201MdetailForm", judge2SeLst);
	//기술책임자
	var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", null, "NON","dc0201MdetailForm", skilIdLst);

	initGrid(judge1SeLst, judge2SeLst);
	initBtn();
	initDc0201MFile();

	//detail hide
	$('#dc0201MdetailDiv').hide();

	//기본 조회
	$('#dc0201Mbtn01').click();
});
function initDc0201MFile () {
	var fileOptions = fileUploadOpt("dc0201MdetailForm", "fileId", "fileuploader");
	fileObj  = $("#fileuploader").uploadFile(fileOptions);
}
function initGrid(judge1SeLst, judge2SeLst) {
	var columnLayout = [{
		dataField : "judgeIdx",
		headerText : "심사평가IDX",
		visible : false
	},{
		dataField : "judge1Se",
		headerText : "구분",
		width : "8%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(judge1SeLst, value)
		}
	},{
		dataField : "judge2Se",
		headerText : "종류",
		style : "tbLft",
		width : "10%",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(judge2SeLst, value)
		}
	},{
		dataField : "judgeInst",
		headerText : "심사기관",
		style : "tbLft",
		width : "10%"
	},{
		dataField : "subject",
		headerText : "제목",
		style : "tbLft",
		width : "25%"
	},{
		dataField : "judgeDt",
		headerText : "심사일",
		width : "10%"
	},{
		dataField : "skilId",
		headerText : "기술책임자아이디",
		width : "10%",
		visible : false
	},{
		dataField : "skilNm",
		headerText : "기술책임자",
		width : "10%"
	},{
		dataField : "skilCnfmDate",
		headerText : "기술책임자확인일",
		width : "10%"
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
		dataField : "chngDate",
		headerText : "등록일",
		width : "10%"
	},{
		dataField : "state",
		headerText : "진행상태",
		visible : false
	}];
	var auiGridProps = {
		// multipleRows 선택모드
		selectionMode : "multipleCells",
		// 소팅
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"조회목록이 없습니다.",
		height:250
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_dc0201M", columnLayout, auiGridProps);
	//클릭 디테일
	AUIGrid.bind("#grid_dc0201M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		fnJudgeDetailReset();
		fn_form_bind("dc0201MdetailForm", event.item);
		//파일조회
		initDc0201MFile();
		var pMode = 'edit';
		if(event.item.state == 'L33002') {
			pMode = 'view';
		}
		//detail edit
		$('#dc0201MdetailDiv').dcViewMode({
			mode:pMode
		});
		$('#dc0201MdetailDiv').show();
		$('#dc0201MdetailForm').find('#content').focus();
	});
}
function fnJudgeDetailReset () {
	//파일 리셋
	if(fileObj != null)
		fileObj.reset();

	$('#dc0201MdetailForm')[0].reset();
	$('#dc0201MdetailForm input[type=hidden]').each(function(){
		if($(this).prop('id') != 'fileSe')
			$('#'+$(this).prop('id')).val("");
	});
	$('#dc0201MdetailForm').find('#chngId').val("${session.userId}");
	$('#dc0201MdetailForm').find('#chngNm').val("${session.userNm}");
	//삭제버튼 숨김
	$('#dc0201Mbtn04').hide();
}
function fnDc0201Msave (type) {
	//type 1:저장 2:승인요청
	var data = $("#dc0201MdetailForm").serializeFormJSON();

	var msg = "저장하시겠습니까?";
	if(type == 2)
		msg = "변경된 내용 자동 저장 후 기술책임자에게 승인요청됩니다.\n승인요청하시겠습니까?";

	if(!confirm(msg))
		return;

	var sUrl = "dc/dc0201Msave.lims";
	if(type == 2)
		sUrl = "dc/dc0201Mconfirm.lims";

	var saveType = fnAjaxAction(sUrl, data);
	if(saveType > 0) {
		fnJudgeDetailReset();
		$('#dc0201MdetailDiv').hide();
		var rMsg = "저장되었습니다.";
		if(type == 2)
			rMsg = "승인요청되었습니다.";

		alert(rMsg);
		//재조회
		$('#dc0201Mbtn01').click();
	}
}
function initBtn () {
	$('#dc0201Mbtn01').click(function(){
		fn_search_grid("dc/selectDcJudgeLst.lims", "dc0201MsearchForm", "#grid_dc0201M");
	});
	//추가
	$('#dc0201Mbtn02').click(function(){
		fnJudgeDetailReset();
		$('#dc0201MdetailDiv').dcViewMode({
			mode:'edit'
		});
		//삭제버튼 숨김
		$('#dc0201Mbtn04').hide();
		//detail show
		if($('#dc0201MdetailDiv').prop('display') != 'block')
			$('#dc0201MdetailDiv').show();
	});
	//저장
	$('#dc0201Mbtn03').click(function(){
		//validation check
		if(formValidationCheck("dc0201MdetailForm"))
			return;

		//파일업로드
		fileObj.callBack = function(){fnDc0201Msave(1);}
		fileObj.startUpload();
	});
	//승인요청
	$('#dc0201Mbtn05').click(function(){
		if(!fnIsEmpty($.trim($('#dc0201MdetailForm').find('#state').val()))) {
			alert("승인요청이 완료된 심사입니다.");
			return;
		}
		//validation check
		if(formValidationCheck("dc0201MdetailForm"))
			return;

		//파일업로드
		fileObj.callBack = function(){fnDc0201Msave(2);}
		fileObj.startUpload();
	});
	//삭제
	$('#dc0201Mbtn04').click(function(){
		var sIdx = $.trim($('#dc0201MdetailForm').find('#judgeIdx').val());
		if(fnIsEmpty(sIdx)) {
			alert("삭제할 심사정보가 정확하지 않습니다.");
			return;
		}
		if(!confirm("삭제하시겠습니까?"))
			return;

		var saveType = fnAjaxAction2("dc/dc0201Mdel.lims", JSON.stringify({judgeIdx:sIdx}), 'POST');
		if(saveType > 0) {
			//detail reset
			fnJudgeDetailReset();
			$('#dc0201MdetailDiv').hide();
			alert("삭제되었습니다.");
			//재조회
			$('#dc0201Mbtn01').click();
		}
	});
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>인지정심사</h6>
		<div class="tbBtnBox">
			<button type="button" id="dc0201Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="dc0201Mbtn02" class="tbBtn">추가</button>
		</div>
	</article>
	<form id="dc0201MsearchForm" name="dc0201MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th>심사기관</th>
				<td>
					<input type="text" id="judgeInst" name="judgeInst" class="wd95p"/>
				</td>
				<th>구분</th>
				<td>
					<select id="judge1Se" name="judge1Se" class="wd90p"></select>
				</td>
				<th>종류</th>
				<td>
					<select id="judge2Se" name="judge2Se" class="wd90p"></select>
				</td>
			</tr>
			<tr>
				<th>제목</th>
				<td>
					<input type="text" id="subject" name="subject" class="wd95p"/>
				</td>
				<th>등록일</th>
				<td colspan="3">
					<div class="dateBox"><input type="text" id="chngDt1" name="chngDt1" /></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox"><input type="text" id="chngDt2" name="chngDt2" /></div>
				</td>
			</tr>
		</table>
		<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
		<div id="grid_dc0201M" class="mgT5 w100p gridResize"></div>
	</form>

	<div id="dc0201MdetailDiv">
		<article class="subConStit">
			<h6>인지정심사 상세정보</h6>
			<div class="tbBtnBox">
				<button type="button" id="dc0201Mbtn03" class="tbBtn">저장</button>
				<button type="button" id="dc0201Mbtn05" class="tbBtn">승인요청</button>
				<button type="button" id="dc0201Mbtn04" class="tbBtn">삭제</button>
			</div>
		</article>
		<form id="dc0201MdetailForm" name="dc0201MdetailForm" onsubmit="return false;">
			<input type="hidden" id="judgeIdx" name="judgeIdx"/>
			<input type="hidden" id="state" name="state"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh wd10p">구분</th>
					<td>
						<select id="judge1Se" name="judge1Se" class="wd100p inputCheck"></select>
					</td>
					<th class="ensTh wd10p">종류</th>
					<td>
						<select id="judge2Se" name="judge2Se" class="wd100p inputCheck"></select>
					</td>
					<th class="wd10p">심사일</th>
					<td>						
						<input type="text" id="judgeDt" name="judgeDt" class="wd100p" class="inputCheck"/>
					</td>
					<th class="ensTh wd11p">등록자</th>
					<td>
						<input type="hidden" id="chngId" name="chngId"/>
						<input type="text" id="chngNm" name="chngNm" class="wd60p" class="inputCheck" readonly="readonly"/>
					</td>
				</tr>
				<tr>
					<th>심사기관</th>
					<td>
						<input type="text" id="judgeInst" name="judgeInst" class="wd100p" class="inputCheck"/>
					</td>
					<th class="ensTh">제목</th>
					<td colspan="3">
						<input type="text" id="subject" name="subject" class="wd100p" class="inputCheck"/>
					</td>
					<th class="ensTh">기술책임자</th>
					<td>
						<select id="skilId" name="skilId" class="wd60p" class="inputCheck"></select>
					</td>
				</tr>
				<tr>
					<th>내용</th>
					<td colspan="7">
						<textarea id="content" name="content" class="wd100p"></textarea>
					</td>
				</tr>
				<tr>
					<th>첨부파일</th>
					<td colspan="7">
						<input type="hidden" id="fileId" name="fileId"/>
				    	<input type="hidden" id="fileSe" name="fileSe" value="DC02"/>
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