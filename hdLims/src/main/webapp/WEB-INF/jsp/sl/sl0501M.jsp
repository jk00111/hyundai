<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
<!--
.conBox01 {width:100%; height:700px; position:relative;}
.gd_w45p { width:45%; float:left; }
.gd_w45p:last-child { float:right; }
.gd_w45p table { width:100%; }
.w10p { width:10%; float:left; text-align:center; margin-top:140px; }
-->
</style>
<script type="text/javascript">

$(document).ready(function() {
	initGrid01();
	initGrid02();
	initGrid03();
    btnEvent();
});

// 그리드 초기세팅
function initGrid01(){
	var columnLayout01 = [
	                    { dataField : "testitmCd",     headerText : "시험항목코드", visible : false},
	                    { dataField : "korNm",         headerText : "한글명", style : "tbLft"} ,
	                    { dataField : "engNm",         headerText : "영문명", style : "tbLft"} ,
	                    { dataField : "abrv",          headerText : "약어", style : "tbLft"} ,
	                    { dataField : "itmFee",        headerText : "항목수수료", visible : false} ,
	                    { dataField : "testitmNm",     headerText : "시험항목명", visible : false} ,
	                    { dataField : "useYn",         headerText : "사용여부", visible : false} ,
	                    { dataField : "ncknm",         headerText : "이명", visible : false} ,
	                    { dataField : "testitmLclasCd",headerText : "시험항목대분류코드", visible : false} ,
	                    { dataField : "testitmMlsfcCd",headerText : "시험항목중분류코드", visible : false} ,
	                    { dataField : "lKorNm",        headerText : "대분류한글명", visible : false} ,
	                    { dataField : "mKorNm",        headerText : "중분류한글명", visible : false} ,
	                    { dataField : "remnMttrDfn",   headerText : "잔류물질정의", visible : false}
	                   ];

	// 권한그룹 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
    });

	AUIGrid.bind(myGridID01, "selectionChange", function(event) {
		var selectedItems = event.selectedItems;
		var rowInfo = selectedItems[0];
		fn_search_grid("sl/slTestMthSelect.lims","searchForm2", "#grid_wrap02");
		fn_form_bind("saveForm", rowInfo.item);
		fn_search_grid("sl/slTestMthSelectItm.lims","saveForm", "#grid_wrap03");
	});

}

function initGrid02(){
	//메뉴 목록
	//var myGridID02 = null;

	//메뉴 목록 컬럼 레이아웃
	var columnLayout02 = [
		{ dataField : "testMthNm", headerText : "시험방법명", width : 140, style : "tbLft" },
		{ dataField : "testMthIdx", headerText : "시헝방법idx", width : 140, visible : false },
		{ dataField : "quotSpec", headerText : "인용규격", style : "tbLft"}
	];

	// 메뉴 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		editable : true,
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
    });

}

function initGrid03(){
	//메뉴 목록
	//var myGridID03 = null;

	//권한별 메뉴 목록 컬럼 레이아웃
	var columnLayout03 = [
		{ dataField : "testMthNm", headerText : "시험방법명", width : 140, style : "tbLft" },
		{ dataField : "testMthIdx", headerText : "시헝방법idx", width : 140, visible : false },
		{ dataField : "testitmCd", headerText : "시험항목코드", width : 140, visible : false },
		{ dataField : "quotSpec", headerText : "인용규격", style : "tbLft"}
	];

	// 권한별 메뉴 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		softRemovePolicy : "exceptNew"
    });

}

