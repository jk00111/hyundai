<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">

$(document).ready(function() {
	initGrid01();
	initGrid02();
	initGrid03();
	btnEvent();
	fnDatePickerImg("useDt");
	$('#useDt').val(fnGetToday(0,0));
	farmFishHistForm.po01BtnStart.style.display = 'none';
	farmFishHistForm.po01BtnStop.style.display = 'none';
	$('#po01Btn01').click();
});

// 그리드 초기세팅
function initGrid01(){

	//칼럼 레이아웃 작성
	var columnLayout01 = [
		{ dataField : "farmFishArea", headerText : "지역", width : 80,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				if(value == "P26001") {
					return "경인";
				} else if(value == "P26002") {
					return "영남";
				}
				return value;
			}
		},
		{ dataField : "farmFishSe", headerText : "구분", width : 80,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "P27001") {
    				return "지정";
    			} else if(value == "P27002") {
    				return "예정";
    			} else if(value == "P27003") {
    				return "사용중지";
    			}
    			return value;
    		}},
    	{ dataField : "farmFishNm", headerText : "양식장명", width:"20%", style : "tbLft" },
		{ dataField : "addrs", headerText : "주소", style : "tbLft"},
		{ dataField : "useAt", headerText : "거래여부", width : 80,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "Y") {
    				return "Yes";
    			} else if(value == "N") {
    				return "No";
    			}
    			return value;
    		}
		},
		{ dataField : "createId", headerText : "createId", width : 140, visible : false},
		{ dataField : "createDate", headerText : "등록일", width : 120},
		{ dataField : "userNm", headerText : "작성자", width : 100},
		{ dataField : "farmFishCd", headerText : "양식장번호", width : 140, visible : false}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap01", columnLayout01, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

    AUIGrid.bind("#grid_wrap01", "selectionChange", function(event) {

		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("FarmFishSeachForm", rowInfo.item);
		fn_form_bind("farmFishHistForm", rowInfo.item);
		$('#po01Btn03').click();
    	$('#po01Btn04').click();
    	farmFishHistForm.farmFishCd.value = FarmFishSeachForm.farmFishCd.value
    	farmFishHistForm.createId.value = '${session.userId}';
    	farmFishHistForm.po01BtnModify.style.display = 'none';
    	farmFishHistForm.po01BtnDelete.style.display = 'none';
    	//farmFishHistForm.po01BtnReport.style.display = 'none';
		farmFishCd = FarmFishSeachForm.farmFishCd.value
    	$('#useDt').val(fnGetToday(0,0));
    	fn_search_grid_data("po/parmFishResult.hdwp", "#grid_wrap03",{farmFishCd:farmFishCd}); //분석결과
	});


    AUIGrid.bind("#grid_wrap01", "cellDoubleClick", function( event ) {
    	var item = event.item;
		item.viewMode = 'view';
		fnViewPage('po/po0101I.hdwp', 'contents', item);
	});
}

function initGrid02(){

	//칼럼 레이아웃 작성
	var columnLayout02 = [
		{ dataField : "useSe", headerText : "구분", width : 140,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "P28001") {
    				return "사용시작";
    			} else if(value == "P28002") {
    				return "사용중지";
    			}
    			return value;
    		}
		},
		{ dataField : "useDt", headerText : "의뢰일자", width : 140},
		{ dataField : "etc", headerText : "내용", style : "tbLft"},
		{ dataField : "userNm", headerText : "등록자", width : 140},
		{ dataField : "createDate", headerText : "등록일", width : 140},
		{ dataField : "farmFishCd", headerText : "양식장번호", width : 140, visible : false}

	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {

		var selectedItems = event.selectedItems; // 선택 아이템들
		if(selectedItems.length <= 0){
			return;
		}

		var rowInfo = selectedItems[0]; // 행 정보
		fn_form_bind("FarmFishSeachForm", rowInfo.item);
		fn_form_bind("farmFishHistForm", rowInfo.item);

	});

    AUIGrid.bind("#grid_wrap02", "cellDoubleClick", function( event ) {
    	farmFishHistForm.po01BtnStart.style.display = 'none';
		farmFishHistForm.po01BtnStop.style.display = 'none';
		farmFishHistForm.po01BtnModify.style.display = '';
		farmFishHistForm.po01BtnDelete.style.display = '';
		//farmFishHistForm.po01BtnReport.style.display = '';
	});

}

