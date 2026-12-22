var fileObj;
/*
 * 결과입력 의뢰 그리드 생성
 */
function initReqGird(reqGridId, codeList, property){
	const columnLayout = getReqGridcolumnLayout();
	const auiProperty = $.extend({
		selectionMode : "multipleCells",	// 선택모드 (기본값은 singleCell 임)
		triggerSelectionChangeOnCell: true,
		noDataMessage:"조회 목록이 없습니다."
	}, property);

	AUIGrid.create(reqGridId, columnLayout, auiProperty);
}

/*
 * 결과입력 의뢰 그리드 컬럼 레이아웃
 */
function getReqGridcolumnLayout(){
	var emptyString = "";

	var apprDtlPop = new LayerPop('popDiv', '/ar/ar1301P.lims');

	return [
		{ dataField : "reqNo",         headerText : "의뢰번호", width : 80} ,
		{ dataField : "reqTitle",      headerText : "의뢰제목", style : "tbLft", width : "20%"} ,
		{ dataField : "smpNoGrp",      headerText : "시료번호", style : "tbLft", width : "16%"} ,
		{ dataField : "reqDt",         headerText : "의뢰일자", width : 80} ,
		{ dataField : "reqDeptNm",     headerText : "의뢰부서", width : "15%", style : "tbLft"} ,
		{ dataField : "sampleArivDt",  headerText : "시료도착일", width : 80} ,
		{ dataField : "deadlineDt",    headerText : "처리기한", width : 80} ,
		{ dataField : "reqUserNm",     headerText : "의뢰담당자", width : "8%"} ,
		{ dataField : "reqJdg",        headerText : "의뢰판정", visible : false ,
			labelFunction : (rowIndex, columnIndex, value, headerText, item) => {
				return (trim(value) == "L11001")?"적합":"부적합";
			}
		},
		{ dataField : "apprId", headerText : "결제상세보기", visible: false, width : "5%",
			labelFunction : function(rowIndex, columnIndex, value, headerText, item) {
				return emptyString;
			},
			renderer : {
				type : "IconRenderer",
				iconWidth : 20, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
				iconHeight : 20,
				iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
					"default" : "../../../img/icon_search.gif" // default
				},
				onclick : function(rowIndex, columnIndex, value, item) {
					apprDtlPop.open({reqNo:item.reqNo, apprId:item.apprId});
				}
			}
		},
		{ dataField : "apprSeq",       headerText : "결재순번", visible : false},
		{ dataField : "apprNo",        headerText : "결재순번", visible : false},
		{ dataField : "apprDegree",    headerText : "결재단계", visible : false,
			renderer : {
				type : "BarRenderer",
				min : 0,
				max : 100,
				showLabel: false
			},
			expFunction : function(rowIndex, columnIndex, item, dataField) {
				return Number(item.apprDegree/2 * 100);
			},
			showLabel: false
		} ,
		{ dataField : "degree",     headerText : "차수", visible : false,
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return item.apprNo+' / '+2
			}
		} ,
		{ dataField : "entpNm",        headerText : "의뢰업체명", 		width : "18%", 	style : "tbLft"} ,
		{ dataField : "reqObjSeNm",    headerText : "검사목적", 		width : "10%", 	style : "tbLft", visible : false}, //검사목적_L04
		{ dataField : "reqSe1Nm",      headerText : "의뢰구분1", 		width : "7%", 	style : "tbLft"},
		{ dataField : "reqSe2Nm",      headerText : "의뢰구분2", 		width : "7%", 	style : "tbLft"},
		{ dataField : "reqSe3Nm",      headerText : "의뢰구분3", 		width : "7%", 	style : "tbLft"},
		{ dataField : "reportSeNm",    headerText : "성적서양식", 		width : "13%", 	style : "tbLft"},
		{ dataField : "reReqIdx",      headerText : "재검의뢰번호", 	width : "10%"},
		{ dataField : "sampleInfoSe",  headerText : "시료정보구분", 	visible : false},
		{ dataField : "reqState",  	   headerText : "진행상태", 		width : 80, style : "tbLft"},
		{ dataField : "reqStateCd",  	   headerText : "진행상태코드", visible : false}
	];
}
/*
 * 결과입력 항목목록 그리드 컬럼 레이아웃
 */
function getItmGrpGridcolumnLayout() {
	return [
		{ dataField : "reqNo",         headerText : "의뢰번호" , visible : false} ,
		{ dataField : "itmCd",         headerText : "시험항목코드" , visible : false} ,
		{ dataField : "itmNm",         headerText : "시험항목", style : "tbLft"} , //시험항목명
		{ dataField : "labCd",         headerText : "연구소부서" , visible : false}
	];

}

/*
 * 결과입력 항목목록 그리드
 */
