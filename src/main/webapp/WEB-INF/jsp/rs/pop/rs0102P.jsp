<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initBtn();

	//기본 검색되도록
	searchGridRs0102P('#grid_rs0102P');
});
function initGrid() {
	//칼럼 레이아웃 작성
	var columnLayout = [{
		dataField : "userId",
		headerText : "사용자아이디",
		width:"25%",
		style: "tbLft"
	},{
		dataField : "userNm",
		headerText : "사용자명"
	},{
		dataField : "rsfcSe",
		headerText : "직책코드",
		visible : false
	},{
		dataField : "rsfcNm",
		headerText : "직책",
		style: "tbLft"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"사용자 목록이 없습니다."
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_rs0102P", columnLayout, auiGridProps);
	AUIGrid.resize("#grid_rs0102P", $('.popContent').width(), $('.popContent').height()-100);

	AUIGrid.bind("#grid_rs0102P", "cellDoubleClick", function( event ) {
		if(event.item == null || event.item.length <= 0){
			alert("선택된 데이터가 없습니다.");
			return;
		}
		var returnValue = {userId:event.item.userId,userNm:event.item.userNm, saveType:'${rs01VO.saveType}'};
		if(typeof getUserReturnValue === 'function')
			getUserReturnValue(returnValue);
		$('#pop03Btn').click();
	});
}
function initBtn () {
	//검색
	$('#rs0102Pbtn01').click(function(){
		searchGridRs0102P('#grid_rs0102P');
	});
	//선택
	$('#rs0102Pbtn02').click(function(){
		var selectedItems = AUIGrid.getSelectedItems("#grid_rs0102P");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		} else {
			var returnValue = {userId:selectedItems[0].item.userId,userNm:selectedItems[0].item.userNm,saveType:'${rs01VO.saveType}'};
			if(typeof getUserReturnValue === 'function')
				getUserReturnValue(returnValue);
			$('#pop03Btn').click();
		}
	});
}
function searchGridRs0102P (grid) {
	fn_search_grid("rs/selectRs0102Plist.lims", "rs0102Pform", grid);
}
</script>
<section class="popupWrap">
	<div class="popup popContent wd65p hei450">
		<div id="popContent">
			<article class="subConStit">
			<h6>연구원 목록</h6>
			<div class="tbBtnBox">
				<button id="rs0102Pbtn01" class="tbBtn">조회</button>
				<button id="rs0102Pbtn02" class="tbBtn">선택</button>
				<input type="reset" id="pop03Btn" value="취소">
			</div>
			</article>
			<form id="rs0102Pform">
				<input type="hidden" id="rsfcSe" name="rsfcSe" value="${rs01VO.rsfcSe}"/>
				<table class="tb02 mgT5 mgB5">
					<tr>
				    <th>연구원명</th>
				    <td>
				    	<input type="text" id="userNm" name="userNm"></input>
				    </td>
				    </tr>
				</table>
			</form>
			<div id="grid_rs0102P" class="w100p"></div>
		</div>
	</div>
</section>