<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P05"});
	initGrid();
	btnEvent();
	initSearch(brofcLst);

	$('#ra04Btn01').click();
});

//검삭 폼 세팅
function initSearch(brofcLst){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#searchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#searchForm').find('#reqDtEnd').val(fnGetToday(-1,0));
	var reqStateLst = [
	                     {code:"A",codeName:"의뢰"},
	                     {code:"B",codeName:"결과완료"}
	                   ];
	jsonComboForm("reqState", "NULL", "ALLNAME","searchForm", reqStateLst);
	jsonComboForm("brofc", "${userInfoVO.brofc}", "ALLNAME" ,"searchForm", brofcLst); //점





	var labSeYn = '${userInfoVO.labSeYn}';
	//var releNo = '${session.roleNo}';

	//전체 조회권한
	var aRoleNo = Number('${session.roleNo}');
	var allRole = false;
	if(aRoleNo >= 2 && aRoleNo <= 15){
		allRole = true;
	}
	if('${session.labSeYn}' == 'Y'){
		allRole = true;
	}
	if(allRole){
		$('#searchForm').find('#brofc').prop('disabled', false);
	}else{
		//$('#searchForm').find('#brofc').prop('disabled', true);
		$('#searchForm').find('select[name=brofc] option').not(":selected").attr('disabled', 'disabled').prop('disabled', true);
	}








}

