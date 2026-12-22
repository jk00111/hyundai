<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ad/anaInput.js'/>"></script>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        const data = {
            preCode: "labDept",
            exCode1: "testMth",
            list: [{preCode: "L01"}, {preCode: "L02"}, {preCode: "L03"},
                {preCode: "L09"}, {preCode: "L25"}, {preCode: "L26"},
                {preCode: "L27"}, {preCode: "L28"}, {preCode: "L11"},
                {preCode: "L29"}, {preCode: "L34"}, {preCode: "L20"},
                {preCode: "L21"}, {preCode: "L22"}],
        };

        const codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSettingForm(codeList);
        initGrid(codeList);
        initEvent();
        initAdFile("analysisLogWriteForm");
        searchOwnTypeList();
    });

    // 조회 폼, 분석일지 작성 폼 설정
    function initSettingForm(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        fnDatePickerImg("veriDt");
        $('#reqDtStr', '#requestSearchForm').val(fnGetToday(6, 0));
        $('#reqDtEnd', '#requestSearchForm').val(fnGetToday(0, 0));

        const reqSe1Lst = getCodeList(codeList, "L01");     // 의뢰구분1_L01
        const reqSe2Lst = getCodeList(codeList, "L02");     // 의뢰구분2_L02
        const reqSe3Lst = getCodeList(codeList, "L03");     // 의뢰구분3_L03
        const reqStateLst = getCodeList(codeList, "L09");   // 의뢰구분3_L09

        const searchFormId = "requestSearchForm";
        const analysisInProgressCode = "L09050";
        jsonComboForm("reqSe1", "ALL", null, searchFormId, reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", null, searchFormId, reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", null, searchFormId, reqSe3Lst);
        jsonComboForm("reqState", analysisInProgressCode, "ALLNAME", searchFormId, reqStateLst);

        const analysisLogFormId = "analysisLogWriteForm";
        const dspsSeLst = getCodeList(codeList, "L20"); // 분주기
        const cumdSeLst = getCodeList(codeList, "L21"); // 배양기
        const clbhSeLst = getCodeList(codeList, "L22"); // 클린벤치
        jsonComboForm("dsps1Se", null, null, analysisLogFormId, dspsSeLst);
        jsonComboForm("cumd1Se", null, null, analysisLogFormId, cumdSeLst);
        jsonComboForm("clbh1Se", null, null, analysisLogFormId, clbhSeLst);
        jsonComboForm("dsps2Se", null, null, analysisLogFormId, dspsSeLst);
        jsonComboForm("cumd2Se", null, null, analysisLogFormId, cumdSeLst);
        jsonComboForm("clbh2Se", null, null, analysisLogFormId, clbhSeLst);
    }

    // 항목 목록 그리드, 의뢰 목록 그리드, 시료 목록 그리드 설정
    function initGrid(codeList) {
        const ownTypeGridId = "#grid_ownTypeList";
        const reqGridId = "#grid_requestList";
        const mcrnDiarGridId = "#grid_sampleList";

        const reqGridPropertyToMerge = {showRowCheckColumn: true};

        initReqGird(reqGridId, codeList, reqGridPropertyToMerge);   // 의뢰 그리드 생성
        initMcrnDiarGird(mcrnDiarGridId, 1, codeList);              // 분석일지 작성 그리드 생성

        const itmGrpGridId = "#grid2_ad0101M";

        const ownTypeGridColumnLayout = [{
            dataField: "itmCd",
            headerText: "항목코드",
            visible: false
        }, {
            dataField: "repsItmNm",
            headerText: "항목명"
        }];

        const ownTypeGridProperty = {
            editable: false,
            showRowCheckColumn: false,
            noDataMessage: "조회 목록이 없습니다.",
        };

        // 항목 목록 그리드 생성
        AUIGrid.create(ownTypeGridId, ownTypeGridColumnLayout, ownTypeGridProperty);

        // 항목 목록 그리드 셀 클릭
        AUIGrid.bind(ownTypeGridId, "cellClick", (event) => {
            const {item} = event;
            if (Object.keys(item).length !== 3) {
                return;
            }
            reseFormAndGrid('analysisLogWriteForm', mcrnDiarGridId); // 시험항목 목록 초기화
            AUIGrid.setAllCheckedRows(reqGridId, false);
            let str = $('#requestSearchForm').serializeFormJSON();
            const {itmCd} = item;
            const srcMenuCd = "030100";
            str.itmCd = itmCd;
            str.srcMenuCd = srcMenuCd;  // 결과담당자 단위로 조회 AR_ITM USER_ID

            fn_search_grid_data("ad/selectRequestListByItemCd.lims", reqGridId, str);
        });

        // 의뢰 정보 선택
        AUIGrid.bind(reqGridId, "rowCheckClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 5) {
                return;
            }
            fn_search_grid_data("ad/selectListInputItmGrp.lims", itmGrpGridId, {reqNo: items.reqNo});
            reseFormAndGrid('analysisLogWriteForm', mcrnDiarGridId); // 시험항목 목록 초기화
        });

        // 시료 sorting 제한
        AUIGrid.bind(mcrnDiarGridId, "headerClick", (event) => {
            const {dataField} = event;
            if (dataField === "pasgImg") {
                const checkedRowItems = AUIGrid.getCheckedRowItems(mcrnDiarGridId);
                if (checkedRowItems.length < 1) {
                    alert('일괄 반영할 시료 행을 체크하세요.');
                    return;
                }
                fnSearchMdumMake("ALL", null);
            }
        });

        //시료 결과값 수정시 완료일 자동 셋팅
        AUIGrid.bind(mcrnDiarGridId, "cellEditEnd", (event) => {
            if (event.type === "cellEditEnd") {
                if (event.dataField === "rstVal" && !fnIsEmpty($.trim(event.value))) {
                    if (fnIsEmpty($.trim(event.item.cmplDt))) {
                        event.item.cmplDt = $('#dateText').text();
                        AUIGrid.updateRow(mcrnDiarGridId, event.item, event.rowIndex);
                    }
                }
            }
        });
        var repeatPop = new LayerPop('popDiv', '/ar/ar0901P.lims');

        //시료 결과값 클릭시... 유형이 2군법 또는 3군법일때 팝업 open
        AUIGrid.bind(mcrnDiarGridId, "cellEditBegin", (event) => {
            if (event.dataField === "rstVal" && (event.item.jdgFomCd === 'L25003' || event.item.jdgFomCd === 'L25004')) {
                fnRstValPop(event, repeatPop, mcrnDiarGridId);
                return false;
            }
        });
    }

    // 2/3군법결과입력
    function fnRstValPop(event, repeatPop, mcrnDiarGridId) {
        var selectedItems = AUIGrid.getSelectedItems(mcrnDiarGridId);
        if (selectedItems.length > 1 || selectedItems.length === 0) {
            alert('한 건의 항목을 선택해주세요.');
            return;
        }
        var data = selectedItems[0].item;
        delete data._$uid;
        if (data.mcrn2n == 0) {
            alert('검사시료수가 입력되지 않았습니다.');
            return;
        }
        data.itmNm = (fnIsEmpty(data.itmNm)) ? data.repsItmNm : data.itmNm;
        repeatPop.open($.param(data));
    }

    // 팝업의 반복실험결과판정 리턴
    function popItmReptitSubmit(result) {
        var selectedItems = AUIGrid.getSelectedItems("#grid_sampleList");
        var data = selectedItems[0];
        var dateText = $('#dateText').text();
        AUIGrid.updateRow("#grid_sampleList", {
            rstVal: result.rstVal,
            itmJdg: result.itmJdg,
            markVal: result.markVal,
            cmplDt: dateText
        }, data.rowIndex);
    }

    // 날짜 셋팅
    function dateSetting(date) {
        const form = $("#analysisLogWriteForm");
        form.find('#dateText').html(date);
        form.find('#analsDt').val(date);
        form.find('#veriDt').val(date);
        form.find('#minDt').val(date);
        form.find('#maxDt').val(fnDayAdd(date, 20));
        form.find('#dayText').html(fnGetDayLabel(date));
        if (fnGetDayLabel(date) == '(일)' || fnGetDayLabel(date) == '(토)') {
            document.getElementById('dayText').style.color = '#ff0000';
            return;
        }
        document.getElementById('dayText').style.color = '#000000';
    }

    // 날짜 변경
    function changeData(direction) {
        // 바꾸기 전 확인 1
        const checkList = AUIGrid.getCheckedRowItems("#grid_requestList");
        if (checkList.length < 1) {
            alert("선택된 항목이 없습니다");
            return;
        }

        const form = $("#analysisLogWriteForm");
        var cDate = form.find('#dateText').html();
        var changDate = fnDayAdd(cDate, direction);

        var minDate = new Date(form.find('#minDt').val()).getTime();
        var maxDate = new Date(form.find('#maxDt').val()).getTime();
        if (minDate <= new Date(changDate).getTime() && new Date(changDate).getTime() < maxDate) {
            //바꾸기 전 확인 2
            var editItm = AUIGrid.getEditedRowItems("#grid_sampleList");
            if (editItm.length > 0) {
                if (!confirm("[" + cDate + "]의 수정 중인 결과 데이터가 삭제됩니다. 이에 동의하시겠습니까?"))
                    return;
            }
            //다시 조회 - 분석일자는 기본 샘플링일자와 동일
            fnGrid3Search(checkList, changDate);

            form.find('#dateText').html(changDate);
            form.find('#analsDt').val(changDate);
            //요일 추가 211122
            form.find('#dayText').html(fnGetDayLabel(changDate));
            if (fnGetDayLabel(changDate) === '(일)' || fnGetDayLabel(changDate) === '(토)') {//주말일때 빨간색 표시
                document.getElementById('dayText').style.color = '#ff0000';
                return;
            }
            document.getElementById('dayText').style.color = '#000000';
        } else {
            alert("샘플링일로부터 20일 후까지 입력할 수 있습니다");
        }
    }

    //분석일지 조회
    function fnMcrnDiarLst(items, mcrnDiarGridId, date) {
        var formId = 'analysisLogWriteForm';

        reseFormAndGrid(formId, mcrnDiarGridId);
        var reqNoList = [];
        for (var i in items) {
            reqNoList.push(items[i].item.reqNo);
        }
        var pGridData = fn_search_grid_add("ad/selectListSmpInfoByReqNoList.lims",
            mcrnDiarGridId, {
                reqNoList: reqNoList,
                itmCd: items[0].item.itmCd,
                searchType: "AD"
            }
        );
        if (pGridData != null && pGridData.length > 0) {
            fn_form_bind(formId, pGridData[0]);
            if (fnIsEmpty(pGridData[0].veriDt)) {
                dateSetting(fnGetToday(0, 0)); //일자에 셋팅 - 일자, 최소일자, 최대일자, 샘플링일자
            } else {
                dateSetting(pGridData[0].veriDt);
            }

            AUIGrid.setGridData(mcrnDiarGridId, pGridData);
            //파일조회
            if (pGridData[0].fileId != null && pGridData[0].fileId != '')
                initAdFile(formId);
        }
        if (!fnIsEmpty($.trim(date))) {
            //샘플링 일자
            var arrVeriDt = $('#analysisLogWriteForm').find('#veriDt').val().split("-");
            var arrDt = date.split("-");

            var vDt = new Date(arrVeriDt[0], Number(arrVeriDt[1]) - 1, arrVeriDt[2]);
            var dt = new Date(arrDt[0], Number(arrDt[1]) - 1, arrDt[2]);

            changeData((dt.getTime() - vDt.getTime()) / 1000 / 60 / 60 / 24);
        }
    }

    //결과목록 리셋
    function reseFormAndGrid(formId, gridId) {
        if (fileObj != null) {
            fileObj.reset();
        }

        $('#' + formId)[0].reset();
        $('#' + formId + ' input[type=hidden]').each(() => {
            if ($(this).attr('id') != 'fileSe') {
                $('#' + $(this).prop('id')).val("");
            }
        });
        $('#' + formId).find('#dateText').html("");
        $('#' + formId).find('#dayText').html("");//요일 추가 211122
        if (!!gridId) {
            AUIGrid.setGridData(gridId, []);
        }
    }

    //대조균주(계대) 팝업 리턴
    function getPasgReturnValue(returnValue) {
        const form = $("#analysisLogWriteForm");
        form.find('#pasgCd').val(returnValue.pasgCd);
        form.find('#strinNngNo').val(returnValue.strinNngNo);
    }

    //배지제조 팝업 리턴
    function getMdumMakeValue(returnValue) {
        var gId = "#grid_sampleList";
        var data = {};
        data.mdumMakeIdx = returnValue.mdumMakeIdx;
        data.mdumCd = returnValue.mdumCd;
        data.mdumNm = returnValue.mdumNm;
        data.makeDt = returnValue.makeDt;
        if (returnValue.rowIndex === "ALL") {
            //체크박스
            var chkItems = AUIGrid.getCheckedRowItems(gId);
            for (var i in chkItems) {
                AUIGrid.updateRow(gId, data, chkItems[i].rowIndex);
            }
            AUIGrid.setAllCheckedRows(gId, false);
        } else {
            AUIGrid.updateRow(gId, data, returnValue.rowIndex);
        }
    }

    //배지명 찾기
    function fnSearchMdumMake(rowIndex, mdumMakeIdx) {
        var veriDt = $('#dateText').text();
        dialogOpen('/rs/rs0504P.lims', {
                rowIndex: rowIndex,
                mdumMakeIdx: mdumMakeIdx,
                veriDt: veriDt
            }, "subWrap2",
            850,
            530
        );
    }

    // 미생물 분석 일지 일괄 입력 저장
    async function saveMultipleAnalysisLog() {
        const SAMPLE_GRID = "#grid_sampleList";
        const sampleList = AUIGrid.getGridData(SAMPLE_GRID);
        if (sampleList.length < 1) {
            alert("저장할 시료가 없습니다.");
            return;
        }
        let formData = $("#analysisLogWriteForm").serializeFormJSON();
        let result = 0;
        for (let i = 0; i < sampleList.length; i++) {
            const param = {
                ...formData,
                reqNo: sampleList[i].reqNo,
                itmSeq: sampleList[i].itmSeq,
                smpNo: sampleList[i].smpNo,
                addDiarDtlList: [sampleList[i]],
                uptDiarDtlList: [sampleList[i]],
            };
            result += await fnAjaxAction2("ad/adMcrnDiarSave.lims", JSON.stringify(param), "POST");
            fnAuditTrail("", "", "", JSON.stringify(param), "분석일지(미생물)>저장", "");
        }
    }

    function fnGrid3Search(items, analsDt) {
        var reqNoList = [];
        for (var i in items) {
            reqNoList.push(items[i].item.reqNo);
        }
        var grid3Data = fn_search_grid_add("ad/selectListSmpInfoByReqNoListWhenChangeDt.lims",
            "#grid_sampleList", {
                reqNoList,
                itmCd: items[0].item.itmCd,
                analsDt: analsDt,
                searchType: "AD"
            }
        );
        AUIGrid.setGridData("#grid_sampleList", grid3Data);
        if (grid3Data != null && grid3Data.length > 0) {
            //대조균주, 음성/양성대조균 결과, saveType
            const form = $("#analysisLogWriteForm");
            form.find('#pasgCd').val(grid3Data[0].pasgCd);
            form.find('#strinNngNo').val(grid3Data[0].strinNngNo);
            form.find('#posStrin').val(grid3Data[0].posStrin);
            form.find('#negStrin').val(grid3Data[0].negStrin);
            form.find('#saveType').val(grid3Data[0].saveType);
        }
    }

    /*
     * 그리드 첨부파일 팝업
     */
    function fnAddDiarDtlFile(fileId, fileSe, gridId, diarIdx) {
        if (fnIsEmpty(diarIdx)) {
            alert('해당 분석일지가 저장된 이후에 파일을 첨부해주세요.');
            return;
        }
        var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');
        filePop.open($.param({
            fileId: fileId,
            fileSe: "LM01",
            objId: gridId,
            editYn: "Y"
        }));
    }

    /*
     * 그리드 첨부파일 팝업 리턴
     */
    function popFileSaveReturn(returnValue) {
        const {fileId, objId} = returnValue;
        const data = {fileIdDtl: fileId};
        AUIGrid.updateRow(objId, data, "selectedIndex");
    }

    function initEvent() {
        dialogPop();
        $('#preDate').click(() => {
            changeData(-1);
        });

        $('#nextDate').click(() => {
            changeData(1);
        });

        $('#search_requestList').click(() => {
            reseFormAndGrid('analysisLogWriteForm', '#grid_sampleList'); // 시험항목 목록 초기화
            searchOwnTypeList();
        });

        $('#write_All_diary').click(() => {
            const checkedList = AUIGrid.getCheckedRowItems("#grid_requestList");
            if (checkedList.length === 0) {
                alert("의뢰를 체크해주세요.")
                return;
            }

            fn_form_bind("analysisLogWriteForm", checkedList[0].item);
            // 분석일지 작성 폼 및 달력 폼과 그리드까지 셋팅해줘야함.
            fnMcrnDiarLst(checkedList, '#grid_sampleList', null);

            var reqNo = checkedList[0].item.reqNo;

            var reqState = fnAjaxAction2("ad/checkArReqState.lims", JSON.stringify({reqNo: reqNo}), 'POST');

            if (reqState == null || (reqState != "L09050" && reqState != "L09051")) {
                $("#analysisLogWriteForm").find('.ajax-file-upload-red').hide();  	// 삭제등 버튼
            }
        });

        //대조균주찾기
        $('#antilordSearchBtn').click(() => {
            //시료 list가 없을 경우 팝업 안띄움
            var items = AUIGrid.getGridData("#grid_sampleList");
            if (items == 0) {
                alert("시료 목록이 없습니다.");
                return;
            }
            //분석일자가 없을 경우 못띄움
            var pAnalsDt = $.trim($('#analsDt',
                '#analysisLogWriteForm').val());
            if (fnIsEmpty(pAnalsDt)) {
                alert("샘플링일자를 선택해 주십시오.");
                return;
            }
            dialogOpen('/rs/rs0503P.lims',
                {veriDt: pAnalsDt},
                "subWrap2",
                930,
                550
            );
        });
        //샘플링일자변경
        const veriDt = $('#analysisLogWriteForm').find('#veriDt');
        veriDt.change(() => {
            //선택되어 있는 항목목록가져오기
            const checkList = AUIGrid.getCheckedRowItems("#grid_requestList");

            if (checkList.length < 1) {
                alert("항목이 선택되어 있지 않습니다.");
                return;
            }
            var editItm = AUIGrid.getEditedRowItems("#grid_sampleList");
            var pSaveType = $('#analysisLogWriteForm').find('#saveType').val();
            if (editItm.length > 0 || pSaveType === 'UI' || pSaveType === 'UU') {
                if (!confirm("모든 분석일자의 결과 데이터가 삭제됩니다. 변경하시겠습니까?")) {
                    document.getElementById("veriDt").value = veriDt[0].oldvalue;
                    return;
                }
                //DB삭제
                var gData = AUIGrid.getGridData("#grid_sampleList");
                if (gData.length > 0) {
                    var data = {veriDt: veriDt.val()};
                    data.delDiarDtlList = gData;
                    var del = fnAjaxAction2("ad/deleteAdMcrnDiarSDtl.lims", JSON.stringify(data), 'POST');
                    if (isNaN(del) || del === 0) { //isNaN true 문자 false 숫자
                        document.getElementById("veriDt").value = veriDt[0].oldvalue;
                        return;
                    }
                }
                //다시 조회 - 분석일자는 기본 샘플링일자와 동일
                fnGrid3Search(checkList, veriDt.val());
            }
            //일자에 셋팅 - 일자, 최소일자, 최대일자, 샘플링일자
            dateSetting(veriDt.val());
        });

        // diar 저장
        $('#analysisLogSaveBtn').click(() => {
            //의뢰 진행상태 DB 확인..!, 결과입력 또는 결과입력 반려일경우에만 수정가능
            let reqNo = $('#analysisLogWriteForm').find('#reqNo').val();
            if (fnIsEmpty($.trim(reqNo))) {
                alert("선택된 시험의뢰 또는 항목이 없습니다.");
                return;
            }
            const checkList = AUIGrid.getCheckedRowItems("#grid_requestList");
            for (let i = 0; i < checkList.length; i++) {
                const process = checkList[i].item.reqStateCd;
                if (process == null || (process !== "L09050" && process !== "L09051")) {
                    alert((i + 1) + "번째 의뢰가 결과 입력 단계가 아닙니다.");
                    return;
                }
            }

            // form validation
            if (formValidationCheck("analysisLogWriteForm")) {
                return;
            }

            fileObj.callBack = () => {
                saveMultipleAnalysisLog().then(() => {
                    alert("저장되었습니다");
                    const analsDt = document.getElementById('dateText').innerText;
                    const checkList = AUIGrid.getCheckedRowItems("#grid_requestList");
                    fnGrid3Search(checkList, analsDt);
                }).catch(() => {
                    alert("저장 과정 중 오류가 발생했습니다. 다시 시도해주세요");
                });
            }
            fileObj.startUpload();
        });

        //일괄보기 팝업
        $('#viewAnalysisLogBtn').click(() => {
            //시료 list가 없을 경우 팝업 안띄움
            var selItem = AUIGrid.getSelectedItems("#grid_requestList");
            if (selItem.length < 1) {
                alert("의뢰가 선택되지 않았습니다.");
                return;
            }
            var items = AUIGrid.getGridData("#grid_sampleList");
            if (items == 0) {
                alert("시료 목록이 없습니다.");
                return;
            }
            new LayerPop('popDiv',
                'ad/ad0101P.lims?reqNo='
                + selItem[0].item.reqNo
                + '&itmCd=' + selItem[0].item.itmCd
                + '&veriDt=' + $('#analysisLogWriteForm').find('#veriDt').val()
                + "&searchType=AD").open();
        });

        $("#excel_requestList").click(() => {
            AUIGrid.setProperty("#grid_requestList", "exportURL", "export.lims");
            AUIGrid.exportToXlsx("#grid_requestList", false, {});
        });

        //의뢰서 출력
        $("#print_requestReport").click(() => {
            var reqNo = "";
            var selectedItems = AUIGrid.getSelectedItems("#grid_requestList");
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            reqNo = selectedItems[0].item.reqNo;
            rdArView(reqNo);
        });
    }

    function searchOwnTypeList() {
        var str = $('#requestSearchForm').serializeFormJSON();
        fn_search_grid_data("ad/findOwnTypeListByUser.lims", '#grid_ownTypeList', str);
    }

    //RD출력 의뢰서
    function rdArView(reqNo) {
        var width = "100";
        var height = "100";
        var reqNo = reqNo;
        var data = "?reqNo=" + reqNo;
        var pop = window.open("cm/rdReqView.lims"
            + data,
            "arRd",
            "width=1000px," +
            " height=800px, " +
            "toolbar=no, " +
            "location=no, " +
            "menubar=no, " +
            "scrollbars=yes," +
            " status=yes," +
            " resizable=yes"
        );
    }

