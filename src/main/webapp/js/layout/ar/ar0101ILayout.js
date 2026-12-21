$(document).ready(function () {

    function fn_setDate() {
        return new Promise(function (resolve, reject) {
            var flag = false;
            var reqSe2 = document.getElementById('reqSe2').value;
            if (reqSe2 != null) {
                flag = true;
            }
            if (flag) {
                resolve('완료')
            } else {
                reject(Error());
            }

        });
    }

    function fn_chgReqSe() {
        return new Promise(function (resolve, reject) {
            var reqSe2 = document.getElementById('reqSe2').value;
            reqSeTwoChange(reqSe2);
        })
    }

    var fileObj = initFile();
    var reqDt = $('#ar01InfoForm').find('#reqDt').val();
    var deadlineDt = $('#ar01InfoForm').find('#deadlineDt').val();
    var sampleArivDt = $('#ar01InfoForm').find('#sampleArivDt').val();
    var reqNo = $('#ar01InfoForm').find('#reqNo').val();

    if (fnIsEmpty(reqNo)) {

        $('#ar01Btn12').hide();


        var spclCmtDefault = "1. 시험결과에 적합성 진술을 요청하는 경우, 적합성 진술범위와 의사결정규칙에 대해 의견 작성 부탁드립니다."
            + "\n2. 별도 의사결정규칙을 제시하지 않는 경우, 연구소에서 의사결정규칙을 협의하여 결정하도록 하겠습니다."
            + "\n3. '성적서 양식' 선택에서 kOLAS 성적서를 선택하지 않을시, 인정분야 및 범위 내에서 KS Q ISO/IEC 17025 및 인정기준에 따라 "
            + " 성적서가 발급되지 않으며, 해당 성적서는 KOLAS 인정 및 KS Q ISO/IEC 17025와 관련된 효력이 발생 되지 않습니다.";
        //	$('#ar01InfoForm').find('#spclCmt').val(spclCmtDefault);
    }

    fnDatePickerImg("reqDt", reqDt, true);
    fnDatePickerImg("deadlineDt", deadlineDt, true);
    fnDatePickerImg("sampleArivDt", sampleArivDt, true);

    if (fnIsEmpty(reqDt)) {
        $('#deadlineDt').datepicker("setDate", fnDayAdd(fnGetToday(0, 0), 21));
    }

    var data = {
        "list": [{"preCode": "L01"}, {"preCode": "L02"}, {"preCode": "L03"},
            {"preCode": "L05"}, {"preCode": "L06"}, {"preCode": "L07"}, {"preCode": "L08"},
            {"preCode": "L09"}, {"preCode": "L11"}, {"preCode": "L25"}, {"preCode": "L26"},
            {"preCode": "L27"}, {"preCode": "L28"}, {"preCode": "L29"}, {"preCode": "P05"},
            {"preCode": "L36"}, {"preCode": "L37"}
        ]
    };

    var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

    initGrid(codeList);
    initCombo(codeList);
    initEvent(fileObj);
    const SAMPLE_TYPE = {
        PROCESSED_FOOD_WITH_EXPIRATION_DATE_AND_CONSUMPTION_DATE: "L05005",
        PROCESSED_FOOD_WITH_CONSUMPTION_DATE: "L05008",
    };
    smpLayout(SAMPLE_TYPE.PROCESSED_FOOD_WITH_EXPIRATION_DATE_AND_CONSUMPTION_DATE);

    if (!fnIsEmpty(reqNo)) {
        fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: reqNo});
        // 시험항목 목록 초기화
        AUIGrid.setGridData("#grid2_wrap", []);

        fn_setDate().then(fn_chgReqSe);
    }

});

