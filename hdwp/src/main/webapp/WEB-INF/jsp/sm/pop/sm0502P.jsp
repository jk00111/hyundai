<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>브랜드마스터관리</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript">
//칼럼 레이아웃 작성
var columnLayout = [
                    { dataField : "brandCd",     headerText : "코드" ,width : 50 , editable:false} ,
                    { dataField : "brandNm",     headerText : "브랜드명"   },
                    { dataField : "delYn",       headerText : "사용여부"   ,width : 70 }
];

//그리드 생성 후 해당 ID 보관 변수
var myGridID;

$(document).ready(function() {
	$("#detailDiv").hide();
	jsonComboForm("delYn", "ALL", null, "brandSeachForm");
	initGrid();
	initEvent();

	if("${session.roleNo}" != "1")
		$("#sm0502Btn02").hide();
});

//그리드 초기세팅
function initGrid(){
	// 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

    AUIGrid.bind(myGridID, "selectionChange", function(event) {

		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("detailForm", rowInfo.item);
		//$('#detailForm').find("input:checkBox[name='delYn']").prop('checked', true);
		$("#detailDiv").show();
	});
}

//이벤트 추가
function initEvent(){
	//조회
    $('#sm0502Btn01').click(function() {
    	searchGrid(myGridID);
    	$("#detailDiv").hide();
    });

    //신규
    $('#sm0502Btn02').click(function() {
    	$("#detailDiv").show();
    	$('#detailForm').find('#brandCd').val('');
    	$('#detailForm').find('#brandNm').val('');
    	$('#detailForm').find('#delYn').click();
    });

  	//checkBox
    $('#detailForm').find('#delYn').click(function() {
    	if($(this).is(":checked")){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
    });

    //저장
    $('#sm0502Btn03').click(function() {
    	if(formValidationCheck("detailForm")){
    		return;
    	}else{
    		var data = $("#detailForm").serializeFormJSON();
    		if(fnIsEmpty(data.delYn)){
    			data.delYn = 'N';
    		}
        	var saveType = fnAjaxAction("saveBrand.hdwp", data);
        	if(saveType.exception) {
        		alert("저장실패");
        	} else {
        		alert("저장되었습니다");
        		if(saveType == 1){
        			searchGrid(myGridID);
        		}else if(saveType == 2){
        			// 현재 선택행에 수정 적용
        			// 지정한 item 을 현재행(selectedIndex)에 업데이트함.
        			var item = data;
        			AUIGrid.updateRow(myGridID, item, "selectedIndex");
        		}
        	}
    	}
    });

    //선택
    $('#sm0502Btn04').click(function(){
    	var selectedItems = AUIGrid.getSelectedItems(myGridID);
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else{

			var brandNm = $('#detailForm').find('#brandNm').val();
			var brandCd = $('#detailForm').find('#brandCd').val();
			var delYn = $('#detailForm').find('#delYn').val();

			if(delYn == 'N'){
				alert('사용여부가 "Y"인 행을 선택하세요.');
			}else{
				$(opener.document).find('#detailForm').find('#brandNm').val(brandNm);
				$(opener.document).find('#detailForm').find('#brandCd').val(brandCd);
				window.close();
			}
		}
		//$("#brandCd", opener.document).val('');
    });

 	// 엔터키 눌렀을 경우
	$("form[name=brandSeachForm] input").keypress(function(e) {
		if ((e.which && e.which == 13)
				|| (e.keyCode && e.keyCOde == 13)) {
			searchGrid(myGridID);
		}
	});


}

//Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("selectBrandList.hdwp", "brandSeachForm", grid);
};

</script>
 <!--[if lt IE 9]>
  <script src="js/html5shiv.js"></script>
  <script src="js/PIE.js"></script>
  <script src="js/respond.min.js"></script>
  <script src="https://css3-mediaqueries-js.googlecode.com/svn/trunk/css3-mediaqueries.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE8.js"></script>
  <script src="http://ie7-js.googlecode.com/svn/version/2.1(beta4)/IE9.js"></script>
  <![endif]-->

</head>
<body>


<div class="subPopInner subPopInner01">

<article class="subConStit">
<h6>브랜드마스터관리</h6>
<div class="tbBtnBox">
	<button id="sm0502Btn01" class="tbBtn">조회</button>
	<button id="sm0502Btn02" class="tbBtn">신규</button>
</div>
</article>

<form id="brandSeachForm" name="brandSeachForm" onsubmit="return false;">
<table class="tb02 mgT20 mgB20">
	<tr>
    <th>브랜드명</th>
    <td>
    	<input type="text" id="brandNm" name="brandNm" class="wd200"/>
    </td>
    <th>사용여부</th>
    <td>
    	<select id="delYn" name="delYn" class="wd200"></select>
    </td>
  	</tr>
</table>
</form>

<article class="subConStit">
<h6>브랜드 목록</h6>
</article>

<div id="grid_wrap" class="sub_blue_01 w100p"></div>

<div class="sub_blue_01 w100p" id="detailDiv">
	<article class="subConStit">
		<h6>브랜드정보</h6>
	</article>
	<form id="detailForm" onsubmit="return false;">
		<input type="hidden" id="brandCd" name="brandCd" class="wd200"/>
		<table class="tb02 mgT20 mgB20">
			<tr>
		    <th>브랜드명</th>
		    <td>
		    	<input type="text" id="brandNm" name="brandNm" class="wd200"/>
		    </td>
		    <th>사용여부</th>
		    <td>
				<input type="checkbox" id="delYn" name="delYn" class="wd200"/>
			</td>
		    </tr>
		</table>
	</form>

	<article class="subConStit">
	<div class="tbBtnBox">
		<button type="submit" id="sm0502Btn03" class="tbBtn">저장</button>
		<button type="button" id="sm0502Btn04" class="tbBtn">선택</button>
	</div>
	</article>

</div>

	</div>

</body>