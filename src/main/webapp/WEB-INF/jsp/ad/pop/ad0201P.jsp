<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	initAd0201PopGrid();
	initAd0201PopBtn();

	//팝업 내부 그리드 초기 로드시 리사이즈
	$('.popContent').find('#grid_ad0201P').each(function(){
		AUIGrid.resize("#"+$(this).attr('id'), ($('.popContent').width()*0.40));
	});
	fnAd0201PSmpSearch("#grid_ad0201P");
});
function fnAd0201PSmpSearch (gridId) {
	var data = fn_search_grid_add("ad/selectPopSmpList.lims", gridId, {reqNo:'${ad01VO.reqNo}', itmCd:'${ad01VO.itmCd}', searchType:'${ad01VO.searchType}', fileIdDtl:'${ad01VO.fileIdDtl}'});
	if(data.length > 0) {
		AUIGrid.setGridData(gridId, data);
		if('${ad01VO.searchType}' !== "NEW") {
			AUIGrid.setCheckedRowsByValue(gridId, "diarFileYn", "Y");
			//체크박스 수정안되도록 막음 - 이미등록되어 있는 것들..
			$('input[type=checkbox]').each(function(){
				if($(this).prop('checked'))
					$(this).prop('disabled', true);
			});
		}
		$('#ad0201PfileForm').find('#fileId').val('${ad01VO.fileIdDtl}');
		initAdFile ("ad0201PfileForm");

		//fileReadonly
		if('${ad01VO.mState}' === "NOEDIT") {
			$("#ad0201PfileForm").find('.ajax-file-upload-progress').hide();
			$("#ad0201PfileForm").find('.ajax-upload-dragdrop').hide();      	// 파일추가 버튼
			$("#ad0201PfileForm").find('.ajax-file-upload-red').hide();  		// 삭제등 버튼
			$("#fileuploaderOutput").height(265);
		}
	}
}
function initAd0201PopGrid () {
	initMcrnDiarGird("#grid_ad0201P", 3);
}
function initAd0201PopBtn () {
	$('#ad0201Pop02Btn').click(function(){
		//시료목록 체크리스트 가져오기
		var checkItm = AUIGrid.getCheckedRowItems("#grid_ad0201P");
		if(checkItm.length <= 0) {
			alert("파일을 저장할 시료 목록을 체크해주세요");
			return;
		}

		if(!confirm("저장하시겠습니까?"))
			return;

		//저장진행
		fileObj.callBack = function(){fnAd0201Psave(checkItm);}
		fileObj.startUpload();
	});
}
function fnAd0201Psave(checkItm) {
	var chkList = [];
	for(var i in checkItm)
		chkList.push(checkItm[i].item);

	var param = {}
	param.uptDiarDtlList = chkList;
	param.fileId = $('#ad0201PfileForm').find('#fileId').val();
	var rSave = fnAjaxAction2("ad/updateAdItmDiarFileIdLst.lims", JSON.stringify(param), 'POST');
	if(rSave > 0) {
		//return값 전달 체크된 itmLst넘김, fileId값 넘김
		if(typeof popDiarFileSaveReturn === 'function'){
			popDiarFileSaveReturn({reqNo:'${ad01VO.reqNo}',itmCd:'${ad01VO.itmCd}'});
			$('#pop03Btn').click();
		}
	}
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd1000 hei390">
		<div class="conLine conLineBoxWdR3" style="margin-right: 1%">
			<article class="subConStit">
            	<h6>시료목록</h6>
            </article>
            <div id="grid_ad0201P"></div>
		</div>
		<div class="conLine conLineBoxWdR4">
			<form id="ad0201PfileForm" name="ad0201PfileForm" onsubmit="return false;">

				<article class="subConStit">
		        	<h6>분석일지 첨부</h6>
		       	</article>

				<div id="fileManageDiv">
					<input type="hidden" id="fileId" name="fileId"/>
			    	<input type="hidden" id="fileSe" name="fileSe" value="AD02"/>
					<div id="fileuploader">파일추가</div>
					<div id="fileuploaderOutput" style="/* border: solid 2px #2fa1d4; */overflow-x:hidden; overflow-y: auto;height: 220px;"></div>
				</div>
			</form>
			<article class="subConStit mgB0">
				<div class="tbBtnBox">
					<button type="button"  id="ad0201Pop02Btn"  class="tbBtn">저장</button>
					<input type="reset"    id="pop03Btn"  value="닫기">
				</div>
			</article>
		</div>
	</div>
</section>