function initGrid(codeList) {

    var smpGridId = "#grid_wrap";
    var itmGridId = "#grid2_wrap";

    var jdgFomLst = getCodeList(codeList, "L25"); //결과유형
    var mimmSeLst = getCodeList(codeList, "L26"); //하한구분
    var mxmmSeLst = getCodeList(codeList, "L27"); //상한구분
    var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
    var unitLst = getCodeList(codeList, "L29"); //단위
    var smpUnitList = getCodeList(codeList, "L37"); // 시료량 단위
    //그리드사용 팝업 객체
    var prdlstCdPop = new LayerPop('bigPopDiv', '/cm/cm1202P.lims'); //자사 유형 팝업
    var brandPop = new LayerPop('popDiv', '/cm/cm0701P.lims'); //브랜드 팝업
    var plantPop = new LayerPop('popDiv', '/cm/cm0801P.lims'); //농장 팝업
    var fishPop = new LayerPop('popDiv', '/cm/cm2501P.lims'); //양식장 팝업
    var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims'); //첨부파일 팝업

    //자사 유형 펑션
    var prdlstCdPopFuc = function (rowIndex, columnIndex, value, item) {
        prdlstCdPop.open();
    }
    //브랜드 펑션
    var brandPopFuc = function (rowIndex, columnIndex, value, item) {
        brandPop.open();
    }
    //농장 펑션
    var plantPopFuc = function (rowIndex, columnIndex, value, item) {
        plantPop.open();
    }
    //양식장 평션
    var fishPopFuc = function (rowIndex, columnIndex, value, item) {
        fishPop.open();
    }
    //표시사항 첨부파일 펑션
    var labelFilePopFuc = function (rowIndex, columnIndex, value, item) {
        if (fnIsEmpty(item.smpNo)) {
            alert('해당 시료가 저장된 이후에 파일을 첨부해주세요.');
        } else {
            filePop.open({fileId: value, fileSe: "LM01", objId: smpGridId, editYn: "Y"});
        }
    }
    //첨부파일 펑션(시험항목)
    var filePopFuc = function (rowIndex, columnIndex, value, item) {
        if (fnIsEmpty(item.itmSeq)) {
            alert('해당 항목이 저장된 이후에 파일을 첨부해주세요.');
        } else {
            filePop.open({fileId: value, fileSe: "AR01", objId: itmGridId, editYn: "Y"});
        }
    }


    var columnLayout = [
        {dataField: "reqNo", headerText: "의뢰번호", visible: false, editable: false},
        {dataField: "smpNo", headerText: "시료번호", editable: false, width: 80},
        {dataField: "smpNm", headerText: "시료명", width: 150, style: "tbLft"},
        {dataField: "prdlstCd", headerText: "자사유형코드", visible: false},
        {dataField: "prdlstNm", headerText: '유형', editable: false}, //자사유형명
        {
            dataField: "prdlstImg", headerText: " ", headerStyle: 'search-icon-header-left', editable: false, width: 25,
            renderer: searchIconRenderer(prdlstCdPopFuc)
        },
        {dataField: "smpQy", headerText: "시료량", width: 60, dataType: "numeric", editRenderer: numberRenderer},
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
        {dataField: "pBrandMstCd", headerText: "브랜드마스터코드", visible: false},
        {
            dataField: "pBrandMstNm", headerText: '브랜드', visible: false, width: 100, editable: false,
            //renderer : searchIconRenderer(brandPopFuc)
        },
        {
            dataField: "pBrandMstImg",
            headerText: " ",
            headerStyle: 'search-icon-header-left',
            editable: false,
            width: 25,
            renderer: searchIconRenderer(brandPopFuc)
        },
        {dataField: "mnfct", headerText: "제조원", width: 80},
        {dataField: "smpEntpNm", headerText: "업체명", width: 80},
        {dataField: "aSlthuNm", headerText: "도축장", visible: false},
        {dataField: "aPrcplantNm", headerText: "가공장", visible: false},
        {
            dataField: "packDt", headerText: "제조일", visible: false, width: 110,
            dataType: "date", formatString: "yyyy-mm-dd", editRenderer: calendarRenderer
        },//제조포장일
        {dataField: "shlifeDt", headerText: "소비기한", visible: false, width: 110},
        {dataField: "aIdntfcNo", headerText: "개체이력번호", visible: false, width: 100},
        {dataField: "pItemMnftNo", headerText: "품목제조번호", visible: false, width: 130,}, //품목제조신고보고번호
        {dataField: "fMkerNm", headerText: "생산자", visible: false}, //F생산자명
        {
            dataField: "fEcoYn", headerText: "친환경여부", visible: false, width: 80,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel([{code: "", codeName: " "}, {code: "Y", codeName: "Y"}, {
                    code: "N",
                    codeName: "N"
                }], value);
            },
            editRenderer: ddlLstRenderer([{code: "", codeName: " "}, {code: "Y", codeName: "Y"}, {
                code: "N",
                codeName: "N"
            }])
        }, //F친환경여부YN_Y친환경
        {dataField: "fTrtmtCrtfcNo", headerText: "취급자인증", visible: false, width: 100},
        {dataField: "fMakerCrtfcNo", headerText: "생산자인증", visible: false, width: 100},
        {dataField: "aEcoYn", headerText: "친환경여부", visible: false}, //A친환경여부YN_Y친환경
        {dataField: "aTrtmtCrtfcNo", headerText: "취급자인증", visible: false},
        {dataField: "aMakerCrtfcNo", headerText: "생산자인증", visible: false},
        {dataField: "smpJdg", headerText: "시료판정L11", visible: false},
        {dataField: "smpRm", headerText: "비고"},//시료비고
        {dataField: "mFarmFishCd", headerText: "양식장코드", visible: false},
        {
            dataField: "mFarmFishNm", headerText: '양식장명', editable: false,
            //renderer : searchIconRenderer(fishPopFuc)
        },
        {
            dataField: "mFarmFishImg",
            headerText: " ",
            headerStyle: 'search-icon-header-left',
            editable: false,
            width: 25,
            renderer: searchIconRenderer(fishPopFuc)
        },
        {dataField: "fFarmPlantCd", headerText: "농장코드", visible: false},
        {
            dataField: "fFarmPlantNm", headerText: '농장명', editable: false,
            //renderer : searchIconRenderer(plantPopFuc)
        },
        {
            dataField: "fFarmPlantImg",
            headerText: " ",
            headerStyle: 'search-icon-header-left',
            editable: false,
            width: 25,
            renderer: searchIconRenderer(plantPopFuc)
        },
        {dataField: "pLabelReqYn", headerText: "표시검토", visible: false, width: 80, renderer: checkBoxEditRenderer}, // 표시사항의뢰여부
        {
            dataField: "lmFileId", headerText: "표시첨부", visible: false, editable: false, width: 65,
            labelFunction: fileLabel,
            renderer: searchIconRenderer(labelFilePopFuc)
        }, //표시사항첨부파일ID
        {
            dataField: "wisCd", headerText: 'WIS코드',
            renderer: searchIconRenderer
        }// , //WIS단품코드
        //   { dataField : "wisImg",  headerText : " ",  headerStyle:'search-icon-header-left', editable : false, width: 25,
        //     	renderer : searchIconRenderer
        //    }
    ];

    //시험분야
    var keyValueLst = [];
    $("#ar01InfoForm").find("input[name=recptDept]").each(function (idx) {
        keyValueLst.push({code: $(this).val(), codeName: $(this).next('label').text()});
    });

    var columnLayout2 = [
        {dataField: "itmGrpSeq", headerText: "아이템그룹번호", visible: false, editable: false},
        {dataField: "itmOrder", headerText: "항목sort", visible: false, editable: false, dataType: "numeric"},
        {dataField: "reqNo", headerText: "의뢰번호", visible: false, editable: false},
        {dataField: "smpNo", headerText: "시료번호", visible: false, editable: false},
        {dataField: "itmSeq", headerText: "시험항목순번", visible: false, editable: false, dataType: "numeric"},
        {dataField: "repsItmCd", headerText: "대표시험항목코드", visible: false},
        {dataField: "repsItmNm", headerText: "항목명", editable: false, style: "tbLft"}, //대표시험항목명
        {dataField: "dtlItmYn", headerText: "상세시험험항목YN_N없음", visible: false},
        {dataField: "itmCd", headerText: "시험항목코드", visible: false},
        {dataField: "itmNm", headerText: "세부항목", editable: false, style: "tbLft"}, //시험항목명
        {dataField: "piamKorNm", headerText: "단서조항명", editable: false, style: "tbLft"}, //단서조항명
        {
            dataField: "labCd", headerText: "시험분야",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(keyValueLst, value);
            },
            editRenderer: ddlLstRenderer(keyValueLst)
        },
        {dataField: "itmFee", headerText: "수수료", dataType: "numeric", editRenderer: numberRenderer},
        {dataField: "sorc", headerText: "출처", editable: false}, //출처
        {
            dataField: "jdgFomCd", headerText: "결과유형",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(jdgFomLst, value);
            },
            editRenderer: ddlLstRenderer(jdgFomLst)
        }, //판정형식L25
        {dataField: "specVal", headerText: "기준값"}, //기준규격
        {
            dataField: "unitCd", headerText: "단위",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(unitLst, value);
            },
            editRenderer: ddlLstRenderer(unitLst)
        },
        {dataField: "valdManli", headerText: "유효자리", dataType: "numeric", editRenderer: numberRenderer},
        {dataField: "mimmVal", headerText: "기준하한", dataType: "numeric", editRenderer: numberRenderer}, //하한값
        {
            dataField: "mimmSe", headerText: "하한구분",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(mimmSeLst, value);
            },
            editRenderer: ddlLstRenderer(mimmSeLst)
        }, //하한구분L27
        {dataField: "mxmmVal", headerText: "기준상한", dataType: "numeric", editRenderer: numberRenderer}, //상한값
        {
            dataField: "mxmmSe", headerText: "상한구분",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(mxmmSeLst, value);
            },
            editRenderer: ddlLstRenderer(mxmmSeLst)
        }, //상한구분L27
        {
            dataField: "choicFit", headerText: "기준적합값",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(choicLst, value);
            },
            editRenderer: ddlLstRenderer(choicLst)
        }, //선택형적합L28
        {
            dataField: "choicImpropt", headerText: "기준부적합", width: 100,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(choicLst, value);
            },
            editRenderer: ddlLstRenderer(choicLst)
        }, //선택형부적합L28
        {dataField: "mcrn2n", headerText: "n(검사시료수)", dataType: "numeric", editRenderer: numberRenderer},
        {
            dataField: "mcrn2m", headerText: "m(허용기준)",
            editRenderer: {
                type: "InputEditRenderer",
            }
        },
        {dataField: "mcrn2c", headerText: "c(최대허용시료수)", dataType: "numeric", width: 90, editRenderer: numberRenderer},
        {dataField: "mcrn3m", headerText: "M(최대허용한계치)", dataType: "numeric", width: 90, editRenderer: demicalRenderer},
        {dataField: "intmIdx", headerText: "장비IDX", visible: false},
        {
            dataField: "fileId", headerText: "첨부", editable: false, width: 50,
            labelFunction: fileLabel,
            renderer: searchIconRenderer(filePopFuc)
        },
        {dataField: "mcrnDiarIdx", headerText: "표준균주분석일지IDX", visible: false},
        {dataField: "rstId", headerText: "결과등록자ID", visible: false},
        {dataField: "rstDate", headerText: "결과등록일시", visible: false},
        {dataField: "itmJdg", headerText: "항목판정L11", visible: false},
        {dataField: "rstVal", headerText: "결과값", visible: false},
        {dataField: "markVal", headerText: "표기값", visible: false}
    ];

    /**
     2018-10-30
     시료유형 선택 취소 기능 컨텍스트 메뉴 추가
     **/
    var cancelSelectPrdlst = function (event) {

        var prdlstCd = event.item["prdlstCd"];
        var prdlstNm = event.item["prdlstNm"];

        AUIGrid.updateRow(smpGridId, {"prdlstCd": null}, event.rowIndex);
        AUIGrid.updateRow(smpGridId, {"prdlstNm": null}, event.rowIndex);
        //	AUIGrid.setCellValue(smpGridId, event.rowIndex, "prdlstCd", null);
        //	AUIGrid.setCellValue(smpGridId, event.rowIndex, "prdlstNm", null);
    };

    var myContextMenus = [{
        label: "유형 선택 취소", callback: cancelSelectPrdlst
    }];
    //

    AUIGrid.create("#grid_wrap", columnLayout, { //시료 그리드
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        editable: true, //수정여부
        softRemoveRowMode: false,
        showRowCheckColumn: true,// 체크박스 표시 설정
        //enableSorting:false, //정렬 가능 여부
        noDataMessage: "조회 목록이 없습니다.",
        rowNumHeaderText: "번호",
        height: gridHeight("grid_wrap"),
        useContextMenu: true,
        contextMenuItems: myContextMenus
    });

    AUIGrid.create(itmGridId, columnLayout2, { //항목 그리드
        selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
        editable: true, //수정여부
        showRowCheckColumn: true,// 체크박스 표시 설정
        softRemoveRowMode: false,
        processValidData: true, // dataType 에 맞게 validData 기능 사용
        //enableSorting:false, //정렬 가능 여부
        height: gridHeight("grid_wrap"),
        rowNumHeaderText: "번호",
        noDataMessage: "등록된 시험항목이 없습니다."
    });

    AUIGrid.setInfoMessage(itmGridId, "<div class='info-message' >시료를 선택하세요.</div>");
    $('#ar01InfoForm').find('#smpInfoAt').change();

    //연구소 부서 선택 유효성검사
    AUIGrid.bind(itmGridId, "cellEditEndBefore", function (event) {
        var value = event.value;
        //alert(event.dataField);
        if (event.dataField == 'labCd') {
            value = labCdValidate(event);
        }
        return value;
    });

    //날짜입력 유효성검사
    AUIGrid.bind(smpGridId, "cellEditEndBefore", function (event) {
        //if(event.dataField == 'shlifeDt' || event.dataField == 'packDt'){
        if (event.dataField == 'packDt') {
            return calendarValidator(event);
        } else {
            return event.value;
        }
    });

    var headerIconFields = ['prdlstImg', 'pBrandMstImg', 'fFarmPlantImg', 'mFarmFishImg'];
    //그리드 팝업 일괄입력용
    AUIGrid.bind(smpGridId, "headerClick", function (event) {
        if (_.contains(headerIconFields, event.dataField)) {
            if (AUIGrid.getCheckedRowItems(smpGridId) == 0) {
                alert('일괄 반영할 시료 행을 체크하세요.');
            } else {
                switch (event.dataField) {
                    case "prdlstImg": //유형
                        prdlstCdPop.open({submitAllYn: 'Y'});
                        break;
                    case "pBrandMstImg": //브랜드
                        brandPop.open({submitAllYn: 'Y'});
                        break;
                    case "fFarmPlantImg": //농장
                        plantPop.open({submitAllYn: 'Y'});
                        break;
                    case "mFarmFishImg":  //양식장
                        fishPop.open({submitAllYn: 'Y'});
                        break;
                    //		case "wisImg": //위즈
                    //		break;
                    default:
                        break;
                }
            }
            return false;
        }
    });


    var oldSelectedItemInfo = null;
    var isSeletionForceFlag = false;

    //시료 선택 변경
    AUIGrid.bind("#grid_wrap", "selectionChange", function (event) {
        var selectedItems = event.selectedItems;
        if (selectedItems.length <= 0) return;
        if (selectedItems.length > 1) return;

        var first = selectedItems[0];
        var itmGrid = getAddEditItemList("#grid2_wrap");

        if (itmGrid.length > 0) { // 수정된 시험항목이 있을 때
            if (oldSelectedItemInfo && !isSeletionForceFlag) {
                if (!confirm('저장되지않은 시험항목이 있습니다. 저장하시겠습니까?')) {
                    isSeletionForceFlag = true;
                    AUIGrid.setSelectionByIndex("#grid_wrap", oldSelectedItemInfo.rowIndex, oldSelectedItemInfo.columnIndex);
                    isSeletionForceFlag = false;
                } else {
                    itmSave(oldSelectedItemInfo.item.reqNo, oldSelectedItemInfo.item.smpNo, first.item.smpNo);
                }
            }
        } else {
            if (!fnIsEmpty(first.item.reqNo)) {
                fn_search_grid_data("/ar01/selectListItm.lims", itmGridId, {
                    reqNo: first.item.reqNo,
                    smpNo: first.item.smpNo
                });
            }
        }

        oldSelectedItemInfo = first;// 최근 선택 정보 보관.

    });


}

