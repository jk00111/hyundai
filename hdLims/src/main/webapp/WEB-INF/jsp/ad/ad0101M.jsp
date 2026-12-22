<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ad/anaInput.js'/>"></script>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        var data = {
            "preCode": "labDept",
            "exCode1": "testMth",
            "list": [{"preCode": "L01"}, {"preCode": "L02"}, {"preCode": "L03"},
                {"preCode": "L09"}, {"preCode": "L25"}, {"preCode": "L26"},
                {"preCode": "L27"}, {"preCode": "L28"}, {"preCode": "L11"},
                {"preCode": "L29"}, {"preCode": "L34"}, {"preCode": "L20"},
                {"preCode": "L21"}, {"preCode": "L22"}]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid(codeList);
        initEvent();
        initAdFile("ad0101MsmpForm");

        //기본조회
        $('#ad0101Mbtn01').click();
    });

    function initSearch(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        fnDatePickerImg("veriDt");
        $('#reqDtStr', '#ad0101MsearchForm').val(fnGetToday(6, 0));
        $('#reqDtEnd', '#ad0101MsearchForm').val(fnGetToday(0, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03

        var reqStateLst = getCodeList(codeList, "L09"); //의뢰구분3_L03

        var dspsSeLst = getCodeList(codeList, "L20"); //분주기
        var cumdSeLst = getCodeList(codeList, "L21"); //배양기
        var clbhSeLst = getCodeList(codeList, "L22"); //클린벤치

        jsonComboForm("reqSe1", "ALL", null, "ad0101MsearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", null, "ad0101MsearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", null, "ad0101MsearchForm", reqSe3Lst);
        jsonComboForm("reqState", "L09050", "ALLNAME", "ad0101MsearchForm", reqStateLst);

        jsonComboForm("dsps1Se", null, null, "ad0101MsmpForm", dspsSeLst);
        jsonComboForm("cumd1Se", null, null, "ad0101MsmpForm", cumdSeLst);
        jsonComboForm("clbh1Se", null, null, "ad0101MsmpForm", clbhSeLst);
        jsonComboForm("dsps2Se", null, null, "ad0101MsmpForm", dspsSeLst);
        jsonComboForm("cumd2Se", null, null, "ad0101MsmpForm", cumdSeLst);
        jsonComboForm("clbh2Se", null, null, "ad0101MsmpForm", clbhSeLst);
    }

    function initGrid(codeList) {
        var reqGridId = "#grid_ad0101M";
        var itmGrpGridId = "#grid2_ad0101M";
        var mcrnDiarGridId = "#grid3_ad0101M";
        initReqGird(reqGridId, codeList);
        initItmGrpGird(itmGrpGridId, 630);
        initMcrnDiarGird(mcrnDiarGridId, 1, codeList);

        //의뢰정보 선택 (cellClick대신rowCheckClick으로 체크박스 된 의뢰바인딩??-오웅)
        AUIGrid.bind(reqGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("ad/selectListInputItmGrp.lims", itmGrpGridId, {reqNo: items.reqNo});
            fnMcrnDiarReset('ad0101MsmpForm', mcrnDiarGridId); // 시험항목 목록 초기화
        });

        //의뢰정보 선택
        AUIGrid.bind(reqGridId, "rowCheckClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 5) {
                return;
            }
            fn_search_grid_data("ad/selectListInputItmGrp.lims", itmGrpGridId, {reqNo: items.reqNo});
            fnMcrnDiarReset('ad0101MsmpForm', mcrnDiarGridId); // 시험항목 목록 초기화
        });

        //항목목록 선택
        AUIGrid.bind(itmGrpGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fnMcrnDiarLst(items, mcrnDiarGridId, null);

            var reqNo = $('#ad0101MsmpForm').find('#reqNo').val();

            var reqState = fnAjaxAction2("ad/checkArReqState.lims", JSON.stringify({reqNo}), 'POST');
            if (!reqState || (reqState !== "L09050" && reqState !== "L09051")) {
                $("#ad0101MsmpForm").find('.ajax-file-upload-red').hide();  	// 삭제등 버튼
            }
        });

        //시료 sorting 제한
        AUIGrid.bind(mcrnDiarGridId, "headerClick", (event) => {
            const {dataField} = event;
            if (dataField === "pasgImg") {
                const checkedRows = AUIGrid.getCheckedRowItems(mcrnDiarGridId);
                if (checkedRows === 0 || checkedRows === "0") {
                    alert('일괄 반영할 시료 행을 체크하세요.');
                    return false;
                }
                fnSearchMdumMake("ALL", null);
                return false;
            }
        });

        //시료 결과값 수정시 완료일 자동 셋팅
        AUIGrid.bind(mcrnDiarGridId, "cellEditEnd", (event) => {
            const {type, dataField, value, rowIndex} = event;
            if (type === "cellEditEnd") {
                if (dataField === "rstVal" && !fnIsEmpty($.trim(value))) {
                    if (fnIsEmpty($.trim(event.item.cmplDt))) {
                        event.item.cmplDt = $('#dateText').text();
                        AUIGrid.updateRow(mcrnDiarGridId, event.item, rowIndex);
                    }
                }
            }
        });
        var repeatPop = new LayerPop('popDiv', '/ar/ar0901P.lims');

        //시료 결과값 클릭시... 유형이 2군법 또는 3군법일때 팝업 open
        AUIGrid.bind(mcrnDiarGridId, "cellEditBegin", (event) => {
            const {dataField, item} = event;
            const {jdgFomCd} = item;
            if (dataField === "rstVal" && (jdgFomCd === 'L25003' || jdgFomCd === 'L25004')) {
                fnRstValPop(event, repeatPop, mcrnDiarGridId);
                return false;
            }
        });
        fn_Enter_Search("ad0101MsearchForm", "ad0101Mbtn01");
    }

    //2/3군법결과입력
    function fnRstValPop(event, repeatPop, mcrnDiarGridId) {
        var selectedItems = AUIGrid.getSelectedItems(mcrnDiarGridId);
        if (selectedItems.length > 1 || selectedItems.length === 0) {
            alert('한 건의 항목을 선택해주세요.');
            return;
        }
        var data = selectedItems[0].item;
        delete data._$uid;
        if (data.mcrn2n === 0 || data.mcrn2n === "0") {
            alert('검사시료수가 입력되지 않았습니다.');
            return;
        }
        data.itmNm = (fnIsEmpty(data.itmNm)) ? data.repsItmNm : data.itmNm;
        repeatPop.open($.param(data));
    }

    //팝업의 반복실험결과판정 리턴
    function popItmReptitSubmit(result) {
        var selectedItems = AUIGrid.getSelectedItems("#grid3_ad0101M");
        var data = selectedItems[0];
        var cmplDt = $('#dateText').text();
        const {rstVal, itmJdg, markVal} = result;
        AUIGrid.updateRow("#grid3_ad0101M", {
                rstVal,
                itmJdg,
                markVal,
                cmplDt,
            }, data.rowIndex
        );
    }

    //날짜 셋팅
    function dateSetting(date) {
        const form = $("#ad0101MsmpForm");
        form.find('#dateText').html(date);
        form.find('#analsDt').val(date);
        form.find('#veriDt').val(date);
        form.find('#minDt').val(date);
        form.find('#maxDt').val(fnDayAdd(date, 20));
        form.find('#dayText').html(fnGetDayLabel(date));
        if (fnGetDayLabel(date) === '(일)' || fnGetDayLabel(date) === '(토)') {//주말일때 빨간색 표시
            document.getElementById('dayText').style.color = '#ff0000';
            return;
        }
        document.getElementById('dayText').style.color = '#000000';
    }

    //날짜 변경
    function changeData(direction) {
        //바꾸기 전 확인 1
        var selItem = AUIGrid.getSelectedItems("#grid2_ad0101M");
        if (selItem.length === 0) {
            alert("항목이 선택되어 있지 않습니다.");
            return;
        }
        const form = $("#ad0101MsmpForm");
        var cDate = form.find('#dateText').html();
        var changDate = fnDayAdd(cDate, direction);

        var minDate = new Date(form.find('#minDt').val()).getTime();
        var maxDate = new Date(form.find('#maxDt').val()).getTime();
        if (minDate <= new Date(changDate).getTime() && new Date(changDate).getTime() < maxDate) {
            //바꾸기 전 확인 2
            var editItm = AUIGrid.getEditedRowItems("#grid3_ad0101M");
            if (editItm.length > 0) {
                if (!confirm("[" + cDate + "]의 수정중인 결과 데이터가 삭제됩니다. 변경하시겠습니까?")) {
                    return;
                }
            }
            //다시 조회 - 분석일자는 기본 샘플링일자와 동일
            fnGrid3Search(selItem[0].item, changDate);

            form.find('#dateText').html(changDate);
            form.find('#analsDt').val(changDate);
            form.find('#dayText').html(fnGetDayLabel(changDate));
            if (fnGetDayLabel(changDate) === '(일)' || fnGetDayLabel(changDate) === '(토)') {//주말일때 빨간색 표시
                document.getElementById('dayText').style.color = '#ff0000';
                return;
            }
            document.getElementById('dayText').style.color = '#000000';
        } else {
            alert("샘플링일로부터 20일 이후까지 입력만 가능합니다.");
        }
    }

    //분석일지 조회
    function fnMcrnDiarLst(items, mcrnDiarGridId, date) {
        var formId = 'ad0101MsmpForm';

        fnMcrnDiarReset(formId, mcrnDiarGridId);
        var pGridData = fn_search_grid_add("ad/selectListInputSmp.lims",
            mcrnDiarGridId, {
                reqNo: items.reqNo,
                itmCd: items.itmCd,
                searchType: "AD"
            });
        if (pGridData != null && pGridData.length > 0) {
            fn_form_bind(formId, pGridData[0]);
            if (fnIsEmpty(pGridData[0].veriDt)) {
                dateSetting(fnGetToday(0, 0)); //일자에 셋팅 - 일자, 최소일자, 최대일자, 샘플링일자
            } else {
                dateSetting(pGridData[0].veriDt);
            }

            AUIGrid.setGridData(mcrnDiarGridId, pGridData);
            //파일조회
            if (pGridData[0].fileId != null && pGridData[0].fileId != '') {
                initAdFile(formId);
            }
        }
        if (!fnIsEmpty($.trim(date))) {
            //샘플링 일자
            var arrVeriDt = $('#ad0101MsmpForm').find('#veriDt').val().split("-");
            var arrDt = date.split("-");

            var vDt = new Date(arrVeriDt[0], Number(arrVeriDt[1]) - 1, arrVeriDt[2]);
            var dt = new Date(arrDt[0], Number(arrDt[1]) - 1, arrDt[2]);

            changeData((dt.getTime() - vDt.getTime()) / 1000 / 60 / 60 / 24);
        }
    }

    //결과목록 리셋
    function fnMcrnDiarReset() {
        var formId = 'ad0101MsmpForm';

        if (!!fileObj) {
            fileObj.reset();
        }

        $('#' + formId)[0].reset();
        $('#' + formId + ' input[type=hidden]').each(() => {
            if ($(this).attr('id') != 'fileSe')
                $('#' + $(this).prop('id')).val("");
        });
        $('#' + formId).find('#dateText').html("");
        $('#' + formId).find('#dayText').html("");
        AUIGrid.setGridData("#grid3_ad0101M", []);
    }

    //대조균주(계대) 팝업 리턴
    function getPasgReturnValue(returnValue) {
        const form = $("#ad0101MsmpForm");
        form.find('#pasgCd').val(returnValue.pasgCd);
        form.find('#strinNngNo').val(returnValue.strinNngNo);
    }

    //배지제조 팝업 리턴
    function getMdumMakeValue(returnValue) {
        var gId = "#grid3_ad0101M";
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
            return;
        }
        AUIGrid.updateRow(gId, data, returnValue.rowIndex);
    }

    //배지명 찾기
    function fnSearchMdumMake(rowIndex, mdumMakeIdx) {
        var veriDt = $('#dateText').text();
        dialogOpen('/rs/rs0504P.lims', {
            rowIndex,
            mdumMakeIdx,
            veriDt,
        }, "subWrap2", 850, 530);
    }

    // 배지 그리드 저장
    function fnAd0101Msave() {
        const diarGridId = "#grid3_ad0101M";
        const gridData = AUIGrid.getGridData(diarGridId);

        if (gridData.length <= 0) {
            alert("결과를 저장할 시료가 없습니다.");
            return;
        }

        const data = $("#ad0101MsmpForm").serializeFormJSON();
        data.addDiarDtlList = gridData;

        let result = 0;
        for (let i = 0; i < gridData.length; i++) {
            const param = {
                ...data,
                itmSeq: gridData[i].itmSeq,
                smpNo: gridData[i].smpNo,
                addDiarDtlList: [gridData[i]],
                uptDiarDtlList: [gridData[i]],
            };
            result += fnAjaxAction2("ad/adMcrnDiarSave.lims", JSON.stringify(param), "POST");
            fnAuditTrail("", "", "", JSON.stringify(param), "분석일지(미생물)>저장", "");
        }
        // DB 저장
        if (result === gridData.length) {
            alert("저장되었습니다.");
            //결과목록 다시 조회
            var selectedItems = AUIGrid.getSelectedItems("#grid2_ad0101M");
            if (selectedItems.length <= 0) {
                alert("선택된 시험항목이 없습니다.");
                fnMcrnDiarReset('ad0101MsmpForm', diarGridId);
                return;
            }
            fnMcrnDiarLst(selectedItems[0].item, diarGridId, data.analsDt);
        }
    }

    function fnGrid3Search(item, analsDt) {
        var grid3Data = fn_search_grid_add("ad/selectMcrnDiarDtlLst.lims", "#grid3_ad0101M", {
            reqNo: item.reqNo,
            itmCd: item.itmCd,
            analsDt: analsDt,
            searchType: "AD"
        });
        AUIGrid.setGridData("#grid3_ad0101M", grid3Data);
        if (grid3Data != null && grid3Data.length > 0) {
            const form = $("#ad0101MsmpForm");
            //대조균주, 음성/양성대조균 결과, saveType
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
        var data;
        data = {
            fileIdDtl: returnValue.fileId
        };
        AUIGrid.updateRow(returnValue.objId, data, "selectedIndex");
    }

    function initEvent() {
        dialogPop();
        $('#ad0101Mbtn01').click(() => {
            var str = $('#ad0101MsearchForm').serializeFormJSON();
            str.srcMenuCd = '030100';  //결과담당자 단위로 조회 AR_ITM USER_ID
            fn_search_grid_data("ad/selectListInputReq.lims", "#grid_ad0101M", str);
            AUIGrid.setGridData("#grid2_ad0101M", []); // 시험항목 목록 초기화
            fnMcrnDiarReset('#ad0101MsearchForm', "#grid3_ad0101M");
        });

        $('#preDate').click(() => {
            changeData(-1);
        });

        $('#nextDate').click(() => {
            changeData(1);
        });

        //대조균주찾기
        $('#ad0101MsmpBtn01').click(() => {
            //시료 list가 없을 경우 팝업 안띄움
            var items = AUIGrid.getGridData("#grid3_ad0101M");
            if (items == 0) {
                alert("시료 목록이 없습니다.");
                return;
            }
            //분석일자가 없을 경우 못띄움
            var pAnalsDt = $.trim($('#analsDt', '#ad0101MsmpForm').val());
            if (fnIsEmpty(pAnalsDt)) {
                alert("샘플링일자를 선택해 주십시오.");
                return;
            }
            dialogOpen('/rs/rs0503P.lims', {
                    veriDt: pAnalsDt
                },
                "subWrap2",
                930,
                550
            );
        });

        //샘플링일자변경
        const veriDt = $('#ad0101MsmpForm').find('#veriDt');
        veriDt.change(() => {
            //선택되어 있는 항목목록가져오기
            var selItem = AUIGrid.getSelectedItems("#grid2_ad0101M");
            if (selItem.length === 0) {
                alert("항목이 선택되어 있지 않습니다.");
                return;
            }
            var editItm = AUIGrid.getEditedRowItems("#grid3_ad0101M");
            var pSaveType = $('#ad0101MsmpForm').find('#saveType').val();
            if (editItm.length > 0 || pSaveType === 'UI' || pSaveType === 'UU') {
                if (!confirm("모든 분석일자의 결과 데이터가 삭제됩니다. 변경하시겠습니까?")) {
                    document.getElementById("veriDt").value = veriDt[0].oldvalue;
                    return;
                }
                //DB삭제
                var gData = AUIGrid.getGridData("#grid3_ad0101M");
                if (gData.length > 0) {
                    var data = {veriDt: veriDt.val()};
                    data.delDiarDtlList = gData;
                    var del = fnAjaxAction2("ad/deleteAdMcrnDiarSDtl.lims", JSON.stringify(data), 'POST');
                    if (isNaN(del) || del === 0) { //isNaN true 문자 false 숫자
                        veriDt.val(veriDt[0].oldvalue);
                        return;
                    }
                }
                //다시 조회 - 분석일자는 기본 샘플링일자와 동일
                fnGrid3Search(selItem[0].item, veriDt.val());
            }
            //일자에 셋팅 - 일자, 최소일자, 최대일자, 샘플링일자
            dateSetting(veriDt.val());
        });

        //diar 저장
        $('#ad0101Mbtn02').click(() => {
            //의뢰 진행상태 DB 확인..!, 결과입력 또는 결과입력 반려일경우에만 수정가능
            var reqNo = $('#ad0101MsmpForm').find('#reqNo').val();
            if (fnIsEmpty($.trim(reqNo))) {
                alert("선택된 시험의뢰 또는 항목이 없습니다.");
                return;
            }
            var reqState = fnAjaxAction2("ad/checkArReqState.lims", JSON.stringify({reqNo: reqNo}), 'POST');
            //AUIGrid.updateRow("", {reqState:}, "selectedIndex");
            if (!reqState || (reqState !== "L09050" && reqState !== "L09051")) {
                alert("결과입력단계가 아닙니다.");
                return;
            }

            //form validation
            if (formValidationCheck("ad0101MsmpForm")) {
                return;
            }

            fileObj.callBack = () => {
                fnAd0101Msave();
            }
            fileObj.startUpload();
        });

        //일괄보기 팝업
        $('#ad0101Mbtn03').click(() => {
            //시료 list가 없을 경우 팝업 안띄움
            var selItem = AUIGrid.getSelectedItems("#grid2_ad0101M");
            if (selItem.length === 0) {
                alert("항목이 선택되어 있지 않습니다.");
                return;
            }
            var items = AUIGrid.getGridData("#grid3_ad0101M");
            if (items == 0) {
                alert("시료 목록이 없습니다.");
                return;
            }
            new LayerPop('popDiv',
                'ad/ad0101P.lims?reqNo='
                + selItem[0].item.reqNo
                + '&itmCd='
                + selItem[0].item.itmCd
                + '&veriDt='
                + $('#ad0101MsmpForm').find('#veriDt').val()
                + "&searchType=AD"
            ).open();
        });

        $("#ad0101Mbtn99").click(() => {
            AUIGrid.setProperty("#grid_ad0101M", "exportURL", "export.lims");
            AUIGrid.exportToXlsx("#grid_ad0101M", false, {});
        });

        //의뢰서 출력
        $("#ad0101Mbtn98").click(() => {
            var reqNo = "";
            var selectedItems = AUIGrid.getSelectedItems("#grid_ad0101M");
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            reqNo = selectedItems[0].item.reqNo;
            rdArView(reqNo);
        });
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
            " height=800px," +
            " toolbar=no," +
            " location=no," +
            " menubar=no," +
            " scrollbars=yes," +
            " status=yes," +
            " resizable=yes"
        );
    }

