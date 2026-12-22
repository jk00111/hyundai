var myEditCache = null;

/*
 * 결과입력 의뢰 그리드 생성
 */
function initReqGird(reqGridId, codeList, property) {
    var columnLayout = getReqGridcolumnLayout();

    auiProperty = $.extend({
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        triggerSelectionChangeOnCell: false,
        rowIdField: "reqNo",// RowIdField 설정
        showRowCheckColumn: false,// 체크박스 표시 설정
        rowNumHeaderText: "번호",
        noDataMessage: "조회 목록이 없습니다.",
        rowStyleFunction: function (rowIndex, item) {
            if (item.apprUserId != item.userId) {
                return "my-row-style2";
            }
            return "";
        }
    }, property);

    AUIGrid.create(reqGridId, columnLayout, auiProperty);
}

/*
 * 결과입력 의뢰 그리드 컬럼 레이아웃
 */
function getReqGridcolumnLayout() {
    var emptyString = "";

    var apprDtlPop = new LayerPop('popDiv', '/ar/ar1301P.lims');
    var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');

    var nullString = "";
    return [
        {
            dataField: "rdmsId", headerText: "rdms", editable: false, width: 40,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return nullString;
            },
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "right",
                iconFunction: function (rowIndex, columnIndex, value, item) {
                    return iconSearch;
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    fn_RDMS_Viewer({reqNo: item.reqNo});
                }
            }
        }, //WIS단품코드
        {dataField: "apprSeq", headerText: "결재순번", visible: false},
        {dataField: "apprNo", headerText: "결재순번", visible: false},
        {
            dataField: "apprDegree", headerText: "결재단계", visible: false,
            renderer: {
                type: "BarRenderer",
                min: 0,
                max: 100,
                style: "my-custom-bar",
                showLabel: false
            },
            showLabel: false
        },
        {dataField: "apprDtlCount", headerText: "결재총단계", visible: false},
        {
            dataField: "degree", headerText: "차수", visible: false, width: 50,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return item.apprNo + ' / ' + item.apprDtlCount
            }
        },
        {
            dataField: "apprId", headerText: "결재선", visible: false, width: 50,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return emptyString;
            },
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconTableRef: { // icon 값 참조할 테이블 레퍼런스
                    "default": "../../../img/search.png" // default
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    apprDtlPop.open({reqNo: item.reqNo, apprId: item.apprId});
                }
            }
        },
        {dataField: "pubNm", headerText: "발행자", visible: false},
        {dataField: "pubDt", headerText: "발행날짜", visible: false},
        {dataField: "pubRea", headerText: "발행사유", visible: false, width: 160, style: "tbLft"},
        {dataField: "reqNo", headerText: "의뢰번호", width: 80},
        {dataField: "reqSe1Nm", headerText: "대분류", width: "7%", style: "tbLft"},
        {dataField: "reqSe2Nm", headerText: "중분류", width: "7%", style: "tbLft"},
        {dataField: "reqSe3Nm", headerText: "소분류", width: "7%", style: "tbLft"},
        {dataField: "reqTitle", headerText: "의뢰제목", style: "tbLft", width: "12%"},
        {
            dataField: "reqJdg", headerText: "판정", visible: true, width: 60,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return (trim(value) == "L11001") ? "적합" : (trim(value) == "L11002") ? "부적합" : (trim(value) == "L11004") ? "합격" : (trim(value) == "L11005") ? "불합격" : "";
            },
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                if (trim(value) == "L11002") {
                    return "my-cell-style1";
                }
                // 2019.01.07 안전실 윤준호 주임 요청(불합격 판정일 경우 빨간색,볼드 처리)
                if (trim(value) == "L11005") {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            }
        },
        {dataField: "smpTot", headerText: "시료수(건)", style: "tbLft"},
        {dataField: "notJdgSmpCnt", headerText: "부적합(건)", style: "tbLft"},
        {dataField: "reqDt", headerText: "의뢰일자", width: 80},
        {dataField: "sampleArivDt", headerText: "시료도착일", width: 80},
        {dataField: "deadlineDt", headerText: "처리기한", width: 80},
        {dataField: "reqDeptNm", headerText: "의뢰부서", style: "tbLft"},
        {dataField: "reqUserNm", headerText: "의뢰자", width: 60},
        {dataField: "refUser1Nm", headerText: "참조자1", width: 60},
        {dataField: "refUser2Nm", headerText: "참조자2", width: 60},
        {dataField: "entpNm", headerText: "의뢰업체명", width: "7%", style: "tbLft"},
        {dataField: "reportSeNm", headerText: "성적서", width: "10%", style: "tbLft"},
        {dataField: "reqState", headerText: "진행상태", style: "tbLft"},
        {dataField: "reReqIdx", headerText: "재검의뢰번호", width: 80},
        {
            dataField: "fileId", headerText: "첨부파일", width: 60,
            labelFunction: fileLabel,
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "aisleRight",
                iconFunction: fileIconFunction,
                onclick: function (rowIndex, columnIndex, value, item) {
                    filePop.open({fileId: value, fileSe: "AR01", objId: '', editYn: "N"});
                }
            }
        },
        {dataField: "sampleInfoSe", headerText: "시료정보구분", visible: false},
        {dataField: "skillId", headerText: "기책ID", visible: false},
        {dataField: "apprId", headerText: "결재ID", visible: false},
        {dataField: "apprUserId", headerText: "결재자ID", visible: false},
        {dataField: "userId", headerText: "userID", visible: false}
    ];
}