// 연구소 부서 유효성 검증
function labCdValidate(event) {
    var array = [];
    $("#ar01InfoForm").find("input[name=recptDept]").each(function (idx) {
        if ($(this).prop('checked')) {
            array.push($(this).val()); //배정진행상태(시험부서):항목설정
        }
    });
    if (_.contains(array, event.value)) {
        return event.value;
    } else {
        alert('지정된 접수부서가 아닙니다.');
        return event.oldValue;
    }
}

function initEvent(fileObj) {

    var itemPop = new LayerPop('popDiv', '/cm13/cm1301P.lims');
    var entpPop = new LayerPop('popDiv', '/ar/ar0701P.lims');
    var complainPop = new LayerPop('popDiv', '/cm/cm0901P.lims');
    var reCheckPop = new LayerPop('popDiv', '/cm/cm0501P.lims');
    var estPop = new LayerPop('popDiv', '/cm/cm0601P.lims');
    var labPop = new LayerPop('popDiv', '/cm/cm1101P.lims');
    var tkawyPop = new LayerPop('popDiv', '/cm/cm1001P.lims');
    var reqPop = new HalfLayerPop('popDiv', '/cm/cm0401P.lims');
    var prdlstPop = new LayerPop('bigPopDiv', '/cm/cm1201P.lims');

    //업체팝업
    $('#ar01Frm03').click(function () {
        entpPop.open();
    });

    //컴플레인 팝업
    $('#ar01Frm04').click(function () {
        complainPop.open();
    });

    //재검 팝업
    $('#ar01Frm05').click(function () {
        reCheckPop.open();
    });

    //견적서 팝업
    $('#ar01Frm07').click(function () {
        estPop.open();
    });

    //연구원 선택 팝업
    $('#ar01Frm06').click(function () {
        labPop.open();
    });

    //대외기관 선택 팝업
    $('#ar01Frm08').click(function () {
        tkawyPop.open();
    });

    //의뢰부서 선택 팝업
    $('#ar01Frm09').click(function () {
        reqPop.open();
    });

    //시료정보구분
    $('#ar01InfoForm').find('#sampleInfoSe').change(function (e) {
        smpLayout($(this).val());
    });

    //수수료 타입
    $('input[name=reqFeeType]').click(function () {
        var reqFeeType = $(this).val();
        switch (reqFeeType) {
            case "1":
                $('#reqFee').prop("disabled", false);
                break;
            case "2":
                $('#reqFee').prop("disabled", true);
                break;
            case "3":
                $('#reqFee').prop("disabled", true);
                break;
            default:
                break;
        }

    });


    //의뢰저장
    $('#ar01Btn01').click(function () {

        if (formValidationCheck("ar01InfoForm")) {
            return;
        }

        var data = getReqInfo();

        if (data) {
            fileObj.callBack = function () {
                reqSave(1, data);
            }
            fileObj.startUpload();

            //audit
            fnAuditTrail("", "", "", JSON.stringify(data), "의뢰접수>의뢰저장", "");
        }
    });

    //의뢰접수
    $('#ar01Btn02').click(function () {
        if (formValidationCheck("ar01InfoForm")) {
            return;
        }

        var data = getReqInfo();

        if (data.hasTypeValueInList == false) {
            alert('시료정보에서 유형을 선택해주세요.');
            return;
        }

        if (data.reqFeeSe === "L08001" && data.reqFee !== data.reqFeePay) {
            alert('입금 확인을 하세요.');
            return;
        }

        if (data) {

            var labelCheckdList = _.filter(AUIGrid.getGridData("#grid_wrap"), function (value) {
                return value.pLabelReqYn == 'Y'
            }).map(function (value) {
                delete value._$uid;
                return value
            });

            labelCheckdList

            if (labelCheckdList && labelCheckdList.length > 0) {
                data.smpLablLst = labelCheckdList;
            }

            data.reqState = 'L09020'; //진행상태(실험배정)
            var reqNo = data.reqNo;
            fileObj.callBack = function () {
                reqSave(2, data);
            }
            fileObj.startUpload();

            //audit
            fnAuditTrail("", "", "", JSON.stringify(data), "의뢰접수>의뢰배정", "");
        }
    });

    //의뢰 취소
    $('#ar01Btn12').click(function () {

        if (confirm("취소사유를 특이사항에 반드시 입력하십시오. 취소하시겠습니까?")) {
            var reqNo = $('#ar01InfoForm').find('#reqNo').val();
            var data = {reqNo: reqNo, reqState: 'L09000'};
            var reuslt = fnAjaxAction2("/ar01/cancleArReq.lims", JSON.stringify(data), 'POST');

            if (!reuslt.exception) {
                alert('의뢰 취소되었습니다.');
                $('#subTab_sub1').removeClass("active");
                $('#subTab_sub2').removeClass("active");
                $('#subTab_menu2').click();
            }
            //audit
            fnAuditTrail("", "", "", JSON.stringify(data), "의뢰접수>의뢰취소", "");

        }


    });

    //시료복사
    $('#ar01Btn03').click(function () {
        smpCopy();
    });

    //시료추가
    $('#ar01Btn04').click(function () {
        AUIGrid.addRow("#grid_wrap", {
            "pBrandMstNm": "",
            "pBrandMstImg": " ",
            "lmFileId": "",
            "wisCd": "",
            "prdlstNm": "",
            "prdlstImg": " ",
            "mFarmFishImg": " ",
            "fFarmPlantImg": " "
        }, 'last');
        AUIGrid.setInfoMessage("#grid2_wrap", "<div class='info-message'>시료 수정중입니다.</div>");
    });

    //시료삭제
    $('#ar01Btn05').click(function () {
        reqSmpDel();
    });

    //시료저장
    $('#ar01Btn06').click(function () {

        var data = getReqInfo();
        if (fnIsEmpty(data.reqNo)) {
            alert('의뢰정보가 저장되지 않았습니다. 먼저 임시저장을 해야합니다.');
            return false;
        }

        var result = fnAjaxAction2("/ar01/saveArSmp.lims", JSON.stringify(data), 'POST');
        if (result.message == 'SUCESS') {
            alert('시료정보가 저장되었습니다.');
            var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
            if (reqFeeType == '2') {
                $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
            }
            fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: data.reqNo}); // 시료정보 재조회
            AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화
        }
    });

    //기준적용
    $('#ar01Btn07').click(function () {
        var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
        if (checked) {
            if (addSmpsItmsValidation())
                prdlstPop.open();
        } else {

            var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
            if (addItmsValidation(selectedItems))
                prdlstPop.open({prdlstNm: selectedItems[0].item.prdlstNm});
        }
    });

    //항목추가
    $('#ar01Btn09').click(function () {
        var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
        if (checked) {
            if (addSmpsItmsValidation()) {
                itemPop.open();
            }
        } else {
            var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
            if (addItmsValidation(selectedItems)) {
                itemPop.open();
            }
        }
    });

    //항목삭제
    $('#ar01Btn10').click(function () {
        var smpGridId = "#grid_wrap";
        var itmGridId = "#grid2_wrap";
        var reqNo = $('#ar01InfoForm').find('#reqNo').val();
        var selectedItems = AUIGrid.getSelectedItems(smpGridId);
        var repsItmChkList = [];
        var chkItmGrid = _(AUIGrid.getCheckedRowItems(itmGridId)).pluck('item').map(function (value) {
            if (value.dtlItmYn == 'Y') {
                repsItmChkList.push({
                    reqNo: value.reqNo,
                    smpNo: value.smpNo,
                    itmSeq: value.itmSeq,
                    itmGrpSeq: value.itmGrpSeq
                });
            }
            return {reqNo: value.reqNo, smpNo: value.smpNo, itmSeq: value.itmSeq, itmGrpSeq: value.itmGrpSeq};
        });

        if (fnIsEmpty(reqNo)) {
            alert('의뢰정보가 저장되지 않았습니다.');
        } else if (selectedItems.length > 1 || selectedItems.length == 0) {
            alert('한 건의 시료를 선택해주세요.');
        } else if (fnIsEmpty(selectedItems[0].item.smpNo)) {
            alert('시료가 저장되지 않았습니다.');
        } else if (chkItmGrid.length == 0) {
            alert('선택된 시험항목이 없습니다.');
        } else if (confirm('해당 시험항목을 삭제하시겠습니까.')) {
            var tmpLst = [];
            for (var idx in repsItmChkList) {
                tmpLst = tmpLst.concat(_(AUIGrid.getGridData(itmGridId)).filter(function (value) {
                    return !fnIsEmpty(value.itmGrpSeq) && repsItmChkList[idx].itmGrpSeq == value.itmGrpSeq;
                }));
            }
            if (tmpLst.length > 0) {
                chkItmGrid = chkItmGrid.concat(tmpLst);
            }
            var result = fnAjaxAction2("/ar01/deleteArItm.lims", JSON.stringify({
                reqNo: reqNo,
                itmLst: chkItmGrid
            }), 'POST');
            if (result.message == 'SUCESS') {
                alert('삭제되었습니다.');

                var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
                if (reqFeeType == '2') {
                    $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
                }

                AUIGrid.removeCheckedRows(itmGridId);

                for (var idx in repsItmChkList) {
                    AUIGrid.setCheckedRowsByValue(itmGridId, "itmGrpSeq", repsItmChkList[idx].itmGrpSeq);
                    AUIGrid.removeCheckedRows(itmGridId);
                }
                //fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap", {reqNo:reqNo, smpNo:selectedItems[0].item.smpNo}); // 시료정보 재조회
            }
        }
    });

    //항목저장
    $('#ar01Btn11').click(function () {

        var reqNo = $('#ar01InfoForm').find('#reqNo').val();
        var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");

        if (addItmsValidation(selectedItems)) {
            itmSave(reqNo, selectedItems[0].item.smpNo, selectedItems[0].item.smpNo);
        }

    });

    //업체 상세정보 보기
    $('#ar01showBtn').click(function () {
        $("#ar0101Div").show();
        $("#ar01hideBtn").show();
        $("#ar01showBtn").hide();
    });

    //업체 상세정보 숨김
    $('#ar01hideBtn').click(function () {
        $("#ar0101Div").hide();
        $("#ar01hideBtn").hide();
        $("#ar01showBtn").show();
    });

    //의뢰구분 1,2,3
    $('#ar01InfoForm').find('#reqSe2').change(function () {
        reqSeTwoChange($(this).val());
    });

    //시료정보구분
    $('#sampleInfoSe').change(function () {
        smpLayout($(this).val());
    });

    //아코디언
    $('.thAccordion').click(function () {
        if ($(this).hasClass("active") === true) {
            $(this).removeClass("active").parent().nextAll('tr').fadeOut(300, mtcHeight);
        } else {
            $(this).addClass("active").parent().nextAll('tr').fadeIn(300, mtcHeight);
        }
    });

    //재검체크박스
    $('#reReqChk').click(function () {
        if (!$(this).prop('checked')) {
            $('#ar01InfoForm').find('#reReqIdx').val('');
            $('#ar01InfoForm').find('#reReqNm').val('');
        }
    });

    //시료복사 숫자만입력 가능
    $('#smpCopyCnt').on("change keyup paste", function () {
        $(this).val($(this).val().replace(/[^0-9]/gi, ""));
        if (Number($(this).val() > 250)) {
            alert('시료복사 최대 가능 갯수는 250개입니다.');
            $(this).val(1);
        }
    });

    //합게금액 숫자만입력 가능
    $('#reqFee').on("change keyup paste", function () {
        $(this).val($(this).val().replace(/[^0-9]/gi, ""));
    });

    //의뢰일 변경
    $('#reqDt').datepicker().change(function () {
        $('#deadlineDt').datepicker("setDate", fnDayAdd($(this).val(), 21));
    });


    $('.thAccordion').parent().nextAll('tr').hide();
    $('#sampleInfoSe').trigger('change');
    $('#reqSe2').trigger('change');

    //RD출력
    $("#ar01Btn13").click(function () {

        var printCnt = 1;
        if ($("#smpCopyCnt").length > 0) {
            var printCnt = $("#smpCopyCnt").val();
        }
        //var printCnt = $('#ar01InfoForm').find('#printCnt').val();
        //선택된 list확인
        /*var items = AUIGrid.getSelectedItems("#grid_wrap");
        if(items.length <= 0 || items.length > 1) {
            alert("하나의 시료를 선택해주세요.");
            return;
        }*/
        var chkLst = AUIGrid.getCheckedRowItems("#grid_wrap");
        if (chkLst.length <= 0) {
            alert("체크된 시료가 없습니다.");
            return;
        }
        var chkItems = [];
        for (var i in chkLst)
            chkItems.push(chkLst[i].item);


        for (var i in chkItems) {

            if (fnIsEmpty(chkItems[i].reqNo) || fnIsEmpty(chkItems[i].smpNo)) {
                alert("시료구분코드를 출력할 정보가 확인되지 않습니다.");
            } else {

                var width = "600px";
                var height = "600px";
                var data = "?reqNo=" + chkItems[i].reqNo + "&smpNo=" + chkItems[i].smpNo + "&printCnt=" + printCnt;
                var pop = window.open("cm/rdArSmpView.lims" + data, "arSmpRd" + i, "width=" + width + ", height=" + height + ", toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
            }

        }

        AUIGrid.setAllCheckedRows("#grid_wrap", false);
    });

    //신규의뢰
    $('#ar01Btn20').click(function () {
        $('#subTab_sub1').removeClass("active").addClass("active");
        $('#subTab_menu1').click();
        fnViewPage("/ar/ar0101I.lims", "subTab_sub1", null);
    });
}