function initItmGrpGird(itmGrpGridId, height, codeList) {
	var columnLayout = getItmGrpGridcolumnLayout();
	AUIGrid.create(itmGrpGridId, columnLayout, { //시료 그리드
		selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
		triggerSelectionChangeOnCell:true,
		editable:false, //수정여부
		showRowCheckColumn : false,// 체크박스 표시 설정
		noDataMessage:"조회 목록이 없습니다.",
		height:height
	});
}

/*
 * 시료 목록 그리드 컬럼 레이아웃
 */
function getMcrnDiarGridcolumnLayout (mcrnDiarGridId, codeList) {
	var jdgFomLst   = getCodeList(codeList, "L25"); //결과유형
	var choicLst    = getCodeList(codeList, "L28"); //적합/부적합구분

	var myEditRenderer = function(a,b) {
		myEditCache = {
			type : "DropDownListRenderer",
			list : _.filter(choicLst, function(value){ return value.code == a || value.code == b }),
			keyField : "code", // key 에 해당되는 필드명
			valueField : "codeName" // value 에 해당되는 필드명
		};
		return myEditCache;
	};

	var fnSearchMdumMakeFuc = function(rowIndex, columnIndex, value, item) {
		fnSearchMdumMake(rowIndex, item.mdumMakeIdx);
	}

	return [
		{ dataField : "mcrnDiarIdx",   	headerText : "표준균주분석일지Idx" , visible : false},
		{ dataField : "diarSeq",   		headerText : "표준균주분석일지번호" , visible : false},
		{ dataField : "reqNo",         	headerText : "의뢰번호" , visible : true, editable: false},
		{ dataField : "smpNo",         	headerText : "시료번호" , visible : true, editable: false},
		{ dataField : "itmSeq",         headerText : "항목순번", width:35, editable : false, visible : false} ,
		{ dataField : "prdlstCd",       headerText : "시료유형코드" , visible : false},
		{ dataField : "prdLstNm",       headerText : "시료유형명" , style : "tbLft", visible : false},
		{ dataField : "brandNm",        headerText : "브랜드" , style : "tbLft", editable : false, width:"10%"},
		{ dataField : "smpNm",         	headerText : "시료명" , style : "tbLft", editable : false, width:"20%"},
		{ dataField : "mdumMakeIdx",    headerText : "배지제조idx" , visible : false},
		{ dataField : "mdumNm",         headerText : "배지명" , style : "tbLft", editable : false, width:"13%"},
		{ dataField : "pasgImg",		headerText : '<span class="grid-icon-diar"></span>',  width: 25,
			editable : false,
			renderer : searchIconRenderer(fnSearchMdumMakeFuc)
		},
		{ dataField : "makeDt",         headerText : "배지제조일", 	width:100, editable : false},
		{ dataField : "spec",         	headerText : "기준", 			width:"13%", editable : false},
		{ dataField : "jdgFomCd",      	headerText : "결과유형", 		visible : false } ,
		{ dataField : "mcrn2n",        	headerText : "검사시료수", 	dataType : "numeric", visible : false},
		{ dataField : "repsItmNm",     	headerText : "항목명", 		visible : false} , //대표시험항목명
		{ dataField : "itmNm",         	headerText : "세부항목", 		visible : false} , //시험항목명
		{ dataField : "choicFit",      	headerText : "기준적합값", 	visible : false} ,
		{ dataField : "choicImpropt",  	headerText : "기준부적합", 	visible : false} ,
		{ dataField : "rstVal",         headerText : "결과값", 		width:"10%", style : "tbLft",
			labelFunction : (rowIndex, columnIndex, value, headerText, item) => {
				if(item.jdgFomCd === "L25002") {
					return gridComboLabel(choicLst, value);
				}
				return value;
			},
			editRenderer : {
				type : "ConditionRenderer", // 조건에 따라 editRenderer 사용하기. conditionFunction 정의 필수
				conditionFunction: (rowIndex, columnIndex, value, item, dataField) => {
					// 특정 조건에 따라 미리 정의한 editRenderer 반환.
					if(item.jdgFomCd === "L25002") {
						return myEditRenderer(item.choicFit, item.choicImpropt);
					}
				}
			}
		},
		{ dataField : "cmplDt",         headerText : "완료일", width:100,
			dataType : "date",
			editRenderer : calendarRenderer

		}, //결과입력일 자동
		{ dataField : "fileId",         headerText : "첨부파일아이디", visible : false},
		{
			dataField : "fileIdDtl",
			headerText : "첨부",
			editable: false,
			width:40,
			labelFunction : fileLabel,
			renderer : {
				type : "IconRenderer",
				iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
				iconHeight : 16,
				iconPosition : "aisleRight",
				iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
					"default" : fileIcon // default
				},
				onclick : (rowIndex, columnIndex, value, item) => {
					fnAddDiarDtlFile(value, "AD01", mcrnDiarGridId, item.diarSeq);
				}
			}
		},
		{ dataField : "etc",      headerText : "<span style='float:left' class='mgL5'>성상</span>", 	width:"20%", style : "tbLft"}
	];
}