// 그리드 초기세팅
function initGrid(){

	var reqGridId = "#grid_wrap";
	var smpGridId = "#grid_wrap02";
	var itmGridId = "#grid_wrap03";
	var iconSearch = "../../../img/search.png";

	//칼럼 레이아웃 작성
	var columnLayout = [
						{ dataField : "reqBrofcNm",    headerText : "점명", width : 80} ,
						{ dataField : "reqDt",         headerText : "의뢰일자", width : 80} ,
						{ dataField : "reqNo",         headerText : "의뢰번호", width : 80} ,
						{ dataField : "reReqIdx",      headerText : "재검번호", width : 80, cellMerge : true} ,
						{ dataField : "reqTitle",      headerText : "의뢰제목",style:"tbLft"} ,
						{ dataField : "entpNm",        headerText : "업체명", width : "7%", style : "tbLft"} ,
						{ dataField : "reqDeptNm",     headerText : "의뢰부서", width : 80, style : "tbLft"} ,
						{ dataField : "reqUserNm",     headerText : "의뢰담당자", width : 80} ,
						{ dataField : "smpTot",        headerText : "총(건)", width : 80} ,
						{ dataField : "notJdgSmpCnt",  headerText : "부적합(건)", width : 80,
							styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			        			if(Number(value) == 0) {
			        				return "my-cell-style2";
			        			}
			        			return "my-cell-style1";
			        		}
						} ,
						{ dataField : "reqState",      headerText : "진행상황", width : 80}

	];

	var cl02 = [
	            { dataField : "reqNo",         headerText : "의뢰번호", editable:false, visible : false} ,
	            { dataField : "smpNo",         headerText : "시료번호", editable:false, width : 80} ,
	            { dataField : "smpNm",         headerText : "시료명", style : "tbLft"} ,
	            { dataField : "prdlstNm",      headerText : "유형",  editable: false} , //식약처유형명
	            { dataField : "pBrandMstNm",   headerText : "브랜드명", visible : false, width : "7%", style : "tbLft"} ,
	            { dataField : "aPrcplantNm",   headerText : "가공장명", visible : false, width : 120, style : "tbLft"} ,
	            { dataField : "aSlthuNm",      headerText : "도축장명", visible : false, width : 120, style : "tbLft"} ,
	            { dataField : "smpJdgNm",      headerText : "판정",
	            	styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
	        			if(value == "적합") {
	        				return "my-cell-style2";
	        			}
	        			return "my-cell-style1";
	        		}
	            },
	            { dataField : "shlifeDt",      headerText : "유통기한", visible : false, width : 120,
	              dataType : "date", formatString : "yyyy년 mm월 dd일"
	            } ,
	            { dataField : "packDt",        headerText : "제조일/포장일", visible : false, width : 120,
	              dataType : "date", formatString : "yyyy년 mm월 dd일"
	            } ,//제조포장일
	            { dataField : "aIdntfcNo",     headerText : "개체이력번호", visible : false} ,
	            { dataField : "pItemMnftNo",   headerText : "품목제조신고/보고번호", visible : false, width : 150} , //품목제조신고보고번호
	            { dataField : "fFarmPlantNm",  headerText : "농장명", visible : false, style : "tbLft"} ,
	            { dataField : "fMkerNm",       headerText : "생산자명", visible : false} ,
	            { dataField : "fEcoYn",        headerText : "친환경여부", visible : false} , //F친환경여부YN_Y친환경
	            { dataField : "fTrtmtCrtfcNo", headerText : "취급자인증번호", visible : false} ,
	            { dataField : "fMakerCrtfcNo", headerText : "생산자인증번호", visible : false} ,
	            { dataField : "mFarmFishNm",   headerText : "양식장명", visible : false, style : "tbLft"} ,
	            { dataField : "aEcoYn",        headerText : "친환경여부", visible : false} , //A친환경여부YN_Y친환경
	            { dataField : "aTrtmtCrtfcNo", headerText : "취급자인증번호", visible : false} ,
	            { dataField : "aMakerCrtfcNo", headerText : "생산자인증번호", visible : false} ,
	            { dataField : "smpQy",         headerText : "시료량", width:100} ,
	            { dataField : "smpRm",         headerText : "비고", style : "tbLft"}
	   ];

	var cl03 = [
				{ dataField : "reqNo",         headerText : "의뢰번호", editable:false, visible : false} ,
				{ dataField : "smpNo",         headerText : "시료번호", editable:false, visible : false} ,
				{ dataField : "itmSeq",        headerText : "항목순번", editable:false, visible : false} ,
				{ dataField : "repsItmCd",     headerText : "대표시험항목코드", visible : false} ,
				{ dataField : "repsItmNm",     headerText : "항목명", editable:false, style : "tbLft"} , //대표시험항목명
				{ dataField : "dtlItmYn",      headerText : "상세시험험항목존재여부YN_N없음", visible : false} ,
				{ dataField : "itmCd",         headerText : "시험항목코드" , visible : false} ,
				{ dataField : "itmNm",         headerText : "세부항목", editable:false, style : "tbLft"} , //시험항목명
				{ dataField : "specVal",       headerText : "기준값"} , //기준규격
				{ dataField : "jdgFomNm",      headerText : "결과유형"},
				{ dataField : "rstVal",        headerText : "결과값"},
				{ dataField : "itmJdgNm",      headerText : "판정",
					styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
	        			if(value == "적합") {
	        				return "my-cell-style2";
	        			}
	        			return "my-cell-style1";
	        		}
				}
	           ];

	AUIGrid.create(reqGridId, columnLayout, {
    	selectionMode : "multipleRows",
		noDataMessage:"조회 목록이 없습니다.",
	    rowNumHeaderText:"번호",
	    enableCellMerge : true,
	    height:gridHeight("grid_wrap")
    });

 	AUIGrid.create(smpGridId, cl02, {
    	selectionMode : "multipleRows",
		noDataMessage:"조회 목록이 없습니다.",
	    rowNumHeaderText:"번호",
	    height:gridHeight("grid_wrap")
    });

 	AUIGrid.create(itmGridId, cl03, {
    	selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
	    rowNumHeaderText:"번호",
	    height:gridHeight("grid_wrap")
    });

 	//의뢰선택
 	AUIGrid.bind(reqGridId, "cellClick", function( event ) {
 		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
	    fn_search_grid_data("ra/selectListSmpRst.hdwp", smpGridId , {reqNo:items.reqNo});
	    smpLayout(items.sampleInfoSe);
	    AUIGrid.setGridData(itmGridId, []);

 	});

 	//시료선택
 	AUIGrid.bind(smpGridId, "cellClick", function( event ) {
 		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
	    fn_search_grid_data("ra/selectListItmRst.hdwp", itmGridId , {reqNo:items.reqNo, smpNo:items.smpNo});
 	});

}

