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

	//구분
	var judge1SeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L15'});
	jsonComboForm("judge1Se", 'ALLNAME', null, "dc0301MsearchForm", judge1SeLst);
	jsonComboForm("judge1Se", 'ALLNAME', null, "dc0301MdetailForm", judge1SeLst);
	var judge2SeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code:'L16'});
	jsonComboForm("judge2Se", 'ALLNAME', null, "dc0301MsearchForm", judge2SeLst);
	jsonComboForm("judge2Se", 'ALLNAME', null, "dc0301MdetailForm", judge2SeLst);

	//기술책임자
	var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", null, null,"dc0301MdetailForm", skilIdLst);

	initGrid(judge1SeLst, judge2SeLst);
	initBtn();
	initDc0301MFile();

	//detail hide
	$('#dc0301MdetailDiv').hide();

	//기본 조회
	$('#dc0301Mbtn01').click();
});
function initDc0301MFile () {
	var fileOptions = fileUploadOpt("dc0301MdetailForm", "fileId", "fileuploader");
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
		width : "12%"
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
	AUIGrid.create("#grid_dc0301M", columnLayout, auiGridProps);
	//클릭 디테일
	AUIGrid.bind("#grid_dc0301M", "cellClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		//detail reset
		fnJudgeDetailReset();
		fn_form_bind("dc0301MdetailForm", event.item);
		//파일조회
		initDc0301MFile();
		//detail edit 불가
		$('#dc0301MdetailForm').dcViewMode({
			mode:'view'
		});
		$('#dc0301MdetailDiv').show();
	});
}
function fnJudgeDetailReset () {
	//파일 리셋
	if(fileObj != null)
		fileObj.reset();

	$('#dc0301MdetailForm')[0].reset();
	$('#dc0301MdetailForm input[type=hidden]').each(function(){
		if($(this).prop('id') != 'fileSe')
			$('#'+$(this).prop('id')).val("");
	});
	//삭제버튼 숨김
	$('#dc0301Mbtn04').hide();
}
function initBtn () {
	$('#dc0301Mbtn01').click(function(){
		fn_search_grid("dc/selectDcJudgeLst.lims", "dc0301MsearchForm", "#grid_dc0301M");
	});
	$('#dc0301Mbtn02').click(function(){
		var sIdx = $.trim($('#dc0301MdetailForm').find('#judgeIdx').val());
		if(fnIsEmpty(sIdx)) {
			alert("확인할 심사정보가 없습니다.");
			return;
		}
		if(!confirm("확인하시겠습니까?"))
			return;

		var pSubstId = "";
		//대결자확인
		if($('#dc0301MdetailForm').find('#skilId').val() != '${session.userId}')
			pSubstId = '${session.userId}';

		var saveType = fnAjaxAction2("dc/dc0301Mcnfm.lims", JSON.stringify({judgeIdx:sIdx, substId:pSubstId}), 'POST');
		if(saveType > 0) {
			//detail reset
			fnJudgeDetailReset();
			$('#dc0301MdetailDiv').hide();
			alert("확인되었습니다.");
			//재조회
			$('#dc0301Mbtn01').click();
		}
	});
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>인지정심사결재</h6>
		<div class="tbBtnBox">
			<button type="button" id="dc0301Mbtn01" class="tbBtn">조회</button>
		</div>
	</article>
	<form id="dc0301MsearchForm" name="dc0301MsearchForm" onsubmit="return false;">
		<input type="hidden" id="searchType" name="searchType" value="DC03"/>
		<input type="hidden" id="state" name="state" value="L33001"/> <!-- 요청 -->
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
		<div id="grid_dc0301M" class="mgT5 w100p gridResize"></div>
	</form>

	<div id="dc0301MdetailDiv">
		<article class="subConStit">
			<h6>인지정심사 상세정보</h6>
			<div class="tbBtnBox">
				<button type="button" id="dc0301Mbtn02" class="tbBtn">기술책임자확인</button>
			</div>
		</article>
		<form id="dc0301MdetailForm" name="dc0301MdetailForm" onsubmit="return false;">
			<input type="hidden" id="judgeIdx" name="judgeIdx"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh wd10p">구분</th>
					<td>
						<select id="judge1Se" name="judge1Se" class="wd100p"></select>
					</td>
					<th class="ensTh wd10p">종류</th>
					<td>
						<select id="judge2Se" name="judge2Se" class="wd100p"></select>
					</td>
					<th class="wd10p">심사일</th>
					<td>
						<input type="text" id="judgeDt" name="judgeDt" class="wd100p"/>
					</td>
					<th class="ensTh wd10p">등록자</th>
					<td>
						<input type="hidden" id="chngId" name="chngId"/>
						<input type="text" id="chngNm" name="chngNm" class="wd60p"/>
					</td>
				</tr>
				<tr>
					<th>심사기관</th>
					<td>
						<input type="text" id="judgeInst" name="judgeInst" class="wd100p"/>
					</td>
					<th class="ensTh">제목</th>
					<td colspan="3">
						<input type="text" id="subject" name="subject" class="wd100p"/>
					</td>
					<th class="ensTh">기술책임자</th>
					<td>
						<select id="skilId" name="skilId" class="wd60p"></select>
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