function addSmpsItmsValidation() {
    var saveAt = true;
    var checksSmp = _(AUIGrid.getCheckedRowItems("#grid_wrap")).pluck('item').map(function (value) {
        if (fnIsEmpty(value.reqNo) || fnIsEmpty(value.smpNo)) {
            saveAt = false;
        }
        return value;
    });

    if (checksSmp.length == 0) {
        alert('일괄등록시 한 건 이상의 시료를 체크해주세요.');
    } else if (!saveAt) {
        alert('저장되지 않은 시료에 시험항목을 일괄 등록할 수 없습니다.');
    } else if (!confirm("일괄등록시 기 등록된 시험항목이 삭제됩니다. 일괄등록하시겠습니까?")) {
        return false;
    } else {
        return true;
    }
    return false;
}

function addItmsValidation(selectedItems) {
    if (selectedItems.length > 1 || selectedItems.length == 0) {
        alert('한 건의 시료를 선택해주세요.');
    } else if (fnIsEmpty(selectedItems[0].item.reqNo) || fnIsEmpty(selectedItems[0].item.smpNo)) {
        alert('시료가 저장되지 않았습니다.');
    } else {
        return true;
    }
    return false;
}

//의뢰 시료 삭제
function reqSmpDel() {
    var reqGridId = "#grid_wrap";
    var reqNo = $('#ar01InfoForm').find('#reqNo').val();
    var chkSmpGrid = _(AUIGrid.getCheckedRowItems(reqGridId)).pluck('item').map(function (value) {
        return {reqNo: value.reqNo, smpNo: value.smpNo};
    });

    if (chkSmpGrid.length == 0) {
        alert('선택된 시료가 없습니다.');
    } else if (confirm('해당 시료의 시험항목까지 모두 삭제됩니다. 삭제하시겠습니까.')) {
        var result = fnAjaxAction2("/ar01/deleteArSmp.lims", JSON.stringify({
            reqNo: reqNo,
            smpLst: chkSmpGrid
        }), 'POST');
        if (result.message == 'SUCESS') {
            alert('삭제되었습니다.');

            var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
            if (reqFeeType == '2') {
                $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
            }
            AUIGrid.removeCheckedRows(reqGridId);
            AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화
        }
    }
}