function btnEvent(){
    //조회
    $('#ra04Btn01').click(function() {
    	searchGrid("#grid_wrap");
    });

    //분석의견 팝업
    $('#ra04Btn02').click(function() {

    	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
		}else{
			gfncShowWindow("ra/ra0401P.hdwp?"+$.param(selectedItems[0].item),"분석의견",800,650,"scrollbars=yes, location=no", null);
		}

    });
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	//var brofcVal = $('#searchForm').find('#brofc').val();
	//var labSeYn = '${userInfoVO.labSeYn}';
	//var releNo = '${session.roleNo}';
	//alert(brofcVal);
	fn_search_grid("ra/selectListReqRst.hdwp", "searchForm", grid);
/*
	if(brofcVal == ""){
		if("Y" == labSeYn || releNo == 2 || releNo == 3){
			fn_search_grid("ra/selectListReqRst.hdwp", "searchForm", grid);
		}else{
			alert("조회권한이 없습니다.");
		}
	}else{
		fn_search_grid("ra/selectListReqRst.hdwp", "searchForm", grid);
	}
	*/

};

//시료정보구분 변경
function smpLayout(smpVal){
	var showCol = [];
	var hideCol = [];

	var a = ["prdlstNm","pBrandMstNm", "shlifeDt","packDt","pItemMnftNo","pLabelReqYn"];
	var b = ["fFarmPlantNm", "fMkerNm","fEcoYn","fTrtmtCrtfcNo","fMakerCrtfcNo"];
	var c = ["mFarmFishNm"];
	var d = ["aPrcplantNm", "aSlthuNm", "shlifeDt","packDt", "aIdntfcNo","fEcoYn", "fTrtmtCrtfcNo","fMakerCrtfcNo"];
	switch(smpVal){
		case "L05001":
			showCol = a;
			hideCol = b.concat(c,d);
			break;
		case "L05002":
			showCol = b;
			hideCol = a.concat(c,d);
			break;
		case "L05003":
			showCol = c;
			hideCol = a.concat(b,d);
			break;
		case "L05004":
			showCol = d;
			hideCol = a.concat(b,c);
			break;
		default:break;
	}
	AUIGrid.hideColumnByDataField("#grid_wrap02", hideCol );
	AUIGrid.showColumnByDataField("#grid_wrap02", showCol );

}

</script>

<div id="subWrap">
	<article class="subConStit">
		<h6>의뢰 조회</h6>
		<div class="tbBtnBox">
			<button id="ra04Btn01" class="tbBtn">조회</button>
			<button id="ra04Btn02" class="tbBtn">분석의견조회</button>
		</div>
	</article>

	<form id="searchForm">
		<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd8p">해당점</th>
				<td class="wd12p">
					<select id="brofc" name="brofc"></select>
				</td>
				<th class="wd8p">의뢰일</th>
				<td >
					<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
				    <span class="mgL5 mgR5"> ~ </span>
				    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
				</td>
				<th class="wd8p">진행상황</th>
				<td >
					<select id="reqState" name="reqState"></select>
				</td>
			</tr>
			<tr>
				<th>의뢰번호</th>
				<td class="wd12p">
					<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
				</td>
				<th>의뢰제목</th>
				<td >
					<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
				</td>
				<th>업체명</th>
				<td >
					<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
				</td>
			</tr>
		</table>
	</form>

	<div id="grid_wrap" class="w100p gridResize"></div>

	<article class="subConStit">
		<h6>시료 조회</h6>
	</article>

	<div id="grid_wrap02" class="w100p gridResize"></div>

	<article class="subConStit">
		<h6>항목 조회</h6>
	</article>

	<div id="grid_wrap03" class="w100p gridResize"></div>

</div>