</script>

<div id="subWrap">
    <article class="subConStit">
        <h6>의뢰 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ad0101Mbtn01" class="tbBtn">조회</button>
            <button type="button" id="ad0101Mbtn99" class="tbBtn">엑셀</button>
            <button type="button" id="ad0101Mbtn98" class="tbBtn">의뢰서</button>
        </div>
    </article>

    <form id="ad0101MsearchForm" name="ad0101MsearchForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th><label for="reqSe1">의뢰구분</label></th>
                <td colspan="3">
                    <select id="reqSe1" name="reqSe1" class="wd30p"></select>
                    <select id="reqSe2" name="reqSe2" class="wd30p"></select>
                    <select id="reqSe3" name="reqSe3" class="wd30p"></select>
                </td>
                <th><label for="reqDtStr">의뢰일</label></th>
                <td>
                    <div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr"/></div>
                    <span class="mgL5 mgR5"><label for="reqDtEnd"> ~ </label></span>
                    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd"/></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">의뢰번호</th>
                <td>
                    <input type="text" id="reqNo" name="reqNo" class="wd100p"/>
                </td>
                <th class="wd10p"><label for="entpNm">의뢰업체명</label></th>
                <td>
                    <input type="text" id="entpNm" name="entpNm" class="wd100p"/>
                </td>
                <th class="wd10p"><label for="reqState">진행상태</label></th>
                <td>
                    <select id="reqState" name="reqState"></select>
                </td>
            </tr>
            <tr>
                <th><label for="reqDeptNm">의뢰부서</label></th>
                <td>
                    <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
                </td>
                <th><label for="reqTitle">제목</label></th>
                <td colspan="3">
                    <input type="text" id="reqTitle" name="reqTitle" class="wd90p"/>
                </td>
            </tr>
        </table>
    </form>

    <div id="grid_ad0101M" class="gridResize"></div>

    <div id="subWrap2">
        <section class="subConArea mgT5">
            <div class="conLine hT gridResize" style="margin-right: 1%">
                <article class="subConStit">
                    <h6>항목 목록</h6>
                </article>
                <div id="grid2_ad0101M" class="gridResize"></div>
            </div>
            <form id="ad0101MsmpForm" name="ad0101MsmpForm" onsubmit="return false;">
                <input type="hidden" id="saveType" name="saveType"/>
                <input type="hidden" id="minDt" name="minDt"/>
                <input type="hidden" id="maxDt" name="maxDt"/>
                <input type="hidden" id="reqNo" name="reqNo"/>
                <input type="hidden" id="itmCd" name="itmCd"/>
                <div class="conLine conLineBoxWdR2">
                    <article class="subConStit">
                        <h6>분석일지 작성</h6>
                        <div class="tbBtnBox">
                            <button class="tbBtn" type="button" id="ad0101Mbtn03">분석일지일괄보기</button>
                            <button class="tbBtn" id="ad0101Mbtn02">저장</button>
                        </div>
                    </article>
                    <table class="tb02">
                        <tr>
                            <th class="wd15p ensTh"><label for="veriDt">샘플링일자</label></th>
                            <td class="wd30p">
                                <div class="dateBox">
                                    <input type="text" id="veriDt" name="veriDt" readonly="readonly" class="inputCheck"
                                           onfocus="this.oldvalue = this.value"/>
                                </div>
                            </td>
                            <th rowspan="3" class="wd15p"><label for="dsps1Se">사용장비</label></th>
                            <th class="wd15p"><label for="dsps2Se">분주기</label></th>
                            <td>
                                <select id="dsps1Se" name="dsps1Se" class="wd45p"></select>
                                <select id="dsps2Se" name="dsps2Se" class="wd45p"></select>
                            </td>
                        </tr>
                        <tr>
                            <th><label for="cultTprt">배양온도</label></th>
                            <td>
                                <input type="text" id="cultTprt" name="cultTprt" class="wd40p">&nbsp;℃
                            </td>
                            <th><label for="cumd1Se">배양기</label></th>
                            <td>
                                <select id="cumd1Se" name="cumd1Se" class="wd45p"></select>
                                <select id="cumd2Se" name="cumd2Se" class="wd45p"></select>
                            </td>
                        </tr>
                        <tr>
                            <th><label for="userNm">담당자</label></th>
                            <td>
                                <input type="text" id="userNm" name="userNm" readonly="readonly" class="wd40p"/>
                            </td>
                            <th><label for="clbh1Se">클린벤치</label></th>
                            <td>
                                <select id="clbh1Se" name="clbh1Se" class="wd45p"></select>
                                <select id="clbh2Se" name="clbh2Se" class="wd45p"></select>
                            </td>
                        </tr>
                    </table>
                </div>
                <div class="conLine conLineBoxWdR2 mgT10 psR">
                    <div class="bbsPageBtnBox2 mgT10">
                        <button id="preDate" type="button" class="bbsPageBtn mgR5"> <</button>
                        <input type="hidden" id="analsDt" name="analsDt" class="inputCheck"></input>
                        <span id="dateText" class="psR psT2 ftSz13 mgL10 mgR5"></span>
                        <span id="dayText" class="psR psT2 ftSz13 mgR10"></span>
                        <button id="nextDate" type="button" class="bbsPageBtn mgL5"> ></button>
                    </div>
                    <article class="subConStit">
                        <div class="tbBtnBox">
                            <!--  <button class="tbBtn" type="button" id="ad0101Mbtn03">일괄보기</button> -->
                        </div>
                    </article>

                    <table class="tb02 mgT5 mgB10">
                        <tr>
                            <th><label for="strinNngNo">대조균주</label></th>
                            <td colspan="3">
                                <input type="hidden" id="pasgCd" name="pasgCd"/>
                                <input type="text" id="strinNngNo" name="strinNngNo" class="wd70p" readonly="readonly"/>
                                <button type="button" id="ad0101MsmpBtn01" class="tbBtn">찾기</button>
                            </td>
                        </tr>
                        <tr>
                            <th class="wd18p"><label for="posStrin">양성대조군 결과</label></th>
                            <td>
                                <input type="text" id="posStrin" name="posStrin" class="wd40p"/>
                            </td>
                            <th class="wd18p"><label for="negStrin">음성대조군 결과</label></th>
                            <td>
                                <input type="text" id="negStrin" name="negStrin" class="wd40p"/>
                            </td>
                        </tr>
                    </table>
                    <div id="grid3_ad0101M" class="gridResize"></div>
                    <div id="fileManageDiv">
                        <input type="hidden" id="fileId" name="fileId"/>
                        <input type="hidden" id="fileSe" name="fileSe" value="AD01"/>
                        <div id="fileuploader">파일추가</div>
                        <div id="fileuploaderOutput"></div>
                    </div>
                </div>
            </form>
        </section>
    </div>

    <div id="popDiv"></div>
    <div id="popDialog"></div>
</div>