function initGrid03(){

	//칼럼 레이아웃 작성
	var columnLayout03 = [
		{ dataField : "reqNo", headerText : "의뢰번호", width : 100},
		{ dataField : "smpNo", headerText : "시료번호", width : 100},
		{ dataField : "reqTitle", headerText : "의뢰제목", width : 210, style : "tbLft"},
		{ dataField : "smpNm", headerText : "시료명", style : "tbLft"},
		{ dataField : "mFarmFishCd", headerText : "양식장코드", width : 140, visible : false},
		{ dataField : "smpJdg", headerText : "판정", width : 100},
		{ dataField : "reqUserNm", headerText : "의뢰담당자", width : 70},
		{ dataField : "reqUserId", headerText : "의뢰담당자id", width : 140, visible : false},
		{ dataField : "reqDt", headerText : "의뢰일자", width : 100}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
}

function btnEvent(){
    //조회
    $('#po01Btn01').click(function() {
    	searchGrid(myGridID01);
    });

  //양식장 등록 팝업
    $('#po01Btn02').click(function() {
    	fnViewPage('po/po0101I.hdwp', 'contents', null);
    	//gfncShowWindow("po/po0101P.hdwp","양식장 등록",1000,400,null,"FarmFishSeachForm");
    });

    //이력 조회
    $('#po01Btn03').click(function() {
    	searchGrid02(myGridID02);
    });

    //최근 이력 조회
    $('#po01Btn04').click(function() {

    	var farmFishCd = FarmFishSeachForm.farmFishCd.value;

    	if(!fnIsEmpty(farmFishCd)){
    		var data = fnAjaxAction("po/farmFishLastHist.hdwp", {farmFishCd:farmFishCd});


    		fn_form_bind("farmFishHistForm", data);

       	}
    	if(farmFishHistForm.useSe.value == "P28001"){
			farmFishHistForm.po01BtnStart.style.display = 'none';
			farmFishHistForm.po01BtnStop.style.display = '';

		}else if(farmFishHistForm.useSe.value == "P28002"){
			farmFishHistForm.po01BtnStart.style.display = '';
			farmFishHistForm.po01BtnStop.style.display = 'none';

		}else if(farmFishHistForm.useSe.value == ""){
    		farmFishHistForm.po01BtnStart.style.display = '';
			farmFishHistForm.po01BtnStop.style.display = 'none';
    		}

    });

    //양식장 사용중지
    $('#po01BtnStop').click(function() {
    	//searchGrid03(myGridID02);
    	if(formValidationCheck("farmFishHistForm")){
    		return;
    	}else{
    		var data = $("#farmFishHistForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/updateFarmFishHistStop.hdwp", data);

        	if(saveType == 1)
    			alert('양식장 사용이 중지 되었습니다.');
        	$('#po01Btn03').click()
        	farmFishHistForm.po01BtnStart.style.display = '';
			farmFishHistForm.po01BtnStop.style.display = 'none';
        	return false;
    		}

    });

    //양식장 사용시작
    $('#po01BtnStart').click(function() {
    	if(formValidationCheck("farmFishHistForm")){
    		return;
    	}else{
    		var data = $("#farmFishHistForm").serializeFormJSON();
        	var saveType = fnAjaxAction("po/updateFarmFishHistStart.hdwp", data);

        	if(saveType == 1)
    			alert('양식장 사용이 시작 되었습니다.');
        	$('#po01Btn03').click()
        	farmFishHistForm.po01BtnStart.style.display = 'none';
			farmFishHistForm.po01BtnStop.style.display = '';
        	return false;
    		}

    });

    //양식장 이력 수정
    $('#po01BtnModify').click(function() {
    	 if(!confirm("수정하시겠습니까?"))
      		return;
      	if(formValidationCheck("farmFishHistForm")){
      		return;
      	}else{
      		var data = $("#farmFishHistForm").serializeFormJSON();
      		var saveType = fnAjaxAction("po/farmFishModify.hdwp",data,'POST');

      		if(saveType == 1)
      			alert('수정이 완료되었습니다.');

      		$('#po01Btn03').click();
      		return false;
      		}
       });

    //양식장 이력 삭제
    $('#po01BtnDelete').click(function() {
    	 if(!confirm("삭제하시겠습니까?"))
      		return;
      	if(formValidationCheck("farmFishHistForm")){
      		return;
      	}else{
      		var data = $("#farmFishHistForm").serializeFormJSON();
      		var saveType = fnAjaxAction("po/farmFishDelete.hdwp",data,'POST');

      		if(saveType == 1)
      			alert('삭제가 완료되었습니다.');
      		$('#po01Btn03').click();
      		return false;
      		}
       });
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("po/selectFarmFishList.hdwp", "FarmFishSeachForm", grid);
};
function searchGrid02(grid) {
	fn_search_grid("po/selectFarmFishHistList.hdwp", "FarmFishSeachForm", grid);
};


</script>
<article class="subConStit">

<h6>양식장 관리</h6>

<div class="tbBtnBox">
	<button id="po01Btn01" class="tbBtn">조회</button>
</div>

</article>
<form id="FarmFishSeachForm" onsubmit="return false;">
<input type="hidden" id="farmFishCd" name="farmFishCd" >
<input type="hidden" id="useSe" name="useSe" >
<table class="tb02 mgT20 mgB20">
	<tr>
    <th>양식장 명</th>
    <td>
    	<input type="text" id="farmFishNm" name="farmFishNm" class="wd100p"/>
    </td>
    <th>지역선택</th>
    <td>
		<input type="radio" id="farmFishArea" name="farmFishArea" value="P26001" checked>경인
	  	<input type="radio" id="farmFishArea" name="farmFishArea" value="P26002">영남
    </td>
    <th>거래여부</th>
    <td>
		<input type="radio" id="useY" name="useAt" value="Y" checked>YES
	  	<input type="radio" id="useN" name="useAt" value="N">NO
    </td>
  	</tr>
</table>
</form>

<article class="subConStit">
<h6>양식장 목록</h6>

<div class="tbBtnBox">
	<button id="po01Btn02" class="tbBtn">양식장 등록</button>
</div>

</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap01" class="gridResize sub_blue_01 w100p"></div>

<article class="subConStit">
<h6>양식장 사용 이력</h6>

<div class="tbBtnBox">
		<button id="po01Btn03" class="tbBtn" style="display:none"></button>
		<button id="po01Btn04" class="tbBtn" style="display:none"></button>
</div>
</article>
<form id="farmFishHistForm">
<input type="hidden" id="createId" name="createId" class="wd170" value="${session.userId}"/>
<input type="hidden" id="farmFishCd" name="farmFishCd" >
<input type="hidden" id="useSe" name="useSe" >
<input type="hidden" id="farmFishSeq" name="farmFishSeq" >
<table class="tb02 mgT20 mgB20">
	<tr>
    <td>일자 <div class="dateBox dateBox1"><input type="text" id="useDt" name="useDt" style="width:148px;"/></div>
    	내용 <input type="text" id="etc" name="etc" class="wd250"/>
    	<button id="po01BtnStart" class="tbBtn">시작</button>
    	<button id="po01BtnStop" class="tbBtn">중지</button>
    	<button id="po01BtnModify" class="tbBtn" style="display:none">수정</button>
		<button id="po01BtnDelete" class="tbBtn" style="display:none">삭제</button>
	</td>

</tr>
</table>
</form>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>

<article class="subConStit">
<h6>시험 분석 결과</h6>

<div class="tbBtnBox">
	<button id="po01BtnReport" class="tbBtn">성적서 출력</button>
</div>

</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>




