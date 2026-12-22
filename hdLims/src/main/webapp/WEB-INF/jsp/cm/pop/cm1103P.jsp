<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd60p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>연구소 사용자 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
		<input type="hidden" id="submitAllYn" name="submitAllYn" value="<c:out value='${submitAllYn}'/>" >
			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="userNm" name="userNm" class="wd200"/>
		    </td>
		</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>연구소 사용자 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn"  class="tbBtn">선택</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {
	$('.popContent').css('left',"190px");
	initGrid();
	initEvent();
});


function initGrid(){
	var columnLayout = [
	                    { dataField : "userCd",        headerText : "사용자코드", visible : false} ,
	                    { dataField : "userId",        headerText : "사용자ID"} ,
	                    { dataField : "labSeYn",       headerText : "연구소구분YN_Y연구소", visible : false} ,
	                    { dataField : "labDeptCd",     headerText : "연구소부서코드", visible : false} ,
	                    { dataField : "userNm",        headerText : "사용자명"}
	];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop02Btn').click();
	});
}
function initEvent(){
	var submitAllYn = $('#SearchForm').find('#submitAllYn').val();
	//조회
	$('#pop01Btn').click(function() {
		var data = $("#SearchForm").serializeFormJSON();

    	//fn_search_grid_data("/ar01/selectListReq.lims", "#popGrid_wrap", data);
    	fn_search_grid("/cm/selectListLabUser.lims", "SearchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {userId:selectedItems[0].item.userId
					,userNm:selectedItems[0].item.userNm
					,userCd:selectedItems[0].item.userCd
					,rsfc:'${mg01VO.rsfc1}'};

				getReturnValueLab(returnValue, submitAllYn);

			$('#pop03Btn').click();
		}
	});
}
</script>
<!-- 팝업 wrap 끝 -->
</section>



