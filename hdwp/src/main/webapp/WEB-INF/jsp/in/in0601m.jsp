<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(document).ready(function() {

	var d = new Date();
	var year = d.getFullYear();
	var day = d.getDate().toString();
	var month = (d.getMonth()+1).toString();

	if (day.length == 1) {
		day = '0' + day;
	}

	if (month.length == 1) {
		month = '0' + month
	}

	initGrid();
	btnEvent();
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	$('#datepicker1').val((year-2) + '-' + month + '-' + day);
	$('#datepicker2').val(fnGetToday(0,0));
	$('#in06Btn01').click();
	jsonComboForm("check", "NULL", null, "gudlSeachForm",
			[
			 {code:"SUBJECT",codeName:"제목"},
		     {code:"SUBCON",codeName:"제목+내용"},
			 {code:"USER_NM",codeName:"작성자"},
			 {code:"CONTENT",codeName:"내용"}
			])
	if('${session.labSeYn}'=='Y'){
		in06Btn02.style.display = '';
	}else if('${session.labSeYn}'=='N'){
		in06Btn02.style.display = 'none';
	};

});

// 그리드 초기세팅
function initGrid(){

	//칼럼 레이아웃 작성
	var columnLayout = [
		{ dataField : "subject", headerText : "제목" ,style:"tbLft",
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				// 중요,굵게 YY
				// 중요 YN
				// 굵게 NY
				// NN
				if(item.subjectCss == "YY") {
					// 중요, 굵게
					return "my-cell-style1";
				}
				else if(item.subjectCss == "YN"){
					// 중요
					return "my-cell-style5";
				}
				else if(item.subjectCss == "NY"){
					return "my-cell-style6";
				}
				else if(item.subjectCss == "NN"){
					return "my-cell-style2";
				}
				return "my-cell-style2";
			}
		},
		{ dataField : "subjectCss", headerText : "제목효과" , visible : false},
		{ dataField : "createDate", headerText : "등록일", width : 140},
		{ dataField : "userNm", headerText : "작성자", width : 140},
		{ dataField : "mngGudlIdx", headerText : "mngGudlIdx", width : 140,visible : false},
		{ dataField : "fileId", headerText : "fileId", width : 140,visible : false},
		{ dataField : "alertId", headerText : "alertId", width : 140,visible : false},
		{ dataField : "openYn", headerText : "공개여부", width : 140}
		//{ dataField : "apprId", headerText : "apprId", width : 140,visible : false}
	];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		//rowHeight: 28,
		//headerHeight: 34,
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
//    AUIGrid.bind(myGridID, "cellDoubleClick", auiGridCellDoubleClickHandler);

    AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
    	var item = event.item;
		item.viewMode = 'view';
		fnViewPage('in/in0601i.hdwp', 'contents', item);
	});

}


function btnEvent(){
    //조회
    $('#in06Btn01').click(function() {
    	searchGrid(myGridID);
    });
    //등록
    $('#in06Btn02').click(function() {
    	fnViewPage('in/in0601i.hdwp', 'contents', null);
    });
}

// Ajax 요청을 합니다.
function searchGrid(grid) {
	fn_search_grid("in/selectGudlList.hdwp", "gudlSeachForm", grid);
};

</script>
<div>
<article class="subConStit">

<h6>관리지침 조회</h6>

<div class="tbBtnBox">
	<button id="in06Btn01" class="tbBtn">조회</button>
	<button id="in06Btn02" class="tbBtn">등록</button>
</div>

</article>
<form id="gudlSeachForm">
<input type="hidden" id="mngGudlIdx" name="mngGudlIdx" >
<input type="hidden" id="fileId" name="fileId" >
<input type="hidden" id="alertId" name="alertId" >
<input type="hidden" id="apprId" name="apprId" >
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td>
    <select id="check" name="check" class="wd100"></select> &nbsp
    <input type="text" id="checkText" name="checkText" class="wd260"/>
    </td>
    <th class="wd10p">등록일</th>
    <td>
		 <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     <span class="mgL5 mgR5"> ~ </span>
	     <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>

	</td>
	</tr>
</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="w100p gridResize"></div>
</div>
