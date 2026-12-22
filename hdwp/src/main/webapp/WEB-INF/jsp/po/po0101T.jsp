<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<style type="text/css">

/* 커스텀 셀 스타일 정의 */
.mycustom-n {
background : #eeeeee !important;
color:#000;
}
.mycustom-t {
background : #53C14B !important;
color:#000;
}
.mycustom-u {
background : #DE4F4F !important;
color:#000;
}
.mycustom-e {
background : #F2CB61 !important;
color:#000;
}
.mycustom-p {
background : #FFF29E !important;
color:#000;
}
</style>
<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	btnEvent();
	
	var farmFishAreaLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P26"});
	jsonComboForm("farmFishArea", "", "ALLNAME","farmFishForm", farmFishAreaLst);
	
	var farmFishSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P27"});
	jsonComboForm("farmFishSe", "", "ALLNAME","farmFishForm", farmFishSeLst);
	
	fnUseDtCombo();
	  $('#po01Btn01').click();
});

function fnUseDtCombo() {
	var d = new Date();
	var year = d.getFullYear();
	var useDtLst = fnComboLst(year);
	jsonComboForm("useDt", year, "NON", "farmFishForm", useDtLst);
}

function fnComboLst(year) {
	var lst = [];
	for(var i=year-5; i<=year+5; i++) {
		var data = {};
		data.code = i;
		data.codeName = i;
		lst.push(data);
	}
 	return lst;
}

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "farmFishNm", headerText : "양식장",width : 200,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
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
    		},tooltip : {
    			show : false //툴팁 표시 안함 설정"
    		}},
		{ dataField : "farmFishArea", headerText : "지역", width : 80,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value == "P26001") {
    				return "경인";
    			} else if(value == "P26002") {
    				return "영남";
    			}
    			return value;
    		},tooltip : {
    			show : false
    		}},
    	{ dataField : "term", headerText : "이력",style:"tbLft",
    			tooltip : {
    				tooltipFunction : function(rowIndex, columnIndex, value, headerText, item, dataField) {

    					return value;
    				}
    			}
    		}
    		/* ,
		{ dataField : "m01", headerText : "1월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m02", headerText : "2월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m03", headerText : "3월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m04", headerText : "4월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m05", headerText : "5월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m06", headerText : "6월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m07", headerText : "7월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m08", headerText : "8월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m09", headerText : "9월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m10", headerText : "10월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m11", headerText : "11월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},
		{ dataField : "m12", headerText : "12월",width : 50,tooltip : {
			show : false //툴팁 표시 안함 설정"
		}},


		{ dataField : "m01", headerText : "1월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value != "") {
    				return "";
    			}
    			return value;
    		}},
		{ dataField : "m02", headerText : "2월", width : 50,styleFunction : cellStyleFunction,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value != "") {
    				return "";
    			}
    			return value;
    		},tooltip : {show : false}},
		{ dataField : "m03", headerText : "3월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
    			if(value != "") {
    				return "";
    			}
    			return value;
    		}},
		{ dataField : "m04", headerText : "4월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m05", headerText : "5월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m06", headerText : "6월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m07", headerText : "7월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
  			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
      			if(value != "") {
      				return "";
      			}
      			return value;
      		}},
		{ dataField : "m08", headerText : "8월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m09", headerText : "9월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m10", headerText : "10월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m11", headerText : "11월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}},
		{ dataField : "m12", headerText : "12월", width : 50,styleFunction : cellStyleFunction,tooltip : {show : false},
   			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
       			if(value != "") {
       				return "";
       			}
       			return value;
       		}} */
	];
	var auiGridProps = {

			//툴팁 출력 지정
			showTooltip : true,

			//툴팁 마우스 오버 후 0ms 이후 출력시킴.
			tooltipSensitivity : 0
		};
	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout,auiGridProps, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
}

//셀스타일 함수 정의
function cellStyleFunction(rowIndex, columnIndex, value, headerText, item, dataField) {
	var css = null;
	if(value != null){
		css =  "mycustom-t";
		console.log("rowIndex :"+rowIndex+" : css :"+css);
	}else if(value == "TEST11")
		css = "mycustom-t";
	return css;
};

function btnEvent(){
    //조회
    $('#po01Btn01').click(function() {
    	searchGrid(myGridID);
    });

}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("po/selectFarmStatisticList.hdwp", "farmFishForm", grid);
};

</script>
<article class="subConStit">

<h6>양식장 현황 조회</h6>

<div class="tbBtnBox">
	<button id="po01Btn01" class="tbBtn">조회</button>
</div>

</article>
<form id="farmFishForm">
<table class="tb02 mgT20 mgB20">
	<tr>
    <th class="wd10p">년도</th>
    <td>
    <select id="useDt" name="useDt" class="wd50p"></select>
    </td>
    <th class="wd10p">지역선택</th>
    <td>
    	<select id="farmFishArea" name="farmFishArea" class="wd50p"></select>    	
    </td>
    <th class="wd10p">구분</th>
    <td>
    	<select id="farmFishSe" name="farmFishSe" class="wd50p"></select>    	
    </td>
  	</tr>
</table>
</form>

<article class="subConStit">
<h6>양식장 목록</h6>
</article>
<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize sub_blue_01 w100p "></div>