function btnEvent(){
    //시험항목목록 조회
    $('#sl05BtnSelect').click(function() {
    	fn_search_grid("/cm13/selectListAnalysis.lims","searchForm", "#grid_wrap01");
    });

  	//전체시헝방법 조회
    $('#sl05BtnTestMth').click(function() {
    	fn_search_grid("sl/slTestMthSelect.lims","searchForm2", "#grid_wrap02");
    });

    // 항목시험방법 목록 추가
    $('#sl05Btn04').click(function() {
    	var checks = AUIGrid.getCheckedRowItems("#grid_wrap02");
    	var data = [];
    	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap01");
    	if(selectedItems <= 0){
    		alert('시험항목을 선택하세요.');
    	}else{
    		for(i in checks){
    			var temp = checks[i].item;
        		data.push(temp);
        	}
    		AUIGrid.addRow("#grid_wrap03", data, 'last');
    	}
    });

    //항목 시험방법 목록 삭제
	$('#sl05Btn05').click(function() {
		AUIGrid.removeCheckedRows("#grid_wrap03");
	});

	//항목 시험방법 목록 저장
	$('#sl05Btn06').click(function() {
		if(!confirm("저장하시겠습니까?"))
			return;

		var data = $("#saveForm").serializeFormJSON();
		var getGridData = AUIGrid.getGridData("#grid_wrap03");
		if(getGridData.length > 0)
			data.list = getGridData;
		data.testitmCd = saveForm.testitmCd.value;
		data.createId = saveForm.createId.value;
		if(data.list.length > 0){
			var saveType = fnAjaxAction2("sl/saveSlTestMthItem.lims", JSON.stringify(data), 'POST');
    		if(saveType > 0){
        		alert('저장되었습니다.');
        	}
    	}else{
    		alert('선택한 항목이 없습니다.');
    	}
		AUIGrid.setGridData("#grid_wrap02",[]);
		AUIGrid.setGridData("#grid_wrap03",[]);
		$('#saveForm')[0].reset();
		$('#sl05BtnSelect').click();
    });

}

</script>
<div id="subWrap">
<section class="conBox conBox01">
	<article class="subConStit">
	<h6>시험항목 목록</h6>
	<div class="tbBtnBox">
		<button id="sl05BtnSelect" class="tbBtn">조회</button>
	</div>
	</article>
	<form id="saveForm" onsubmit="return false;">
		<input type="hidden" id="testitmCd" name="testitmCd">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
	</form>
	<form id="searchForm" name="searchForm" onsubmit="return false;">
			<table class="tb02 mgT10 mgB20">
				<tr>
					<th>시험항목그룹</th>
					<td>
						<select id="testitmLclasCd" name="testitmLclasCd">
							<option value=''>전체</option>
							<c:forEach var="item" items="${itmGrpLst}" varStatus="status">
								<option value='<c:out value='${item.code}'/>'><c:out value='${item.codeName}'/></option>
							</c:forEach>
						</select>
					</td>
					<th>시험항목명</th>
					<td>
						<input type="text" id="korNm" name="korNm" >
					</td>
				</tr>
			</table>
	</form>
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>전체 시험방법</h6>
			<div class="tbBtnBox">
			<button id="sl05BtnTestMth" class="tbBtn">조회</button>
			</div>
		</article>
		<form id="searchForm2" onsubmit="return false;">
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="wd20p">시험방법명</th>
			    <td>
			    <input type="text" id="testMthNm" name="testMthNm" class="wd100p"/>
			    </td>
			     <th class="wd20p">인용규격</th>
			    <td>
			    <input type="text" id="quotSpec" name="quotSpec"  class="wd100p"/>
			    </td>
			  	</tr>
			</table>
		</form>
		<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>
	</div>

	<div class="w10p" style="width: 40px !important; display:block; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; ">
		<div id="tbBtnBox" style="width: 40px !important">
			<div>
				<div id="sl05Btn04" class="raBtn">></div>
			</div>
			<br>
			<div>
				<div id="sl05Btn05" class="raBtn"><</div>
			</div>
		</div>
	</div>

	<div class="gd_w45p">
		<article class="subConStit">
		<h6>항목 시험방법</h6>
		<div class="tbBtnBox">
			<button id="sl05Btn06" class="tbBtn">저장</button>
		</div>
		</article>
		<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"style="height:345px; "></div>
	</div>
	</section>
</div>