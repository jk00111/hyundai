<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	initSearch();
	initGrid();
	btnEvent();

	$('#ra03Btn01').click();

});

//검색 폼 세팅
function initSearch(){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#searchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#searchForm').find('#reqDtEnd').val(fnGetToday(-1,0));
	ajaxComboForm("reqSe2", "L02", "null", "ALLNAME", "searchForm");

	var vrtlStateLst = [
	                     {code:"A",codeName:"의뢰"},
	                     {code:"C",codeName:"시험진행중"},
	                     {code:"B",codeName:"결과완료"}
	                   ];
	jsonComboForm("reqState", "NULL", "ALLNAME","searchForm", vrtlStateLst);
}

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
						{ dataField : "reqDt",         headerText : "의뢰일자", width : 80} ,
						{ dataField : "reqNo",         headerText : "의뢰번호", width : 80} ,
						{ dataField : "reqTitle",      headerText : "의뢰제목",style:"tbLft"} ,
						{ dataField : "entpNm",        headerText : "업체명", width : "12%", style : "tbLft"} ,
						{ dataField : "reqJdgNm",      headerText : "결과", width : 80} ,
						{ dataField : "reqDeptNm",     headerText : "의뢰부서", width : "12%", style : "tbLft"} ,
						{ dataField : "reqUserNm",     headerText : "의뢰담당자", width : 80} ,
						{ dataField : "reqState",      headerText : "진행상황", width : 80}
	];
	//시료그리드 추가 211122 강서하
	var columnLayout02 = [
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

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		 selectionMode : "singleRow",
		 noDataMessage:"조회 목록이 없습니다.",
		 rowNumHeaderText:"번호",
		 height:gridHeight("grid_wrap")
    });
  	//시료그리드 추가 211122 강서하
    AUIGrid.create("#grid_wrap02", columnLayout02, {
    	selectionMode : "multipleRows",
		noDataMessage:"조회 목록이 없습니다.",
	    rowNumHeaderText:"번호",
	    height:gridHeight("grid_wrap")
    });

  	//의뢰선택 //시료그리드 추가 211122 강서하
 	AUIGrid.bind("#grid_wrap", "cellClick", function( event ) {
 		var items = event.item; // 선택 아이템들
		if(items.length <= 0 || items.length > 1){
			return;
		}
	    fn_search_grid_data("ra/selectListSmpRst.hdwp", "#grid_wrap02" , {reqNo:items.reqNo});
	    smpLayout(items.sampleInfoSe);

 	});
}

//시료정보구분 변경 //시료그리드 추가 211122 강서하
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

function btnEvent(){
    //조회
    $('#ra03Btn01').click(function() {
    	searchGrid(myGridID);
    });

  //분석의견 팝업
    $('#ra03Btn03').click(function() {

    	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 의뢰를 선택해주세요.');
    	}else{
    		gfncShowWindow("ra/ra0401P.hdwp?"+$.param(selectedItems[0].item),"분석의견",800,650,"scrollbars=yes, location=no", null);
    	}

    });


    //분석결과보기 cm/rdView.hdwp
    /* $('#ra03Btn02').click(function() {
    	var reqNo ="";
    	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 의뢰를 선택해주세요.');
    	}else{
    		if(selectedItems[0].item.reqState == "완료"){
    			reqNo = selectedItems[0].item.reqNo;
    			rdArView(reqNo);
    			$('#ra03Btn03').click();

    		}else{
    			alert('완료인건만 분석결과 확인이 가능합니다.');
    		}

    	}

    }); */
}

// Ajax 요청을 합니다.
function searchGrid(grid) {

	if('${ra03VO.searchType}'=='Y'){ //메인화면에서 들어왔을경우
		fn_search_grid("ra/resultSearchListMain.hdwp", "searchForm", grid);
		var data = $("#searchForm").serializeFormJSON();
     	var saveType = fnAjaxAction2("ra/reqConfmDateUpdate.hdwp",JSON.stringify(data),'POST'); //확인일자 업데이트
	}else{
		fn_search_grid("ra/resultSearchList.hdwp", "searchForm", grid);
	}
};


function rdArView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdArView.hdwp" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");


}


</script>

<div id="subWrap">
	<article class="subConStit">
		<h6>의뢰 조회</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ra03Btn01" class="tbBtn">조회</button>
			<button type="button"  id="ra03Btn03" class="tbBtn">분석의견조회</button>
			<!-- <button id="ra03Btn02" class="tbBtn">성적서보기</button> -->
		</div>
	</article>

	<form id="searchForm">
		<input type="hidden" id="userId" name="userId" value="${session.userId}" />
		<table class="tb02 mgT10 mgB20">
			<tr>
				<th class="wd8p">의뢰구분</th>
				<td class="wd12p">
					<select id="reqSe2" name="reqSe2"></select>
				</td>
				<th class="wd8p">의뢰일</th>
				<td >
					<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
				    <span class="mgL5 mgR5"> ~ </span>
				    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
				</td>
				<th class="wd8p">진행상황</th>
				<td >
					<select id="reqState" name="reqState" class="wd120"></select>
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

	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_wrap" class="w100p gridResize"></div>

	<article class="subConStit">
		<h6>시료 조회</h6>
	</article>

	<div id="grid_wrap02" class="w100p gridResize"></div>
</div>