//의뢰구분2 변경
function reqSeTwoChange(reqSe2) {
    if (reqSe2 == "L02003") {
        $("#complain").show();
        $("#tkawy").hide();
    } else if (reqSe2 == "L02004") {
        $("#complain").hide();
        $("#tkawy").show();
    } else {
        $("#complain").hide();
        $("#tkawy").hide();
    }
}

//시험항목 저장
function itmSave(reqNo, smpNo, afterSmpNo) {

    var itmGrid = AUIGrid.getGridData("#grid2_wrap");
    itmGrid = _.filter(itmGrid, function (value) {
        return !fnIsEmpty(value.smpNo) || !fnIsEmpty(value.itmCd);
    }).map(function (value) {
        value.itmOrder = AUIGrid.rowIdToIndex("#grid2_wrap", value._$uid);
        return value;
    }); //의뢰진행상태

    if (fnIsEmpty(reqNo)) {
        alert('의뢰정보가 저장되지 않았습니다.');
    } else if (fnIsEmpty(smpNo)) {
        alert('시료가 저장되지 않았습니다.');
    } else if (itmGrid == 0) {
        alert('저장할 시험항목이 없습니다.');
    } else {
        //alert(JSON.stringify(itmGrid));
        var result = fnAjaxAction2("/ar01/saveArItm.lims", JSON.stringify({
            reqNo: reqNo,
            smpNo: smpNo,
            itmLst: itmGrid
        }), 'POST');
        var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
        if (reqFeeType == '2') {
            $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
        }

        fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap", {reqNo: reqNo, smpNo: afterSmpNo}); // 시료정보 재조회
    }
}

