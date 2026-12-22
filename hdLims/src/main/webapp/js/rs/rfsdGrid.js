/*
 * 표준품중간점검 그리드 컬럼 레이아웃
 */
function getRfsdChckGridcolumnLayout() {
	return [{
		dataField : "rfsdIdx",
		headerText : "표준품단품IDX",
		visible : false
	},{
		dataField : "rfsdChckIdx",
		headerText : "표준품중간점검IDX",
		visible : false
	},{
		dataField : "subject",
		headerText : "중간점검제목",
		style : "tbLft"
	},{
		dataField : "chckDt",
		headerText : "점검일",
		width : "10%",
		dataType : "date"
	},{
		dataField : "chckRst",
		headerText : "결과",
		width : "7%",
	},{
		dataField : "chckNm",
		headerText : "중간점검자",
		width : "10%"
	},{
		dataField : "skilNm",
		headerText : "기술책임자",
		width : "10%"
	},{
		dataField : "substNm",
		headerText : "대결자",
		width : "10%"
	},{
		dataField : "skilCnfmDate",
		headerText : "승인일",
		width : "10%",
		dataType : "date"
	},{
		dataField : "fileId",
		headerText : "파일아이디",
		visible : false
	},{
		dataField : "state",
		headerText : "진행상태",
		visible : false
	}];
}
/*
 * 표준품중간점검 항목목록 그리드
 */
function initRfsdChckGird(gridId){
	var columnLayout = getRfsdChckGridcolumnLayout();
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표준품이 중간점검 이력이 없습니다."
	};
	AUIGrid.create(gridId, columnLayout, auiGridProps);
}
/*
 * 표준품단품명 그리드 컬럼 레이아웃
 */
function getRfsdGridcolumnLayout(colType){
	return [{
		dataField : "rfsdGrup1Cd",
		headerText : "표준품그룹1IDX",
		visible : false
	},{
		dataField : "rfsdGrup1Nm",
		headerText : "표준품그룹",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "rfsdGrup2Cd",
		headerText : "표준품그룹2IDX",
		visible : false
	},{
		dataField : "rfsdGrup2Nm",
		headerText : "표준품구분",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "rfsdIdx",
		headerText : "표준단품IDX",
		visible : false
	},{
		dataField : "mtlrCd",
		headerText : "실험단품코드",
		visible : false
	},{
		dataField : "mtlrClNm",
		headerText : "발주구분",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "prdtName",
		headerText : "표준품단품",
		style : "tbLft",
		width : "20%"
	},{
		dataField : "shlfeDt",
		headerText : "소비기한",
		width : "10%",
		dataType : "date"
	},{
		dataField : "makr",
		headerText : "제조사",
		style : "tbLft",
		width : "15%"
	},{
		dataField : "dsusDt",
		headerText : "폐기일",
		width : "10%",
		dataType : "date"
	},{
		dataField : "chngNm",
		headerText : "등록자",
		width : "10%",
		dataType : "date",
		visible : colType
	},{
		dataField : "chngDate",
		headerText : "등록일",
		width : "10%",
		dataType : "date",
		visible : colType
	}];
}
/*
 * 표준품단품명 항목목록 그리드
 */
function initRfsdGird(gridId, colType, chk){
	var columnLayout = getRfsdGridcolumnLayout(colType);
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		showRowCheckColumn : chk,
		softRemoveRowMode : !chk,
		rowNumHeaderText:"번호",
		noDataMessage:"표준품 목록이 없습니다."
	};
	AUIGrid.create(gridId, columnLayout, auiGridProps);
}