/*
 * 결과입력 시료 그리드  생성
 */
function initSmpGird(smpGridId, codeList, property) {

    auiProperty = $.extend({
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        triggerSelectionChangeOnCell: false,
        showRowCheckColumn: false,// 체크박스 표시 설정
        rowNumHeaderText: "번호",
        noDataMessage: "조회 목록이 없습니다."
    }, property);

    AUIGrid.create(smpGridId, getSmpGridcolumnLayout(codeList), auiProperty);
}

function initSmpGirdChk(smpGridId, codeList, property) {

    auiProperty = $.extend({
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        triggerSelectionChangeOnCell: false,
        showRowCheckColumn: true,// 체크박스 표시 설정
        rowNumHeaderText: "번호",
        noDataMessage: "조회 목록이 없습니다."
    }, property);

    AUIGrid.create(smpGridId, getSmpGridcolumnLayout(codeList), auiProperty);
}

/*
 * 결과입력 시료 그리드 컬럼 레이아웃
 */
function getSmpGridcolumnLayout(codeList) {
    var smpUnitList = getCodeList(codeList, "L37"); //단위
    var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');
    var nullString = "";
    return [
        {
            dataField: "rdmsId", headerText: "rdms", editable: false, width: 40,
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "right",
                iconFunction: function (rowIndex, columnIndex, value, item) {
                    return iconSearch;
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    fn_RDMS_Viewer({reqNo: item.reqNo, smpNo: item.smpNo});
                }
            }
        },
        {dataField: "reqNo", headerText: "의뢰번호", editable: false, visible: false},
        {dataField: "smpNo", headerText: "시료번호", editable: false, width: 80},
        {dataField: "smpNm", headerText: "시료명", style: "tbLft"},
        {dataField: "prdlstCd", headerText: "식약처유형코드", visible: false},
        {dataField: "prdlstNm", headerText: "유형", editable: false, style: "tbLft"}, //식약처유형명
        {dataField: "smpQy", headerText: "시료량", width: 60},
        {
            dataField: "smpUnit", headerText: "시료단위",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(smpUnitList, value);
            },
            editRenderer: {
                type: "DropDownListRenderer",
                list: smpUnitList,
                keyField: "code", // key 에 해당되는 필드명
                valueField: "codeName", // value 에 해당되는 필드명
            }
        },
        {
            dataField: "smpJdg", headerText: "판정", visible: true, width: 70,

            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                if (trim(value) == "부적합") {
                    return "my-cell-style1";
                }
                if (trim(value) == "불합격") {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            }
        },


        {dataField: "pBrandMstCd", headerText: "브랜드마스터코드", visible: false},
        {dataField: "pBrandMstNm", headerText: "브랜드명", visible: false, width: 100},
        {dataField: "aPrcplantNm", headerText: "가공공장명", visible: false},
        {dataField: "aSlthuNm", headerText: "도축장명", visible: false},
        {dataField: "mnfct", headerText: "제조원", width: 100},
        {dataField: "smpEntpNm", headerText: "시료업체명", width: 100},
        {dataField: "shlifeDt", headerText: "유통기한", visible: false, width: 100}, //유통기한은 date 아닌 텍스트로
        {
            dataField: "packDt", headerText: "제조일/포장일", visible: false, width: 100,
            dataType: "date", formatString: "yyyy-mm-dd", editRenderer: calendarRenderer
        },//제조포장일
        {dataField: "aIdntfcNo", headerText: "개체이력번호", visible: false, style: "tbLft"},
        {dataField: "pItemMnftNo", headerText: "품목제조신고/보고번호", width: 130, visible: false}, //품목제조신고보고번호
        {dataField: "fFarmPlantCd", headerText: "농장코드", visible: false},
        {dataField: "fFarmPlantNm", headerText: "농장명", visible: false},
        {dataField: "fMkerNm", headerText: "생산자명", visible: false},
        {
            dataField: "fEcoYn", headerText: "친환경여부", visible: false, width: 100,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel([{code: "Y", codeName: "Y"}, {code: "N", codeName: "N"}], value);
            },
            editRenderer: ddlLstRenderer([{code: "Y", codeName: "Y"}, {code: "N", codeName: "N"}])
        }, //F친환경여부YN_Y친환경
        {dataField: "fTrtmtCrtfcNo", headerText: "취급자인증번호", visible: false, width: 100},
        {dataField: "fMakerCrtfcNo", headerText: "생산자인증번호", visible: false},
        {dataField: "mFarmFishCd", headerText: "양식장코드", visible: false},
        {dataField: "mFarmFishNm", headerText: "양식장명", visible: false},
        {dataField: "aEcoYn", headerText: "친환경여부", visible: false}, //A친환경여부YN_Y친환경
        {dataField: "aTrtmtCrtfcNo", headerText: "취급자인증번호", visible: false},
        {dataField: "aMakerCrtfcNo", headerText: "생산자인증번호", visible: false},
        {dataField: "smpRm", headerText: "비고"},//시료비고
        {dataField: "pLabelReqYn", headerText: "표시사항의뢰", visible: false, width: 80, renderer: checkBoxEditRenderer}, // 표시사항의뢰여부
        {
            dataField: "lmFileId", headerText: "첨부", editable: false, width: "5%",
            labelFunction: fileLabel,
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "aisleRight",
                iconTableRef: { // icon 값 참조할 테이블 레퍼런스
                    "default": "../../../img/add_file.png" // default
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    filePop.open({fileId: value, fileSe: "LM01", objId: '', editYn: "N"});
                }
            }
        }, //표시사항첨부파일ID
        {
            dataField: "wisCd", headerText: "WIS코드", editable: false, width: 70,
            /*renderer : {
                  type : "IconRenderer",
                  iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                  iconHeight : 16,
                  iconPosition : "aisleRight",
                  iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
                      "default" : "../../../img/search.png" // default
                  },
                  onclick : function(rowIndex, columnIndex, value, item) {
                      //addImgFile(rowIndex, columnIndex, item);
                  }
                }*/
        }  //WIS단품코드
    ];
}

