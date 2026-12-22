<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/rs/rfsdGrid.js'/>"></script>
<%-- <script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script> --%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var fileObj;
$(document).ready(function() {
	fnDatePickerImg("chckDt1");
	fnDatePickerImg("chckDt2");
	$('#chckDt1').val(fnGetToday(12, 0));
	$('#chckDt2').val(fnGetToday(0, 0));

	//기술책임자
	var skilIdLst = fnAjaxAction("/rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", "ALL", null,"rs0901MsearchForm", skilIdLst);
	jsonComboForm("skilId", null, null,"rs0901MsaveForm", skilIdLst);

	initGrid();
	initGrid2();
	initEvent();

	initReadonly();

	//기본조회
	$('#rs0901Mbtn01').click();
});
function initReadonly() {
	$('#rs0901MsaveForm input').each(function(){
		$(this).prop('readonly', true);
	});
	$('#rs0901MsaveForm select').each(function(){
		$(this).prop('disabled', true);
	});

	/* $('#rs0901MsaveForm').dcViewMode({
		mode:'view'
	}); */
}
function initFile() {
	var fileOptions = fileUploadOpt("rs0901MsaveForm", "fileId", "fileuploader");
	fileObj = $("#fileuploader").uploadFile(fileOptions);

	//fileReadOnly
	$('#rs0901MsaveForm').find('.ajax-upload-dragdrop').hide();
	var fileBtnArray = $('.ajax-file-upload-red');
	fileBtnArray.each(function(){
		if($(this).text() == '삭제'){
			$(this).css("display","none");
		}
	});
	var fileProgress = $('.ajax-file-upload-progress');
	fileProgress.each(function(){
		$(this).css("display","none");
	});
}
function fnRfsdChckReset() {
	if(fileObj != null)
		fileObj.reset();
	$('#rs0901MsaveForm')[0].reset();
	$('#rs0901MsaveForm input[type=hidden]').each(function(){
		var id = $(this).prop('id');
		if(id != 'fileSe')
			$('#'+id).val("");
	});
	AUIGrid.setGridData("#grid2_rs0901M", []);
}
function fnSearchRsRfsd(param) {
	fn_form_bind("rs0901MsaveForm", param);
	initFile();
	//조회
	fn_search_grid("rs/selectRsRfsdChckLst.lims", 'rs0901MsaveForm', "#grid2_rs0901M");
}
function initGrid2() {
	initRfsdGird("#grid2_rs0901M", false, false);
}
function initGrid() {
	initRfsdChckGird("#grid_rs0901M");
	AUIGrid.bind("#grid_rs0901M", "cellClick", function(event){
		fnRfsdChckReset();
		var items = event.item;
		if(items.length <=0 || items.length > 1) {
			alert("표준품 중간점검을 선택해주세요");
			return;
		}
		fnSearchRsRfsd(items);
	});
}
function initEvent() {
	//조회
	$('#rs0901Mbtn01').click(function(){
		var param = $('#rs0901MsearchForm').serializeFormJSON();
		param.userId = '${session.userId}';
		param.searchType = 'CNFM';
		fn_search_grid_data("rs/selectRsRfsdChekLst.lims", "#grid_rs0901M", param);
	});
	//승인
	$('#rs0901Mbtn02').click(function(){
		var idx = $('#rs0901MsaveForm').find('#rfsdChckIdx').val();
		var sSkilId = $('#rs0901MsaveForm').find('#skilId').val();
		var sSubstId = "";
		if(sSkilId != '${session.userId}')
			sSubstId = '${session.userId}';

		var data = {rfsdChckIdx:idx, skilId:sSkilId, substId:sSubstId,  state:'L33002'};

		if(fnIsEmpty($.trim(idx))) {
			alert("중간점검 IDX 값이 존재하지 않습니다. 승인 진행이 불가능합니다.");
			return;
		}
		if(!confirm("승인하시겠습니까?"))
			return;

		var saveType = fnAjaxAction2("rs/confirmCmplRsRfsdChck.lims",JSON.stringify(data),'POST');
		if(saveType > 0) {
			alert("승인이 완료되었습니다.");
			//조회, 중간점검 상세 리셋
			$('#rs0901Mbtn01').click();
			fnRfsdChckReset();
		}
	});
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>표준품 중간점검 결재</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0901Mbtn01" class="tbBtn">조회</button>
		</div>
	</article>
	<form id="rs0901MsearchForm" name="rs0901MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">점검일</th>
				<td>
					<div class="dateBox wd41p"><input type="text" id="chckDt1" name="chckDt1" class="wd100p"/></div>
					<span class="mgL5 mgR5"> ~ </span>
					<div class="dateBox wd41p"><input type="text" id="chckDt2" name="chckDt2" class="wd100p"/></div>
				</td>
				<th class="wd10p">제목</th>
				<td>
					<input type="text" id="subject" name="subject" class="wd100p"/>
				</td>
				<th class="wd10p">결과</th>
				<td>
					<input type="text" id="chckRst" name="chckRst" class="wd100p"/>
				</td>
				<th class="wd10p">기술책임자</th>
				<td>
					<select id="skilId" name="skilId" class="wd100p"></select>
				</td>
			</tr>
		</table>
	</form>
	<div id="grid_rs0901M" class="gridResize"></div>

	<div id="rs0901MsaveDiv">
		<article class="subConStit">
			<h6>중간점검 상세</h6>
			<div class="tbBtnBox">
				<button type="button" id="rs0901Mbtn02" class="tbBtn">승인</button>
			</div>
		</article>
		<form id="rs0901MsaveForm" name="rs0901MsaveForm" onsubmit="return false;">
			<input type="hidden" id="rfsdChckIdx" name="rfsdChckIdx"/>
			<input type="hidden" id="state" name="state"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd10p">제목</th>
					<td>
						<input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
					</td>
					<th class="wd10p">결과</th>
					<td class="wd60">
						<input type="text" id="chckRst" name="chckRst" class="wd100p inputCheck"/>
					</td>
					<th class="wd10p">점검일</th>
					<td class="wd80">
						<div class="dateBox"><input type="text" id="chckDt" name="chckDt" class="inputCheck"/></div>
					</td>
					<th class="wd10p">기술책임자</th>
					<td class="wd80">
						<select id="skilId" name="skilId" class="wd100p inputCheck"></select>
					</td>
				</tr>
			</table>
			<div id="grid2_rs0901M" class="gridResize"></div>
			<div class="conLine wd100p mgT5">
				<input type="hidden" id="fileId" name="fileId"/>
				<input type="hidden" id="fileSe" name="fileSe" value="RS08"/>
				<div id="fileuploader">파일</div>
				<div id="fileuploaderOutput"></div>
			</div>
		</form>
	</div>
</div>