/*
 * 시료 목록 그리드 컬럼 레이아웃2
 */
function getItmSmpGridcolumnLayout(mcrnDiarGridId, state) {
	return [{
		dataField: "reqNo",
		headerText: "의뢰번호",
		visible: false
	}, {
		dataField: "smpNo",
		headerText: "시료번호",
		width: 100
	}, {
		dataField: "brandNm",
		headerText: "브랜드",
		style: "tbLft",
		editable: false,
		width: "10%"
	}, {
		dataField: "itmSeq",
		headerText: "항목순번",
		width: "8%",
		visible: false
	}, {
		dataField: "prdlstCd",
		headerText: "시료유형코드",
		visible: false
	}, {
		dataField: "prdLstNm",
		headerText: "시료유형명",
		style: "tbLft",
		visible: false
	}, {
		dataField: "smpNm",
		headerText: "시료명",
		style: "tbLft"
	}, {
		dataField: "fileNm",
		headerText: "파일명",
		style: "tbLft",
		visible: state
	}, {
		dataField: "fileIdDtl",
		headerText: "첨부파일",
		width: "10%",
		editable: false,
		visible: state,
		labelFunction: fileLabel,
		renderer: {
		type: "IconRenderer",
			iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
			iconHeight: 16,
			iconPosition: "aisleRight",
			iconTableRef: { // icon 값 참조할 테이블 레퍼런스
				default: fileIcon // default
			},
			onclick: (rowIndex, columnIndex, value, item) => {
				fnAddItmDiarFile(item.fileIdDtl, "AD02", mcrnDiarGridId);
			},
		},
	}, {
		dataField: "delDiarFileId",
		headerText: "파일삭제",
		width: 60,
		editable: false,
		visible: state,
		renderer: {
			type: "TemplateRenderer"
		},
		labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
			if (fnIsEmpty($.trim(item.fileIdDtl)) || item.fileIdDtl == '0') {
				value = " ";
			} else {
				value = '<span onclick=fnDelItmDiarFile("' + item.fileIdDtl + '","' + item.reqNo + '","' + item.smpNo + '","' + item.itmSeq + '","' + mcrnDiarGridId + '") class="grid-icon-file-del"></span>';
			}
			return value;
		},
	}, {
		dataField: "etc",
		headerText: "비고",
		style: "tbLft",
		visible: state
	},];
}

/*
 * 시료 목록 그리드
 */
function initMcrnDiarGird (mcrnDiarGridId, type, codeList) {
	let columnLayout = getMcrnDiarGridcolumnLayout(mcrnDiarGridId, codeList);
	let chk = false;
	let state = true;
	if(type !== 1) {
		state = false;
		if (type === 2) {
			chk = false;
		} else {
			chk = true;
		}
		columnLayout = getItmSmpGridcolumnLayout(mcrnDiarGridId, !chk);
	}
	AUIGrid.create(mcrnDiarGridId, columnLayout, {	//시료 그리드
		selectionMode : "multipleCells", // 선택모드 (기본값은 singleCell 임)
		triggerSelectionChangeOnCell:true,
		showStateColumn : state,
		editable: state, //수정여부
		showRowCheckColumn : true,// 체크박스 표시 설정
		noDataMessage: "시료 목록이 없습니다."
	});
	// 날짜 입력 유효성검사
	AUIGrid.bind(mcrnDiarGridId, "cellEditEndBefore", (event) => {
		const {dataField, value} = event;
		if(dataField === 'cmplDt') {
			return calendarValidator(event);
		}
		return value;
	});
}
/*
 * 파일 셋팅
 */
function initAdFile (form) {
	var fileOptions = fileUploadOpt(form, "fileId", "fileuploader");
	fileObj  = $("#fileuploader").uploadFile(fileOptions);
}


/*
 * 분석일지 추가정보 그리드 생성
 */
function initAddInfoGrid(addInfoGridId, codeList){
	let columnLayout = getAddInfoGridcolumnLayout(addInfoGridId, codeList);
	AUIGrid.create(addInfoGridId, columnLayout, { //추가정보 그리드
		selectionMode : "singleRow",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		showAutoNoDataMessage : false,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
	});
}
/*
 * 분석일지 추가정보 그리드 컬럼레이아웃
 */
function getAddInfoGridcolumnLayout (mcrnDiarGridId, codeList) {
	var addInfoDiv = getCodeList(codeList, "L38"); //추가정보구분

	return [
		{ dataField : "reqNo",         headerText : "의뢰번호" , visible : false} ,
		{ dataField : "addSeq",         headerText : "일련번호", visible : false } ,
		{ dataField : "addDiv",         headerText : "구분", width : 120,
			renderer : {
				type : "DropDownListRenderer",
				list : addInfoDiv,
				keyField : "code", // key 에 해당되는 필드명
				valueField : "codeName" // value 에 해당되는 필드명
			},
		} ,
		{ dataField : "rmk",         headerText : "비고", width: "*"} ,
	];
}