/*
 * 결과입력 항목목록 그리드
 */
function initItmGrpGird(itmGrpGridId, codeList) {
    var columnLayout = getItmGrpGridcolumnLayout();
    AUIGrid.create(itmGrpGridId, columnLayout, { //시료 그리드
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        triggerSelectionChangeOnCell: true,
        editable: false, //수정여부
        showRowCheckColumn: false,// 체크박스 표시 설정
        enableSorting: true, //정렬 가능 여부
        rowNumHeaderText: "번호",
        noDataMessage: "조회 목록이 없습니다."
    });
}

/*
 * 결과입력 항목목록 그리드 컬럼 레이아웃
 */
function getItmGrpGridcolumnLayout() {
    return [
        {dataField: "reqNo", headerText: "의뢰번호", visible: false},
        {dataField: "itmCd", headerText: "시험항목코드", visible: false},
        {dataField: "itmNm", headerText: "시험항목", style: "tbLft"}, //시험항목명
        {dataField: "labCd", headerText: "시험분야", visible: false}
    ];

}

/*
 * 결과입력 항목 그리드 생성
 */
function initItmGird(itmGridId, codeList, rstSe) {
    AUIGrid.create(itmGridId, getItmGridcolumnLayout(codeList), {
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        editable: (rstSe == 'ar09' || rstSe == 'ar10') ? true : false, //수정여부
        rowNumHeaderText: "번호",
        noDataMessage: "조회 목록이 없습니다."
    });

    itmGridEvent(itmGridId, codeList, rstSe);
}