</script>
<div id="subWrap">
    <section class="subConArea">
        <article class="subConStit">
            <h6>분석일지(미생물/일괄작성)</h6>
            <div class="tbBtnBox" style="padding-top: inherit;">
                <button type="button" id="search_requestList" class="tbBtn">조회</button>
            </div>
        </article>
        <form id="requestSearchForm" name="requestSearchForm" onsubmit="return false;">
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th>의뢰구분</th>
                    <td colspan="3">
                        <select id="reqSe1" name="reqSe1" class="wd30p"></select>
                        <select id="reqSe2" name="reqSe2" class="wd30p"></select>
                        <select id="reqSe3" name="reqSe3" class="wd30p"></select>
                    </td>
                    <th>의뢰일</th>
                    <td>
                        <div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr"/></div>
                        <span class="mgL5 mgR5"> ~ </span>
                        <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd"/></div>
                    </td>
                </tr>
                <tr>
                    <th class="wd10p">의뢰번호</th>
                    <td>
                        <input type="text" id="sReqNo" name="reqNo" class="wd100p"/>
                    </td>
                    <th class="wd10p">의뢰업체명</th>
                    <td>
                        <input type="text" id="entpNm" name="entpNm" class="wd100p"/>
                    </td>
                    <th class="wd10p">진행상태</th>
                    <td>
                        <select id="reqState" name="reqState"></select>
                    </td>
                </tr>
                <tr>
                    <th>항목명</th>
                    <td>
                        <input type="text" id="repsItmNm" name="repsItmNm" class="wd100p">
                    </td>
                    <th>의뢰부서</th>
                    <td>
                        <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
                    </td>
                    <th>제목</th>
                    <td>
                        <input type="text" id="reqTitle" name="reqTitle" class="wd90p"/>
                    </td>
                </tr>
            </table>
        </form>
        <div class="conLine hT">
            <article class="subConStit">
                <h6>항목 목록</h6>
            </article>
            <div id="grid_ownTypeList" class="gridResize"></div>
        </div>
        <div class="conLine conLineBoxWdR2" style="float: right;">
            <article class="subConStit">
                <h6>의뢰 목록</h6>
                <div class="tbBtnBox" style="padding-top: inherit;">
                    <button type="button" id="write_All_diary" class="tbBtn">일괄작성</button>
                    <button type="button" id="excel_requestList" class="tbBtn">엑셀</button>
                    <button type="button" id="print_requestReport" class="tbBtn">의뢰서</button>
                </div>
            </article>
            <div id="grid_requestList" class="gridResize"></div>
        </div>
    </section>

    <div id="subWrap2" style="clear: both; padding-top: 5px;">
        <section class="subConArea mgT5">
            <article class="subConStit">
                <h6>분석일지 작성</h6>
                <div class="tbBtnBox">
                    <button class="tbBtn" type="button" id="viewAnalysisLogBtn">분석일지일괄보기</button>
                    <button class="tbBtn" id="analysisLogSaveBtn">저장</button>
                </div>
            </article>
            <form id="analysisLogWriteForm" name="analysisLogWriteForm" onsubmit="return false;">
                <input type="hidden" id="saveType" name="saveType"/>
                <input type="hidden" id="minDt" name="minDt"/>
                <input type="hidden" id="maxDt" name="maxDt"/>
                <input type="hidden" id="reqNo" name="reqNo"/>
                <input type="hidden" id="itmCd" name="itmCd"/>
                <table class="tb02">
                    <tr>
                        <th class="wd15p ensTh">샘플링일자</th>
                        <td class="wd30p">
                            <div class="dateBox">
                                <input type="text" id="veriDt" name="veriDt" readonly="readonly" class="inputCheck"
                                       onfocus="this.oldvalue = this.value"/>
                            </div>
                        </td>
                        <th rowspan="3" class="wd15p">사용장비</th>
                        <th class="wd15p">분주기</th>
                        <td>
                            <select id="dsps1Se" name="dsps1Se" class="wd45p"></select>
                            <select id="dsps2Se" name="dsps2Se" class="wd45p"></select>
                        </td>
                    </tr>
                    <tr>
                        <th>배양온도</th>
                        <td>
                            <input type="text" id="cultTprt" name="cultTprt" class="wd40p">&nbsp;℃
                        </td>
                        <th>배양기</th>
                        <td>
                            <select id="cumd1Se" name="cumd1Se" class="wd45p"></select>
                            <select id="cumd2Se" name="cumd2Se" class="wd45p"></select>
                        </td>
                    </tr>
                    <tr>
                        <th>담당자</th>
                        <td>
                            <input type="text" id="userNm" name="userNm" readonly="readonly" class="wd40p"/>
                        </td>
                        <th>클린벤치</th>
                        <td>
                            <select id="clbh1Se" name="clbh1Se" class="wd45p"></select>
                            <select id="clbh2Se" name="clbh2Se" class="wd45p"></select>
                        </td>
                    </tr>
                </table>
                <div class="bbsPageBtnBox2 mgT10" style="margin-bottom: 50px;">
                    <button id="preDate" type="button" class="bbsPageBtn mgR5"> <</button>
                    <input type="hidden" id="analsDt" name="analsDt" class="inputCheck"/>
                    <span id="dateText" class="psR psT2 ftSz13 mgL10 mgR5"></span>
                    <span id="dayText" class="psR psT2 ftSz13 mgR10"></span>
                    <button id="nextDate" type="button" class="bbsPageBtn mgL5"> ></button>
                </div>
                <table class="tb02 mgT5 mgB10">
                    <tr>
                        <th>대조균주</th>
                        <td colspan="3">
                            <input type="hidden" id="pasgCd" name="pasgCd"/>
                            <input type="text" id="strinNngNo" name="strinNngNo" class="wd70p" readonly="readonly"/>
                            <button type="button" id="antilordSearchBtn" class="tbBtn">찾기</button>
                        </td>
                    </tr>
                    <tr>
                        <th class="wd18p">양성대조군 결과</th>
                        <td>
                            <input type="text" id="posStrin" name="posStrin" class="wd40p"/>
                        </td>
                        <th class="wd18p">음성대조군 결과</th>
                        <td>
                            <input type="text" id="negStrin" name="negStrin" class="wd40p"/>
                        </td>
                    </tr>
                </table>
                <div id="grid_sampleList" class="gridResize"></div>
                <div id="fileManageDiv">
                    <input type="hidden" id="fileId" name="fileId"/>
                    <input type="hidden" id="fileSe" name="fileSe" value="AD01"/>
                    <div id="fileuploader">파일추가</div>
                    <div id="fileuploaderOutput"></div>
                </div>
            </form>
        </section>
    </div>

    <div id="popDiv"></div>
    <div id="popDialog"></div>
</div>
