<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/rs/rfsdGrid.js'/>"></script>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
var fileObj;
$(document).ready(function() {
	fnDatePickerImg("chckDt1");
	fnDatePickerImg("chckDt2");
	fnDatePickerImg("chckDt");
	$('#chckDt1').val(fnGetToday(12, 0));
	$('#chckDt2').val(fnGetToday(0, 0));
	//기술책임자
	var skilIdLst = fnAjaxAction("/rs/selectRs0102Plist.lims", {rsfcSe:"L30002"});
	jsonComboForm("skilId", "ALL", null,"rs0801MsearchForm", skilIdLst);
	jsonComboForm("skilId", null, null,"rs0801MsaveForm", skilIdLst);

	initGrid();
	initGrid2();
	initEvent();

	if(!fnIsEmpty($.trim('${rs10VO.rfsdChckIdx}')))
		fnSearchRsRfsdChekLst({rfsdChckIdx:'${rs10VO.rfsdChckIdx}'});
	else
		$('#rs0801Mbtn01').click();

	//디테일 hide
	$('#rs0801MsaveDiv').hide();
});
function fnSearchRsRfsdChekLst(param) {
	fn_search_grid_data("rs/selectRsRfsdChekLst.lims", "#grid_rs0801M", param);
}
function initFile() {
	var fileOptions = fileUploadOpt("rs0801MsaveForm", "fileId", "fileuploader");
	fileObj = $("#fileuploader").uploadFile(fileOptions);
}
function initGrid2() {
	initRfsdGird("#grid2_rs0801M", false, false);
}
function initGrid() {
	initRfsdChckGird("#grid_rs0801M");
	AUIGrid.bind("#grid_rs0801M", "cellClick", function(event){
		fnRfsdChck08Reset();
		var items = event.item;
		if(items.length <=0 || items.length > 1) {
			alert("표준품 중간점검을 선택해주세요");
			return;
		}
		fnSearchRsRfsd(items);

		if($('#rs0801MsaveDiv').css("display") === "none")
			$('#rs0801MsaveDiv').show(0, gridResize);
	});
}
function fnSearchRsRfsd(param) {
	fn_form_bind("rs0801MsaveForm", param);
	initFile();
	//조회
	fn_search_grid("rs/selectRsRfsdChckLst.lims", 'rs0801MsaveForm', "#grid2_rs0801M");
}
function fnRfsdChck08Reset() {
	if(fileObj != null)
		fileObj.reset();
	$('#rs0801MsaveForm')[0].reset();
	$('#rs0801MsaveForm input[type=hidden]').each(function(){
		var id = $(this).prop('id');
		if(id != 'fileSe')
			$('#'+id).val("");
	})
	AUIGrid.setGridData("#grid2_rs0801M", []);
	//날짜 오늘로 셋팅
	$('#rs0801MsaveForm').find('#chckDt').val(fnGetToday(0,0));
}
function rs0801Msave(data, type) {
	var url = "rs/saveRsRfsdChckLst.lims";
	if(type == 2)
		url = "rs/confirmRsRfsdChck.lims";
	var saveType = fnAjaxAction2(url,JSON.stringify(data),'POST');
	if(saveType > 0) {
		var msg = '저장이 완료되었습니다.';
		if(type == 2)
			msg = "승인요청이 완료되었습니다.";
		alert(msg);
		//조회, 중간점검 상세 리셋
		$('#rs0801Mbtn01').click();
		fnRfsdChck08Reset();

		if($('#rs0801MsaveDiv').css("display") === "block")
			$('#rs0801MsaveDiv').hide();
	}
}
function initEvent() {
	$('#rs0801Mbtn01').click(function(){
		var param = $('#rs0801MsearchForm').serializeFormJSON();
		fnSearchRsRfsdChekLst(param);
	});
	//표준품추가
	$('#rs0801Mbtn03').click(function(){
		var st = $('#rs0801MsaveForm').find('#state').val();
		if(st == "L33002") {
			alert("승인이 완료되었습니다. 표준품을 추가할 수 없습니다.");
			return;
		}
		new LayerPop('subWrap', 'rs/rs0801P.lims?rfsdChckIdx='+$('#rs0801MsaveForm').find('#rfsdChckIdx').val()).open();
	});
	//중간점검추가
	$('#rs0801Mbtn04').click(function(){
		fnRfsdChck08Reset();
		initFile();
		if($('#rs0801MsaveDiv').css("display") === "none")
			$('#rs0801MsaveDiv').show(0, gridResize);
	});
	//중간점검 저장
	$('#rs0801Mbtn02').click(function(){
		//승인 확인시 DB를 조회해야 할까??
		var st = $('#rs0801MsaveForm').find('#state').val();
		if(st == "L33002") {
			alert("승인이 완료되었습니다. 중간점검을 수정할 수 없습니다.");
			return;
		}

		//validation
		if(formValidationCheck("rs0801MsaveForm"))
    		return;

		var itemsG = AUIGrid.getGridData("#grid2_rs0801M");
		if(itemsG.length <= 0) {
			alert("표준품을 추가해주세요.");
			return;
		}

		if(!confirm("저장하시겠습니까?"))
			return;

		var data = $('#rs0801MsaveForm').serializeFormJSON();
		data.addRfsdLst = itemsG;
		data.chckId = '${session.userId}';

		fileObj.callBack = function(){rs0801Msave(data, 1);}
		fileObj.startUpload();
	});
	//승인요청
	$('#rs0801Mbtn05').click(function(){
		//저장이 되어 있는지 확인
		if(fnIsEmpty($.trim($('#rs0801MsaveForm').find('#rfsdChckIdx').val()))) {
			alert("승인요청은 중간점검 저장 후 가능합니다.");
			return;
		}
		//기술책임자 확인여부
		if(fnIsEmpty($.trim($('#rs0801MsaveForm').find('#skilId').val()))) {
			alert("기술책임자를 선택해주십시오");
			return;
		}

		//승인여부 확인을 위해서 DB를 조회해야 할까?
		var st = $('#rs0801MsaveForm').find('#state').val();
		if(st == "L33001") {
			alert("승인요청중입니다.");
		} else if(st == "L33002")
			alert("승인이 완료되었습니다.");
		else {
			//승인요청
			if(!confirm("승인요청은 변경된 내용을 저장하지 않습니다.\n승인요청하시겠습니까?"))
				return;

			var data = $('#rs0801MsaveForm').serializeFormJSON();
			data.chckId = '${session.userId}';
			data.state = 'L33001'; //요청

			rs0801Msave(data, 2);
		}
	});
}
//표준품 조회 팝업 리턴
function getRfsdReturnValue(items) {
	AUIGrid.setGridData("#grid2_rs0801M", items);
}
</script>
<div id="subWrap">
	<article class="subConStit">
		<h6>표준품 중간점검 조회</h6>
		<div class="tbBtnBox">
			<button type="button" id="rs0801Mbtn01" class="tbBtn">조회</button>
			<button type="button" id="rs0801Mbtn04" class="tbBtn">중간점검추가</button>
		</div>
	</article>
	<form id="rs0801MsearchForm" name="rs0801MsearchForm" onsubmit="return false;">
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
	<div id="grid_rs0801M" class="gridResize"></div>
	<div id="rs0801MsaveDiv">
		<article class="subConStit">
			<h6>중간점검 상세</h6>
			<div class="tbBtnBox">
				<button type="button" id="rs0801Mbtn02" class="tbBtn">저장</button>
				<button type="button" id="rs0801Mbtn03" class="tbBtn">표준품추가</button>
				<button type="button" id="rs0801Mbtn05" class="tbBtn">승인요청</button>
			</div>
		</article>
		<form id="rs0801MsaveForm" name="rs0801MsaveForm" onsubmit="return false;">
			<input type="hidden" id="rfsdChckIdx" name="rfsdChckIdx"/>
			<input type="hidden" id="state" name="state"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="wd10p ensTh">제목</th>
					<td>
						<input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
					</td>
					<th class="wd10p ensTh">결과</th>
					<td class="wd60">
						<input type="text" id="chckRst" name="chckRst" class="wd100p inputCheck"/>
					</td>
					<th class="wd10p ensTh">점검일</th>
					<td class="wd80">
						<div class="dateBox"><input type="text" id="chckDt" name="chckDt" class="inputCheck"/></div>
					</td>
					<th class="wd10p">기술책임자</th>
					<td class="wd80">
						<select id="skilId" name="skilId" class="wd100p"></select>
					</td>
				</tr>
			</table>
			<div id="grid2_rs0801M" class="gridResize"></div>
			<div class="conLine wd100p mgT5" id="rs0801MfileDiv">
				<input type="hidden" id="fileId" name="fileId"/>
				<input type="hidden" id="fileSe" name="fileSe" value="RS08"/>
				<div id="fileuploader">파일추가</div>
				<div id="fileuploaderOutput"></div>
			</div>
		</form>
	</div>
	<div id="popDiv"></div>
</div>