/*
 * 결과입력 항목 이벤트
 */
function itmGridEvent(itmGridId, codeList, rstSe) {
    var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
    var JdgColums = ["mxmmVal", "mxmmSe", "mimmVal", "mimmSe", "choicFit", "choicImpropt", "jdgFomCd", "rstVal", "valdManli"]; //판정기준칼럼
    var selectionColums = ["choicFit", "choicImpropt"];
    var markColums = ["rstVal", "valdManli", "jdgFomCd"];

    var repeatPop = new LayerPop('popDiv', '/ar/ar0901P.lims');
    const descriptionPopUp = new LayerPop('popDiv', "ar09/ar0903P.lims");

    AUIGrid.bind(itmGridId, "cellEditBegin", (event) => {
        //2/3군법 결과 필드는 팝업을 통해서만 입력
        const {dataField, item} = event;
        if (dataField === 'rstVal') {
            const {jdgFomCd} = item;
            if ((jdgFomCd === 'L25003' || jdgFomCd === 'L25004')) {
                let data = event.item;
                delete data._$uid;
                if (data.mcrn2n === 0 || data.mcrn2n === "0") {
                    alert('검사시료수가 입력되지 않았습니다.');
                    return false;
                }
                data.itmNm = (fnIsEmpty(data.itmNm)) ? data.repsItmNm : data.itmNm;
                repeatPop.open($.param(data));
                return false;
            }
            if (jdgFomCd === 'L25005') {
                const {reqNo, rstVal, smpNo, itmCd, itmSeq} = item;
                const param = {reqNo, rstVal, smpNo, itmCd, itmSeq};
                descriptionPopUp.open(param);
                return false;
            }
        }
    });

    //항목수정시
    AUIGrid.bind(itmGridId, "cellEditEnd", function (event) {
        if (event.dataField == "L25002" && _.contains(selectionColums, event.dataField)) {
            myEditCache = null;
        }

        /*
        자동판정
           항목에 세부시험항목이 존재하는 경우 세부시험항목의 판정이 하나라도 부적합인경우 그 대표시험항목은 부적합이다.
        */
        if (_.contains(JdgColums, event.dataField)) {
            if (!fnIsEmpty(event.item.rstVal) && !fnIsEmpty(event.item.jdgFomCd)) { //결과값/결과유형 이 null이 아닐때
                var resultJdg = autoJdg(event.item);
                AUIGrid.updateRow(itmGridId, {itmJdg: resultJdg}, event.rowIndex);

                if (event.item.itmCd != event.item.repsItmCd && rstSe == 'ar09') { // 세부시험항목의 판정이 변경된 경우
                    repsItmJdg(itmGridId, event.item.repsItmCd);
                }
            }
        }

        //표기값입력
        if (_.contains(JdgColums, event.dataField)) {
            var markVal = markValChange(event.item, choicLst);
            AUIGrid.updateRow(itmGridId, {markVal: markVal}, event.rowIndex);
        }

    });

}

// 시험 항목 결과값 입력 서술형 입력 팝업 리턴
function getDescriptionRstValPopUpParam(popUpParam) {
    const TEST_ITEM_GRID = "#grid03_wrap";
    const selectedRow = AUIGrid.getSelectedItems(TEST_ITEM_GRID);
    if (selectedRow.length < 1) {
        return;
    }
    const {rowIndex} = selectedRow[0];
    AUIGrid.updateRow(TEST_ITEM_GRID, popUpParam, rowIndex);
}

/*
 * 결과입력 항목 그리드 컬럼 레이아웃
 */