function getReqInfo() {
    let data = $("#ar01InfoForm").serializeFormJSON();
    data.reqFee = $("#ar01InfoForm").find('#reqFee').val();  //disabled되어 있음
    data.reqState = 'L09010'; //진행상태(실험의뢰)
    delete data.recptDept; //접수부서 체크박스
    let array = [];
    $("#ar01InfoForm").find("input[name=recptDept]").each(function (idx) {
        if ($(this).prop('checked')) {
            array.push({labCd: $(this).val(), labState: 'L10001'}); //배정진행상태(시험부서):항목설정
        }
    });
    data.labLst = array;    //접수부서 체크박스
    data.labCnt = array.length;
    data.hasTypeValueInList = true;
    if (array.length < 1) {
        alert('접수부서를 선택하셔야합니다.');
        return false;
    }

    // 시료정보 List
    data.smpLst = _(AUIGrid.getGridData("#grid_wrap")).map(function (value) {
        data.hasTypeValueInList = data.hasTypeValueInList && !!value.prdlstNm
        delete value._$uid;
        return value;
    });

    data.smpCnt = data.smpLst.length;

    //항목정보 데이터
    data.itmLst = _(AUIGrid.getGridData("#grid2_wrap")).map(function (value) {
        delete value._$uid;
        return value
    });
    data.itmCnt = data.itmLst.length;

    data.reqNo = $('#ar01InfoForm').find('#reqNo').val();

    return data;
}

function reqSave(num, data) {

    var reuslt = fnAjaxAction2("/ar01/saveArReq.lims", JSON.stringify(data), 'POST');
    var reqNo = data.reqNo;
    //alert(typeof(reuslt)+' : '+JSON.stringify(reuslt));
    if (reuslt.exception) {
        alert('저장에 실패했습니다.');
        $('#ar01InfoForm').find('#reqNo').val(reqNo);
    } else {
        if (num != "1") {
            if (reuslt.message == 'RECPT_DEPT_FAILTE') {
                alert('의뢰정보에 체크되지 않은 시험분야가 있습니다. 체크 후 배정하세요');
            } else {
                $('#010100').click();
            }
        } else {
            reqSaveAter(reuslt, data);
        }
    }

}

function reqSaveAter(result, data) {
    alert('저장 되었습니다.');
    $('#ar01InfoForm').find('#reqNo').val(result.reqNo);
    var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
    if (reqFeeType == '2') {
        $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
    }

    fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: result.reqNo}); // 시료정보 재조회
    AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화

    $('#ar01Btn12').show();

}


// 시료복사
function smpCopy() {
    var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
    var smpCopyCnt = $('#ar01InfoForm').find('#smpCopyCnt').val();
    if (smpCopyCnt == 0) {
        alert('복사될 갯수를 입력해주세요.');
        $('#ar01InfoForm').find('#smpCopyCnt').focus();
    } else if (addItmsValidation(selectedItems)) {
        var reqFeeType = $('#ar01InfoForm').find('input[name=reqFeeType]:checked').val();
        reqFeeType = (fnIsEmpty(reqFeeType)) ? 0 : reqFeeType;
        var data = {
            reqNo: selectedItems[0].item.reqNo,
            smpNo: selectedItems[0].item.smpNo,
            smpCopyCnt: smpCopyCnt,
            reqFeeType: reqFeeType
        };

        var result = fnAjaxAction2("/ar01/smpCopy.lims", JSON.stringify(data), 'POST');
        if (result.message == 'SUCESS') {
            alert('시료복사 되었습니다.');
            if (reqFeeType == '2') {
                $('#ar01InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
            }
            fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: data.reqNo}); // 시료정보 재조회
            AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화
        }

    }
}

