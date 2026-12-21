<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
    var mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {});
   	jsonComboForm("mtlrClCd", "ALL", null,"om0901MsearchForm", mtlrClCdLst);
	fnOrdrYrCombo("om0901MsearchForm");

	initGrid();
	initEvent();

	//해당 월 셋팅
	fnOrdrMonthCombo();

	//기본조회
	$('#om0901Mbtn01').click();
});

function fnOrdrMonthCombo(){
	var d = new Date();
	var mt = (d.getMonth()+1);
	$('#ordrMt').val(mt); //option:selected
}

/*
 * 구매년도 콤보
 */
function fnOrdrYrCombo(formId) {
	var d = new Date();
	var year = d.getFullYear();
	var ordrYrLst = fnComboLst(year);
	jsonComboForm("ordrYr", year, "NON", formId, ordrYrLst);
}

//구매년도 콤보
function fnComboLst(year) {
	var lst = [];
	for(var i=year-10; i<=year+10; i++) {
		var data = {};
		data.code = i;
		data.codeName = i;
		lst.push(data);
	}
 	return lst;
}

function initGrid() {
	var columnLayout = [{
		dataField : "mtlrClCd",
		headerText : "단품구분코드",
		visible : false
	},{
		dataField : "mtlrClNm",
		headerText : "단품구분",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "prdtCode",
		headerText : "단품코드",
		visible : false
	},{
		dataField : "prdtName",
		headerText : "단품명",
		style : "tbLft",
		width : "20%"
	},{
		dataField : "mtlrChrgId",
		headerText : "담당자아이디",
		visible : false
	},{
		dataField : "mtlrChrgNm",
		headerText : "담당자",
		width : "7%"
	},{
		dataField : "unit",
		headerText : "단위",
		width : "7%",
		style : "tbLft"
	},{
		dataField : "cost",
		headerText : "단가",
		width : "10%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0",
		postfix : " 원"
	},{
		dataField : "bInCount",
		headerText : "이월재고",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "bNotInCount",
		headerText : "이월미입고",
		width : "9%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "ordrMonth",
		headerText : "발주",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "inMonth",
		headerText : "입고",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "outMonth",
		headerText : "사용",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "inCount",
		headerText : "재고",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	},{
		dataField : "notInCount",
		headerText : "미입고",
		width : "7%",
		style : "tbRgt",
		dataType : "numeric",
		formatString : "#,##0"
	}];
	var auiGridProps = {
		selectionMode : "multipleCells",
		enableSorting : true,
		// 줄번호 칼럼 렌더러 출력
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"시약/소모품 목록이 없습니다.",
		fixedColumnCount : 5,
		height:gridHeight("grid_om0901M")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_om0901M", columnLayout, auiGridProps);
}

function initEvent() {
	//조회
    $('#om0901Mbtn01').click(function () {
        fn_search_grid("om/selectOmMtlrMstMonthLst.lims", "om0901MsearchForm", "#grid_om0901M");
    });

    document.querySelector("#om0901Mbtn02").addEventListener("click", () => {
        AUIGrid.setProperty("#grid_om0901M", "exportURL", "export.lims");
        AUIGrid.exportToXlsx("#grid_om0901M", false, {});
    });
}
</script>

<div id="subWrap">
	<article class="subConStit">
		<h6>월마감집계</h6>
		<div class="tbBtnBox">
			<button type="button" id="om0901Mbtn01" class="tbBtn">조회</button>
            <button type="button" id="om0901Mbtn02" class="tbBtn">엑셀</button>
		</div>
	</article>
	<form id="om0901MsearchForm" name="om0901MsearchForm" onsubmit="return false;">
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd15p">구매년도/월</th>
				<td>
					<select id="ordrYr" name="ordrYr"></select>
					<select id="ordrMt" name="ordrMt">
						<c:forEach begin="1" end="12" varStatus="sc">
							<option value="${sc.count}">${sc.count}</option>
						</c:forEach>
					</select>
				</td>
                <th>단품구분</th>
                <td><select id="mtlrClCd" name="mtlrClCd"></select></td>
                <th>단품명</th>
                <td><input type="text" id="prdtName" name="prdtName"></td>
                <th>담당자</th>
                <td><input type="text" id="mtlrChrgNm" name="mtlrChrgNm"></td>
			</tr>
		</table>
	</form>
	<div id="grid_om0901M" class="gridResize"></div>
</div>