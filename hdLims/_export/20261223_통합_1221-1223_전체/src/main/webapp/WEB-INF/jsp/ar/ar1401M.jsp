<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

	<article class="subConStit">
		<h6>성적서 조회</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar14MBtn02" class="tbBtn">조회</button>
			<button type="button"  id="ar14MBtn03" class="tbBtn">의뢰정보</button>
			<button type="button"  id="ar14MBtn98" class="tbBtn">의뢰서보기</button>
			<button type="button"  id="ar14MBtn04" class="tbBtn">성적서미리보기</button>
			<button type="button"  id="ar14MBtn01" class="tbBtn">성적서발행</button>
		</div>
	</article>

	<form id="ar14SearchForm" name="ar14SearchForm" onsubmit="return false;">
	<table class="tb02 mgT10 mgB20">
		<tr>
			<th>의뢰구분</th>
			<td colspan="3">
				<select id="reqSe1" name="reqSe1" class="wd30p"></select>
				<select id="reqSe2" name="reqSe2" class="wd30p"></select>
				<select id="reqSe3" name="reqSe3" class="wd30p"></select>
			</td>
			<th class="wd8p">의뢰일</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr" /></div>
			    <span class="mgL5 mgR5"> ~ </span>
			    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd" /></div>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰번호</th>
			<td>
				<input type="text" id="reqNo" name="reqNo" class="wd100p"/>
			</td>
			<th class="wd8p">제목</th>
			<td>
				<input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
			</td>
			<th class="wd8p">의뢰업체명</th>
			<td>
				<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
			</td>
		</tr>
		<tr>
			<th class="wd8p">의뢰부서</th>
			<td>
				<input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
			</td>
			<th class="wd8p">진행상태</th>
			<td colspan="3">
				<select id="reqState" name="reqState" class="wd130"></select>
			</td>
		</tr>
	</table>
	</form>

	<div id="grid01_wrap" class="gridResize"></div>

	<div id="popDiv"></div>

</div>
<script type="text/javascript">
$(document).ready(function() {

	var data = { "preCode":"labDept", "exCode1":"testMth",
			     "list":[{"preCode":"L01"}, {"preCode":"L02"}, {"preCode":"L03"},
			             {"preCode":"L09"}, {"preCode":"L25"}, {"preCode":"L26"},
			             {"preCode":"L27"}, {"preCode":"L28"}, {"preCode":"L11"},
			             {"preCode":"L34"}, {"preCode":"L29"}
	                   ]
	           };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	initSearch(codeList);
	initGrid(codeList);
	initEvent();

	reqSearch();
});

function initSearch(codeList){
	fnDatePickerImg("reqDtStr");
	fnDatePickerImg("reqDtEnd");
	$('#ar14SearchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#ar14SearchForm').find('#reqDtEnd').val(fnGetToday(-1,0));

	var reqSe1Lst       = getCodeList(codeList, "L01"); //의뢰구분1_L01
	var reqSe2Lst       = getCodeList(codeList, "L02"); //의뢰구분2_L02
	var reqSe3Lst       = getCodeList(codeList, "L03"); //의뢰구분3_L03
	var reqStateLst     = _.filter(getCodeList(codeList, "L09"), function(value){
		return value.code == 'L09090'
	}); //의뢰진행상태

	jsonComboForm("reqSe1", 	"ALL", null, "ar14SearchForm", reqSe1Lst);
	jsonComboForm("reqSe2", 	"ALL", null, "ar14SearchForm", reqSe2Lst);
	jsonComboForm("reqSe3", 	"ALL", null, "ar14SearchForm", reqSe3Lst);
	jsonComboForm("reqState", 	"NON", null, "ar14SearchForm", reqStateLst);
}

function initGrid(codeList){
	var reqGridId = "#grid01_wrap";
	initReqGird(reqGridId, codeList , {height:600});
	fn_Enter_Search("ar14SearchForm", "ar14MBtn02");

}
function initEvent(){
	var reqGridId = "#grid01_wrap";

	//성적서 발행
	$('#ar14MBtn01').click(function() {
		var reqNo ="";
    	var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 의뢰를 선택해주세요.');
    	}else{
    		//성적서 발행 시 발행사유 팝업 추가 220526
    		reqNo = selectedItems[0].item.reqNo;
    		//rdArView(reqNo);
    		var windowNmae = "성적서발행사유 팝업";
    		gfncShowWindow("ar/ar1401P.lims?reqNo="+reqNo,windowNmae, 800, 260,"scrollbars=yes", null);
    	}
	});

	//성적서미리보기
	$('#ar14MBtn04').click(function() {
		var reqNo ="";
    	var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
    	if(selectedItems.length > 1 || selectedItems.length == 0){
    		alert('한 건의 의뢰를 선택해주세요.');
    	}else{
    		reqNo = selectedItems[0].item.reqNo;
    		rdArPreView(reqNo);
    	}
	});

	//조회
	$('#ar14MBtn02').click(function() {
		reqSearch();
	});

	//의뢰정보
	$('#ar14MBtn03').click(function() {
		var selectedItems = AUIGrid.getSelectedItems(reqGridId);
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
			return;
		}
		var item = selectedItems[0].item;
		gfncShowWindow("/ar/ar0201P.lims?"+$.param(item),"의뢰정보",1000,600,"scrollbars=yes", null);
	});

	//의뢰서출력
	$("#ar14MBtn98").click(function(){
		var reqNo ="";
		var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 의뢰를 선택해주세요.');
		}else{
			reqNo = selectedItems[0].item.reqNo;
			rdReqView(reqNo);
		}
	});
}
//의뢰서 발행
function rdReqView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdReqView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
}
//성적서 발행
function rdArView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdArView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
}

//성적서미리보기
function rdArPreView(reqNo) {
	var width = "100";
	var height = "100";
	var reqNo = reqNo;
	var data = "?reqNo=" + reqNo;
	var pop = window.open("cm/rdArPreView.lims" +data , "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");

}


function reqSearch(){
	var reqGridId = "#grid01_wrap";
	var str = $('#ar14SearchForm').serializeFormJSON();
	fn_search_grid_data("/ar14/selectListReqReport.lims", reqGridId, str);
}

</script>