function getItmGridcolumnLayout(codeList) {
    var itmJdgLst = getCodeList(codeList, "L11"); //판정
    var jdgFomLst = getCodeList(codeList, "L25"); //결과유형
    var mimmSeLst = getCodeList(codeList, "L26"); //하한구분
    var mxmmSeLst = getCodeList(codeList, "L27"); //상한구분
    var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
    var intmLst = getCodeList(codeList, "L34"); //장비
    var labDeptLst = getCodeList(codeList, "labDept");
    var testMthLst = getCodeList(codeList, "testMth"); //시험방법
    var unitLst = getCodeList(codeList, "L29"); //단위
    mimmSeLst.unshift({code: "", codeName: " "}); //하한구분 null 선택 추가
    mxmmSeLst.unshift({code: "", codeName: " "}); //상한구분 null 선택 추가

    testMthLst.unshift({code: "", codeName: " "}); //시험방법 null 선택 추가
    intmLst.unshift({code: "", codeName: " "}); //장비 null 선택 추가

    var myEditRenderer = function (a, b) {
        myEditCache = {
            type: "DropDownListRenderer",
            list: _.filter(choicLst, function (value) {
                return value.code == a || value.code == b
            }),
            keyField: "code", // key 에 해당되는 필드명
            valueField: "codeName" // value 에 해당되는 필드명
        };
        return myEditCache;
    };

    var myInputEditRenderer = {
        type: "InputEditRenderer",
        validator: function (oldValue, newValue, rowItem, dataField) {
            if (rowItem.jdgFomCd == "L25001") {//수치형 validator
                var isValid = (fnIsEmpty(rowItem.mxmmSe) && fnIsEmpty(rowItem.mimmSe)) ? false : true;
                return {"validate": isValid, "message": newValue + " 수치형기준값을 입력하세요."};
            }
        }
    };

    var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');
    var nullString = "";

    return [
        {
            dataField: "rdmsId", headerText: "rdms", editable: false, width: 40,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return nullString;
            },
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "right",
                iconFunction: function (rowIndex, columnIndex, value, item) {
                    return iconSearch;
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    fn_RDMS_Viewer({reqNo: item.reqNo, smpNo: item.smpNo, itmSeq: item.itmSeq});
                }
            }
        },
        {dataField: "itmGrpSeq", headerText: "아이템그룹번호", visible: false},
        {dataField: "reqNo", headerText: "의뢰번호", visible: false, editable: false},
        {dataField: "smpNo", headerText: "시료번호", visible: false, editable: false},
        {dataField: "itmSeq", headerText: "시험항목순번", visible: false, editable: false, dataType: "numeric"},
        {dataField: "repsItmCd", headerText: "대표시험항목코드", visible: false},
        {dataField: "smpNm", headerText: "시료명", visible: false, style: "tbLft"},//팝업사용
        {dataField: "repsItmNm", headerText: "항목명", editable: false, style: "tbLft"}, //대표시험항목명
        {dataField: "dtlItmYn", headerText: "상세시험험항목존재여부YN_N없음", visible: false},
        {dataField: "itmCd", headerText: "시험항목코드", visible: false},
        {dataField: "itmNm", headerText: "세부항목", editable: false, style: "tbLft"}, //시험항목명
        {
            dataField: "labCd", headerText: "시험분야", editable: false, width: 80,
            descendants: ["rstId"], // 자손 필드들
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(labDeptLst, value);
            }
        },
        {dataField: "rstId", headerText: "담당자", visible: false}, //결과등록자ID
        {dataField: "rstNm", headerText: "담당자", editable: false, width: 60},
        {
            dataField: "rstVal", headerText: "결과값",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (item.jdgFomCd === "L25002") {
                    return gridComboLabel(choicLst, value);
                }
                return value;
            },
            editRenderer: {
                type: "ConditionRenderer", // 조건에 따라 editRenderer 사용하기. conditionFunction 정의 필수
                conditionFunction: (rowIndex, columnIndex, value, item, dataField) => {
                    // 특정 조건에 따라 미리 정의한 editRenderer 반환.
                    if (item.jdgFomCd === "L25002") {
                        return myEditRenderer(item.choicFit, item.choicImpropt);
                    }
                }
            }
        },
        {dataField: "markVal", headerText: "표기값"},
        {
            dataField: "itmJdg", headerText: "판정", width: 70,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(itmJdgLst, value);
            }, editRenderer: ddlLstRenderer(itmJdgLst),
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                if (trim(value) == "L11002") {
                    return "my-cell-style1";
                }
                if (trim(value) == "L11005") {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            }
        }, //항목판정L11
        {
            dataField: "jdgFomCd", headerText: "결과유형", style: "tbLft",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(jdgFomLst, value);
            }, editRenderer: ddlLstRenderer(jdgFomLst)
        }, //판정형식L25
        {dataField: "specVal", headerText: "기준값", style: "tbLft"}, //기준규격
        {
            dataField: "unitCd", headerText: "단위",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(unitLst, value);
            }, editRenderer: ddlLstRenderer(unitLst)
        },
        {
            dataField: "valdManli",
            headerText: "유효자리",
            dataType: "numeric",
            editRenderer: numberRenderer
        },
        {
            dataField: "mimmVal", headerText: "기준하한", dataType: "numeric",
            editRenderer: demicalRenderer
        }, //하한값
        {
            dataField: "mimmSe", headerText: "하한구분",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(mimmSeLst, value);
            }, editRenderer: ddlLstRenderer(mimmSeLst)
        }, //하한구분L26
        {
            dataField: "mxmmVal", headerText: "기준상한",
            editRenderer: demicalRenderer
        }, //상한값
        {
            dataField: "mxmmSe", headerText: "상한구분",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(mxmmSeLst, value);
            }, editRenderer: ddlLstRenderer(mxmmSeLst)
        }, //상한구분L27
        {
            dataField: "choicFit", headerText: "기준적합값",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(choicLst, value);
            }, editRenderer: ddlLstRenderer(choicLst)
        }, //선택형적합L28
        {
            dataField: "choicImpropt", headerText: "기준부적합", width: 100,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(choicLst, value);
            }, editRenderer: ddlLstRenderer(choicLst)
        }, //선택형부적합L28
        {dataField: "mcrn2n", headerText: "검사시료수", dataType: "numeric", editRenderer: numberRenderer},
        {
            dataField: "mcrn2m", headerText: "허용기준",
            editRenderer: {
                type: "InputEditRenderer",
            }
        },
        {dataField: "mcrn2c", headerText: "최대허용시료수", dataType: "numeric", width: 90, editRenderer: numberRenderer},
        {dataField: "mcrn3m", headerText: "최대허용한계치", dataType: "numeric", width: 90, editRenderer: demicalRenderer},
        {
            dataField: "intmCd", headerText: "장비", dataType: "numeric",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(intmLst, value);
            }, editRenderer: ddlLstRenderer(intmLst)
        },//실험장비L34
        {
            dataField: "testMthIdx", headerText: "실험방법",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(testMthLst, value);
            },
            editRenderer: {
                type: "DropDownListRenderer",
                listFunction: function (rowIndex, columnIndex, item, dataField) {
                    return _.filter(testMthLst, function (value) {
                        return _.contains(item.testMths.split(','), value.code);
                    });
                },
                keyField: "code", // key 에 해당되는 필드명
                valueField: "codeName" // value 에 해당되는 필드명
            }
        }, //실험방법IDX
        {dataField: "uncrt", headerText: "측정불확도"},
        {
            dataField: "fileId", headerText: "첨부", editable: false, width: "5%",
            labelFunction: fileLabel,
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "aisleRight",
                iconTableRef: { // icon 값 참조할 테이블 레퍼런스
                    "default": "../../../img/add_file.png" // default
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    filePop.open({fileId: value, fileSe: "AR01", objId: '', editYn: "N"});
                }
            }
        },
        {dataField: "testMths", headerText: "실험방법s", visible: false}, //실험방법s
        {dataField: "mcrnDiarIdx", headerText: "표준균주분석일지IDX", visible: false},
        {dataField: "rstDate", headerText: "결과등록일시", visible: false},
        {dataField: "piamKorNm", headerText: "단서조항명", visible: false},
        {dataField: "sorc", headerText: "출처", visible: false},
        {dataField: "rstCnfmYn", headerText: "결과확인", visible: false},//결과확인여부YN_Y결과확인
        {dataField: "repsItmCnt", headerText: "세부시험항목갯수", visible: false},
        {dataField: "brofcId", headerText: "점담당자ID", visible: false} //점 담당자ID
    ];

}

