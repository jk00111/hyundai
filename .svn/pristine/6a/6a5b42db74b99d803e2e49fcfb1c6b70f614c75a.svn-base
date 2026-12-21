<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 탭 메뉴 부분 시작 -->
<div id="subWrap">
<article class="subConStit">
	<h6>연구원목록</h6>
	<div class="tbBtnBox">
		<button id="mg01BtnSearch" class="tbBtn">조회</button>
	</div>
</article>
	<form id="SearchForm">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd8p">성명</th>
	    <td>
	    	<input type="text" id="userNm" name="userNm" class="wd100p" value="${session.userNm}"/>
	    </td>
	    <th class="wd8p">사번</th>
	    <td>
	    	<input type="text" id="userId" name="userId" class="wd100p"  value="${session.userId}"/>
	    </td>
	    <th class="wd8p">부서</th>
	    <td>
	    	<input type="text" id="deptNm" name="deptNm" class="wd100p" disabled="disabled" value="${session.deptNm}"/>
	    	<!-- <input type="text" id="rsfcNm" name="rsfcNm" class="wd100p" disabled="disabled"/>  -->
	    </td>
	    </tr>
	</table>
	</form>
		<div id="grid_wrap" class="gridResize "></div>
			<div id="subTab" class="tab tab01 mgT10">
				<ul>
					<li id="subTab_menu1" class="port_back tab_menu">기본정보</li>
					<li id="subTab_menu2" class="tab_menu">직무인증및자격인증</li>
					<!-- <li id="subTab_menu3" class="tab_menu">직무기술서</li> -->
					<li id="subTab_menu4" class="tab_menu">교육이수</li>
					<li id="subTab_menu5" class="tab_menu">숙련도</li>
				</ul>
			</div>
<!-- 탭 메뉴 부분 끝 -->

<!-- 탭 컨텐츠 부분 시작 -->
<article id="subTab_list" class="tab_list">
	<div id="tab_sub1" class="tab_sub"></div>
	<div id="tab_sub2" class="tab_sub"></div>
	<!-- <div id="tab_sub3" class="tab_sub"></div> -->
	<div id="tab_sub4" class="tab_sub"></div>
	<div id="tab_sub5" class="tab_sub"></div>
</article>
</div>
<script type="text/javascript">
var userCd;
$(document).ready(function(){

	var rsfcSe = '${session.rsfcSe}';

	//L30001:직원 / L30002:기술책임자 / L30003:품질책임자/L30004:소장 /L30005:퇴사자
	$('#userId').prop('readonly', true);
	$('#userNm').prop('readonly', true);

	if(rsfcSe == "L30002" || rsfcSe == "L30003" || rsfcSe == "L30004" || rsfcSe == "L30005" ){
		$('#userId').prop('readonly', false);
		$('#userNm').prop('readonly', false);
		$('#userId').val("");
		$('#userNm').val("");
	}
	// "/mg/mg0103M.lims", 직무기술서 탭 숨기기
	fn_tab('#subTab', 0, ["/mg/mg0101M.lims", "/mg/mg0102M.lims", "/mg/mg0104M.lims", "/mg/mg0105M.lims",],
			function(){
				setGrid();
			});
	initGrid();
	btnEvent()
	$('#mg01BtnSearch').click();

});
function initGrid(){
	var columnLayout = [
					{ dataField : "userCd", headerText : "사용자코드", width : 140,visible : false},
					{ dataField : "code", headerText : "직책코드", width : 140,visible : false},
					{ dataField : "rsfcNm", headerText : "직책", width : 80, visible: false},
					{ dataField : "rsfc", headerText : "직무명", width : 140},
	            	{ dataField : "userId", headerText : "사번", width : 100 },
	            	{ dataField : "userNm", headerText : "이름"},
	            	{ dataField : "sexMw", headerText : "성별",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "M") {
	            				return "남";
	            			} else if(value == "W") {
	            				return "여";
	            			}
	            			return value;
	            		}},
	            	{ dataField : "positionname", headerText : "직위"},
	            	{ dataField : "deptname", headerText : "부서", width : 140, style : "tbLft" },
	            	{ dataField : "acad", headerText : "최종학력"},
	            	{ dataField : "major", headerText : "전공", width : 140 },
	            	{ dataField : "joincDt", headerText : "입사일"},
	            	{ dataField : "brtdDt", headerText : "생년월일"},
	            	{ dataField : "cfNo", headerText : "인증번호"}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap", "cellClick", function(event) {
    	$('#ar01InfoForm')[0].reset();
		fn_form_bind("ar01InfoForm", event.item);
		userCd = ar01InfoForm.userCd.value;

		setGrid();

		fn_search_grid_data("/mg/crqfSelect.lims", "#grid_wrap01", {userCd:userCd});
    	var data = fnAjaxAction("mg/mgLabUserRsfcSelectMaster.lims", {userCd:userCd});
		fn_form_bind("saveForm02", data);

    });
}
function btnEvent(){

    //조회
    $('#mg01BtnSearch').click(function() {

    	//var rsfcData = fnAjaxAction("mg/selectRsfcData.lims", {userId:"${session.userId}"});
    	//var rsfcData = fnAjaxAction2("mg/selectRsfcData.lims", JSON.stringify({userId:"${session.userId}"}), 'POST');
    	//alert(rsfcData);
    	//var rsfcData = fnAjaxAction("/mg/selectRsfcData.lims",{userId:"${session.userId}"});
    	//alert(rsfcData);
    	//fn_form_bind("SearchForm", rsfcData);

		//fn_form_bind("SearchForm", rsfcData);


    	var data = $("#SearchForm").serializeFormJSON();
    	//alert( JSON.stringify(data));
    	fn_search_grid_data("/mg/labUserSelect.lims", "#grid_wrap", data);
    });
}

function setGrid(){
	fn_search_grid_data("/mg/careSelect.lims", "#grid_wrap02", {userCd:userCd});
	fn_search_grid_data("/mg/rsfcDtlSelectMaster.lims", "#grid_wrap03", {userCd:userCd});
	fn_search_grid_data("/mg/gmEdmnSelectMaster.lims", "#grid_wrap04", {userCd:userCd});
	fn_search_grid_data("/mg/gmCmskSelectMaster.lims", "#grid_wrap05", {userCd:userCd});
}
</script>