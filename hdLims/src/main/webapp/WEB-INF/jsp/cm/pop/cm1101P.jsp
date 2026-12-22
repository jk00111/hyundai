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
				<button type="button"  id="pop04Btn" class="tbBtn" >삭제</button>
			</div>
		</article>
		<form id="searchForm" name="searchForm">
			<input type="hidden" id="openMenu" name="openMenu" class="wd200" value="<c:out value='${openMenu}'/>" />
			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="userNm" name="userNm" class="wd200" onkeyup="enterkey();"/>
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
//엔터키 이벤트
function enterkey(){
	if(window.event.keyCode == 13){
		$('#pop01Btn').click();
	}
}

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
		selectedLab();
	});
}
function initEvent(){

	//조회
	$('#pop01Btn').click(function() {
		var data = $("#searchForm").serializeFormJSON();
    	fn_search_grid("/cm/selectListLabUser.lims", "searchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		selectedLab();
	});

	//삭제
	$('#pop04Btn').click(function() {
		deletedLab();
	});
}

function selectedLab(){
	var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
	if(selectedItems == ''){
		alert('선택된 행이 없습니다.');
	}else {

		var returnValue = {
			  userId:selectedItems[0].item.userId
		    , userNm:selectedItems[0].item.userNm
			, userCd:selectedItems[0].item.userCd
			, rsfc:'${mg01VO.rsfc1}'
		};

		var openMenu = $("#searchForm").find('#openMenu').val();
		if(openMenu == 'main'){
			getRtvLab(returnValue);
		}else{
			getReturnValueLab(returnValue);
		}
		$('#pop03Btn').click();
	}
}
function deletedLab(){
	var returnValue = {
		  userId:null
	    , userNm:null
		, userCd:null
		, rsfc:'${mg01VO.rsfc1}'
	};

	var openMenu = $("#searchForm").find('#openMenu').val();
	if(openMenu == 'main'){
		getRtvLab(returnValue);
	}else{
		//alert(1);
		getReturnValueLab(returnValue);
	}
	$('#pop03Btn').click();

}
</script>
<!-- 팝업 wrap 끝 -->
</section>