// 항목추가 팝업반영
function popResultSubmit(returnVal) {
    var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
    if (checked) { // 일괄등록
        addSmpsItms(returnVal);
    } else { // 일반등록
        addItms(returnVal);
    }
}

//항목추가(선택한 시료들 전체 반영)
function addSmpsItms(returnVal) {
    var data = {
        smpLst: _(AUIGrid.getCheckedRowItems("#grid_wrap")).pluck('item'),
        itmLst: returnVal
    };

    var result = fnAjaxAction2("/ar01/addSmpsItms.lims", JSON.stringify(data), 'POST');
    if (result == 'success') {
        alert('시험항목이 일괄저장 되었습니다.');
        AUIGrid.setAllCheckedRows("#grid_wrap");
        var reqNo = $('#ar01InfoForm').find('#reqNo').val();
        fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: reqNo}); // 시료정보 재조회
        AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화
    }

}

//항목추가(일반)
function addItms(returnVal) {
    var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
    var itmGridId = "#grid2_wrap";
    var itmGrid = AUIGrid.getGridData(itmGridId);

    if (itmGrid.length > 0) {
        AUIGrid.addRow(itmGridId, _(returnVal).map(function (value) {
            value.smpNo = selectedItems[0].item.smpNo;
            value.fileId = '';
            return value;
        }), 'last');
    } else {
        AUIGrid.setGridData(itmGridId, _(returnVal).map(function (value) {
            value.smpNo = selectedItems[0].item.smpNo;
            value.fileId = '';
            return value;
        }));
    }
}

function initCombo(codeList) {

    var sampleInfoSeLst = getCodeList(codeList, "L05"); //시료정보구분L05
    var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
    var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
    var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
    var reportSeLst = getCodeList(codeList, "L06"); //성적서양식구분L06
    var trsptStateLst = getCodeList(codeList, "L07"); //운반상태L07
    var reqFeeSeLst = getCodeList(codeList, "L08"); //수수료납입종류L08
    var reqBrofcLst = getCodeList(codeList, "P05"); //해당정P05
    var smpDsusSeLst = getCodeList(codeList, "L36"); //시료반환방법L36
    //점명 콤보
    var reqSe1 = $('#hiddenForm').find('#reqSe1').val();
    var reqSe2 = $('#hiddenForm').find('#reqSe2').val();
    var reqSe3 = $('#hiddenForm').find('#reqSe3').val();
    var reportSe = $('#hiddenForm').find('#reportSe').val();
    var trsptState = $('#hiddenForm').find('#trsptState').val();
    var reqFeeSe = $('#hiddenForm').find('#reqFeeSe').val();
    var sampleInfoSe = $('#hiddenForm').find('#sampleInfoSe').val();
    var reqBrofc = $('#hiddenForm').find('#reqBrofc').val();
    var smpDsusSe = $('#hiddenForm').find('#smpDsusSe').val();

    reqFeeSe = (fnIsEmpty(reqFeeSe)) ? 'L08003' : reqFeeSe; // 면제 디폴트

    jsonComboForm("reqSe1", reqSe1, "NON", "ar01InfoForm", reqSe1Lst);
    jsonComboForm("reqSe2", reqSe2, "NON", "ar01InfoForm", reqSe2Lst);
    jsonComboForm("reqSe3", reqSe3, "NON", "ar01InfoForm", reqSe3Lst);
    jsonComboForm("reportSe", reportSe, "NON", "ar01InfoForm", reportSeLst);
    jsonComboForm("trsptState", trsptState, "NON", "ar01InfoForm", trsptStateLst);
    jsonComboForm("reqFeeSe", reqFeeSe, "NON", "ar01InfoForm", reqFeeSeLst);
    jsonComboForm("sampleInfoSe", sampleInfoSe, "NON", "ar01InfoForm", sampleInfoSeLst);
    jsonComboForm("reqBrofc", reqBrofc, "CHOICE", "ar01InfoForm", reqBrofcLst);
    jsonComboForm("smpDsusSe", smpDsusSe, "CHOICE", "ar01InfoForm", smpDsusSeLst);

    //jsonComboBox("reqFeeSe", "ar01InfoForm", reqFeeSeLst, 'radio');
}

