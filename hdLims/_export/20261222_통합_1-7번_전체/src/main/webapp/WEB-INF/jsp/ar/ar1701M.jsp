<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

	<article class="subConStit">
		<h6>성적서 조회</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar17MBtn01" class="tbBtn">조회</button>
		</div>
	</article>

	<form id="ar17SearchForm" name="ar17SearchForm" onsubmit="return false;">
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
	$('#ar17SearchForm').find('#reqDtStr').val(fnGetToday(2,0));
	$('#ar17SearchForm').find('#reqDtEnd').val(fnGetToday(-1,0));

	var reqSe1Lst       = getCodeList(codeList, "L01"); //의뢰구분1_L01
	var reqSe2Lst       = getCodeList(codeList, "L02"); //의뢰구분2_L02
	var reqSe3Lst       = getCodeList(codeList, "L03"); //의뢰구분3_L03
	var reqStateLst     = _.filter(getCodeList(codeList, "L09"), function(value){
		return value.code == 'L09090'
	}); //의뢰진행상태

	jsonComboForm("reqSe1", 	"ALL", null, "ar17SearchForm", reqSe1Lst);
	jsonComboForm("reqSe2", 	"ALL", null, "ar17SearchForm", reqSe2Lst);
	jsonComboForm("reqSe3", 	"ALL", null, "ar17SearchForm", reqSe3Lst);
	jsonComboForm("reqState", 	"NON", null, "ar17SearchForm", reqStateLst);
}

function initGrid(codeList){
	var reqGridId = "#grid01_wrap";
	initReqGird(reqGridId, codeList , {height:600});
	AUIGrid.showColumnByDataField(reqGridId, ["pubNm"] );
	AUIGrid.showColumnByDataField(reqGridId, ["pubDt"] );
	AUIGrid.showColumnByDataField(reqGridId, ["pubRea"] );
	fn_Enter_Search("ar17SearchForm", "ar17MBtn01");

}
function initEvent(){
	var reqGridId = "#grid01_wrap";

	//조회
	$('#ar17MBtn01').click(function() {
		reqSearch();
	});
}

function reqSearch(){
	var reqGridId = "#grid01_wrap";
	var str = $('#ar17SearchForm').serializeFormJSON();
	fn_search_grid_data("/ar17/selectListReqReport.lims", reqGridId, str);
}

</script>