/******************* 결과입력 항목 처리  *******************/

/*
 * 표기값 자동입력
 */
function markValChange(row, choicLst) {
    var markVal = null;
    switch (row.jdgFomCd) {
        case "L25001": //최대/최소
            markVal = truncateDecimals(Number(row.rstVal), row.valdManli);//결과값 표기자리 이하 버림
            break;
        case "L25002": //적/부텍스트
            markVal = gridComboLabel(choicLst, row.rstVal);
            break;
        case "L25003": //3군법
            markVal = row.rstVal;
            break;
        case "L25004": //2군법
            markVal = row.rstVal;
            break;
        case "L25005": //서술형
            markVal = row.rstVal;
            break;
        case "L25006": //결과없음
            markVal = row.rstVal;
            break;
        case "L25008": //기준 이하
            markVal = gridComboLabel(choicLst, row.rstVal);
            break;
        case null:
            break;
        default:
            break;
    }

    return markVal;
}

/*
 * 자동판정
 */
function autoJdg(row) {
    var resultJdg = "";
    switch (row.jdgFomCd) {
        case "L25001": //최대/최소
            resultJdg = digitalJdg(row);
            break;
        case "L25002": //적/부텍스트
            resultJdg = selectionJdg(row);
            break;
        case null:
            alert('결과유형을 지정해주세요.');
            break;
        default:
            break;
    }
    return resultJdg;
}