// 시료정보구분 변경
// 시료 컬럼이 추가 될떄 마다 이 부분을 신경 써주어야함.
function smpLayout(smpVal) {
    /*
     * 가공식품					L05001
     *   농산물					L05002
     *	  수산물					L05003
     *	  축산물					L05004
     * 가공식품(유통/소비) 		L05005
     *	가공식품(품질유지기한)	L05006
     * 축산물(유통/소비)			L05007
     */
    const girdId = "#grid_wrap";
    const changeableTargetColumnName = 'shlifeDt';
    const columnNameAccordingToCodeMap = new Map();
    columnNameAccordingToCodeMap.set("L05001", "유통기한");
    columnNameAccordingToCodeMap.set("L05002", "유통기한");
    columnNameAccordingToCodeMap.set("L05003", "유통기한");
    columnNameAccordingToCodeMap.set("L05004", "유통기한");
    columnNameAccordingToCodeMap.set("L05005", "유통/소비기한");
    columnNameAccordingToCodeMap.set("L05006", "품질유지기한");
    columnNameAccordingToCodeMap.set("L05007", "유통/소비기한");
    columnNameAccordingToCodeMap.set("L05008", "소비기한");
    columnNameAccordingToCodeMap.set("L05009", "소비기한");

    determinColumnNameMatcheCommonCode(girdId, smpVal, changeableTargetColumnName, columnNameAccordingToCodeMap);


    const columnListWithCodeMap = new Map();
    const allChangeableColumn = ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo",
        "pLabelReqYn", "lmFileId", "fFarmPlantNm", "fFarmPlantImg", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo",
        "mFarmFishNm", "mFarmFishImg", "aPrcplantNm", "aSlthuNm", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"];

    columnListWithCodeMap.set("L05001", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
    columnListWithCodeMap.set("L05002", ["fFarmPlantNm", "fFarmPlantImg", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
    columnListWithCodeMap.set("L05003", ["mFarmFishNm", "mFarmFishImg"]);
    columnListWithCodeMap.set("L05004", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
    columnListWithCodeMap.set("L05005", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
    columnListWithCodeMap.set("L05006", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
    columnListWithCodeMap.set("L05007", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
	columnListWithCodeMap.set("L05008", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
	columnListWithCodeMap.set("L05009", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);

    AUIGrid.hideColumnByDataField(girdId, allChangeableColumn);
    AUIGrid.showColumnByDataField(girdId, columnListWithCodeMap.get(smpVal));
}

function determinColumnNameMatcheCommonCode(girdId, smpVal, targetColumnName, targetMap) {
    // targetColumnName 인덱스 찾고
    const targetColumnIndex = AUIGrid.getColumnIndexByDataField(girdId, targetColumnName);
    // 해당하는 인덱스에 컬럼 이름 변경
    AUIGrid.setColumnProp(girdId, targetColumnIndex, {headerText: targetMap.get(smpVal)});
}

function getCodeList(codeList, preCode) {
    var codeLst = [];
    for (i in codeList) {
        if (codeList[i]['preCode'] == preCode) {
            codeLst.push(codeList[i]);
        }
    }
    return codeLst;
}

function getReturnValue(returnValue) {
    $('#ar01InfoForm').find('#entpNm').val(returnValue.entpNm);
    $('#ar01InfoForm').find('#entpAddr').val(returnValue.entpAddr);
    $('#ar01InfoForm').find('#entpChrg').val(returnValue.entpChrg);
    $('#ar01InfoForm').find('#entpCeo').val(returnValue.entpCeo);
    $('#ar01InfoForm').find('#entpTel').val(returnValue.entpTel);
    $('#ar01InfoForm').find('#entpRegNo').val(returnValue.entpRegNo);
    $('#ar01InfoForm').find('#entpFax').val(returnValue.entpFax);
    $('#ar01InfoForm').find('#entpChrgTel').val(returnValue.entpChrgTel);
}

function getReturnValueComplain(returnValue) {
    $('#ar01InfoForm').find('#complainNm').val(returnValue.reqDeptNm + ',' + returnValue.prdlstNm + ',' + returnValue.brandNm);
    $('#ar01InfoForm').find('#complainIdx').val(returnValue.complainIdx);
}

function getReturnValueReCheck(returnValue) {
    $('#ar01InfoForm').find('#reReqIdx').val(returnValue.reqNo);
    $('#ar01InfoForm').find('#reReqNm').val(returnValue.reqTitle);
}

function getReturnValueEst(returnValue) {
    $('#ar01InfoForm').find('#estIdx').val(returnValue.estIdx);
    $('#ar01InfoForm').find('#estNm').val(returnValue.estNm);
    $('#ar01InfoForm').find('#reqFee').val(returnValue.estSum);
}

function getReturnValueLab(returnValue) {
    $('#ar01InfoForm').find('#brofcId').val(returnValue.userId);
    $('#ar01InfoForm').find('#brofcNm').val(returnValue.userNm);
}

function getReturnValueTkawy(returnValue) {
    $('#ar01InfoForm').find('#tkawyNm').val(returnValue.tkawyObj + ',' + returnValue.tkawyInsttNm + ',' + returnValue.tkawyNm);
    $('#ar01InfoForm').find('#tkawyIdx').val(returnValue.tkawyIdx);
}

function getReturnValueDeptUser(returnValue) {
    $('#ar01InfoForm').find('#reqDeptNm').val(returnValue.deptUser);
    $('#ar01InfoForm').find('#refDept1Nm').val(returnValue.reference1);
    $('#ar01InfoForm').find('#refDept2Nm').val(returnValue.reference2);
    $('#ar01InfoForm').find('#reqDeptCd').val(returnValue.reqDeptCd);
    $('#ar01InfoForm').find('#reqUserId').val(returnValue.reqUserId);

    $('#ar01InfoForm').find('#refDept1Cd').val(returnValue.refDept1Cd);
    $('#ar01InfoForm').find('#refUser1Id').val(returnValue.refUser1Id);
    $('#ar01InfoForm').find('#refDept2Cd').val(returnValue.refDept2Cd);
    $('#ar01InfoForm').find('#refUser2Id').val(returnValue.refUser2Id);
}

//시료 그리드 유형 팝업반영
function popCm12Submit(returnVal, submitAllYn) {
    var smpGridId = '#grid_wrap';
    data = {};
    data.prdlstNm = returnVal.prdlstNm;
    data.prdlstCd = returnVal.prdlstCd;
    if (submitAllYn != 'Y') {
        AUIGrid.updateRow(smpGridId, data, "selectedIndex");
    } else {
        _(AUIGrid.getCheckedRowItems(smpGridId)).map(function (value) {
            AUIGrid.updateRow(smpGridId, data, value.rowIndex);
        });
    }
}

//시료 그리드 유형 팝업반영(식약처 식품유형)
function popCm12Submit_s(returnVal, submitAllYn) {
    var smpGridId = '#grid_wrap';
    data = {};
    data.prdlstNm = returnVal.prdlstNm;
    data.prdlstCd = returnVal.prdlstCd;
    if (submitAllYn != 'Y') {
        AUIGrid.updateRow(smpGridId, data, "selectedIndex");
    } else {
        _(AUIGrid.getCheckedRowItems(smpGridId)).map(function (value) {
            AUIGrid.updateRow(smpGridId, data, value.rowIndex);
        });
    }
}

//브랜드 팝업 리턴
function getReturnValueBrand(returnValue, submitAllYn) {
    var smpGridId = '#grid_wrap';
    data = {};
    data.pBrandMstCd = returnValue.pBrandMstCd;
    data.pBrandMstNm = returnValue.pBrandMstNm;
    if (submitAllYn != 'Y') {
        AUIGrid.updateRow(smpGridId, data, "selectedIndex");
    } else {
        _(AUIGrid.getCheckedRowItems(smpGridId)).map(function (value) {
            AUIGrid.updateRow(smpGridId, data, value.rowIndex);
        });
    }
}

//농장 팝업 리턴
function getReturnValuePlant(returnValue, submitAllYn) {
    var smpGridId = '#grid_wrap';
    data = {
        fFarmPlantCd: returnValue.farmPlantCd,
        fFarmPlantNm: returnValue.farmPlantNm
    };
    if (submitAllYn != 'Y') {
        AUIGrid.updateRow(smpGridId, data, "selectedIndex");
    } else {
        _(AUIGrid.getCheckedRowItems(smpGridId)).map(function (value) {
            AUIGrid.updateRow(smpGridId, data, value.rowIndex);
        });
    }
}

//양식장 팝업 리턴
function getReturnValueFish(returnValue, submitAllYn) {
    var smpGridId = '#grid_wrap';
    data = {
        mFarmFishCd: returnValue.farmFishCd,
        mFarmFishNm: returnValue.farmFishNm
    };
    if (submitAllYn != 'Y') {
        AUIGrid.updateRow(smpGridId, data, "selectedIndex");
    } else {
        _(AUIGrid.getCheckedRowItems(smpGridId)).map(function (value) {
            AUIGrid.updateRow(smpGridId, data, value.rowIndex);
        });
    }
}

//그리드 첨부파일 팝업 리턴
function popFileSaveReturn(returnValue) {
    var data = null;
    switch (returnValue.objId) {
        case "#grid_wrap": //시료 그리드
            data = {lmFileId: returnValue.fileId};
            break;
        case "#grid2_wrap": //항목 그리드
            data = {fileId: returnValue.fileId};
            break;
        default:
            break;
    }
    AUIGrid.updateRow(returnValue.objId, data, "selectedIndex");
}

function initFile() {
    var fileOpt = fileUploadOpt("ar01InfoForm", "fileId", "fileuploader");
    fileOpt.autoSubmit = false;
    var fileObj = $("#fileuploader").uploadFile(fileOpt);
    return fileObj;
}
