/*
 * 구매정보목록
 */
function getItmOrdrGridcolumnLayout (gridId, stateLst) {
	return [{
		dataField : "ordrIdx",
		headerText : "발주IDX",
		visible : false
	},{
		dataField : "ordrYr",
		headerText : "구매년도",
		width : "10%"
	},{
		dataField : "ordrMt",
		headerText : "구매월",
		width : "10%"
	},{
		dataField : "ordrNo",
		headerText : "구매차수",
		width : "10%"
	},{
		dataField : "title",
		headerText : "구매명칭",
		style : "tbLft"
	},{
		dataField : "beginDate",
		headerText : "시작일",
		width : "12%",
		dataType : "date",
		formatString : "yyyy-mm-dd hh"
	},{
		dataField : "endDate",
		headerText : "종료일",
		width : "12%",
		dataType : "date",
		formatString : "yyyy-mm-dd hh"
	},{
		dataField : "state",
		headerText : "진행상태",
		width : 100,
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(stateLst, value)
		}
	}];
}
/*
 * 시료 목록 그리드
 */
function initOmOrdrInfoGird (gridId, codeList) {
	var columnLayout = getItmOrdrGridcolumnLayout(gridId, codeList);

	AUIGrid.create(gridId, columnLayout, { //시료 그리드
		selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
		enableSorting : true,
		showRowNumColumn:true,
		rowNumHeaderText:"번호",
		noDataMessage:"구매요청 목록이 없습니다."
    });
}
/*
 * 구매년도 콤보
 */
function fnOrdrYrCombo(formId) {
	var d = new Date();
	var year = d.getFullYear();
	var ordrYrLst = fnComboLst(year);
	jsonComboForm("ordrYr", year, "ALLNAME",formId, ordrYrLst);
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
	var data = {};
	data.code = 'before'+(year-10);
	data.codeName = (year-10)+'&nbsp;이전';
	lst.push(data);

 	return lst;
}
/*
 * 구매정보 조회
 */
function fnSearchOmOrdr(fromId, gridId) {
	fn_search_grid("om/selectOmOrdrList.lims", fromId, gridId);
}
/*
 * 숫자에 천자리수 콤마(,)
 */
function commafy(value){
	var pattern = /(^[+-]?\d+)(\d{3})/;   	// 정규식
	value += '';							// 숫자를 문자열로 변환
	while(pattern.test(value)) {
		value = value.replace(pattern, "$1,$2");
	}
	return value;
}