/*
 * 대표시험항목 판정
 */
function repsItmJdg(gridId, repsItmCd) {
    var notDtlItmLst = _.filter(AUIGrid.getGridData(gridId), function (value) {
        return (value.repsItmCd == repsItmCd)
            && (value.itmCd != value.repsItmCd)
            && (value.itmJdg == 'L11002');
    });
    var rows = AUIGrid.getRowIndexesByValue(gridId, "itmCd", repsItmCd);
    var itmJdg = (notDtlItmLst.length > 0) ? "L11002" : "L11001";

    AUIGrid.updateRow(gridId, {itmJdg: itmJdg}, rows[0]);
}

/*
 * 수치형판정 L11001:적합, L11002:부적합 mxmmSe:상한, mimmSe:하한
 */
function digitalJdg(row) {

    //결과값 미입력시 판정초기화
    if (fnIsEmpty(row.rstVal)) return null;
    //하한,상한 모두 입력되지 않은경우
    if (fnIsEmpty(row.mxmmSe) && fnIsEmpty(row.mimmSe)) return null;

    var matcher = /^\d*[0-9](\.\d*[0-9])?$/; // 정규식
    //결과값이 문자형인경우 부적합
    if (!matcher.test(row.rstVal)) {
        return "L11002";
    }


    var resultJdg = "";
    //하한기준
    if (row.mimmSe == "L26001") {
        resultJdg = (row.rstVal >= Number(row.mimmVal)) ? "L11001" : "L11002";
    } else {
        resultJdg = (row.rstVal > Number(row.mimmVal)) ? "L11001" : "L11002";
    }

    if ((resultJdg == "L11002") || fnIsEmpty(row.mxmmSe)) return resultJdg;

    //상한기준
    if (row.mxmmSe == "L27001") {
        resultJdg = (row.rstVal <= Number(row.mxmmVal)) ? "L11001" : "L11002";
    } else {
        resultJdg = (row.rstVal < Number(row.mxmmVal)) ? "L11001" : "L11002";
    }


    return resultJdg;
}

/*
 * 선택형판정
 */
function selectionJdg(row) {
    return (row.rstVal == row.choicFit) ? "L11001" : "L11002";
}

//시험항목 그리드 동적헤더
function itmLayout(itmGridId, headerType) {
    var showCol = [];
    var hideCol = [];

    var a = ["valdManli", "mxmmVal", "mxmmSe", "mimmVal", "mimmSe"]; //수치
    var b = ["choicFit", "choicImpropt"]; //선택
    var c = ["mcrn2m", "mcrn2n", "mcrn2c", "mcrn3m"]; //2/3

    switch (headerType) {
        case "01"://수치형
            showCol = a;
            hideCol = b.concat(c);
            break;
        case "02"://선택형
            showCol = b;
            hideCol = a.concat(c);
            break;
        case "03"://2/3군법
            showCol = c;
            hideCol = a.concat(b);
            break;
        case "04"://서술형
            showCol = [];
            hideCol = a.concat(b, c);
            break;
        case "05"://전체
            showCol = a.concat(c);
            hideCol = [];
            break;
        default:
            break;
    }

    AUIGrid.hideColumnByDataField(itmGridId, hideCol);
    AUIGrid.showColumnByDataField(itmGridId, showCol);
}
