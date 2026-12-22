<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

    <article class="subConStit">
        <h6>분석결과 결재</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar13MBtn07" class="tbBtn">조회</button>
            <button type="button" id="ar13MBtn99" class="tbBtn">성적서미리보기</button>
            <button type="button" id="ar13MBtn04" class="tbBtn">반려</button>
            <button type="button" id="ar13MBtn13" class="tbBtn">분석일지(미생물)</button>
            <button type="button" id="ar13MBtn14" class="tbBtn">분석일지</button>
            <button type="button" id="ar13MBtn01" class="tbBtn">분석의견</button>
            <button type="button" id="ar13MBtn02" class="tbBtn">의뢰정보</button>

            <button type="button" id="ar13MBtn05" class="tbBtn">결과승인</button>
            <button type="button" id="ar13MBtn06" class="tbBtn">일괄승인</button>

        </div>
    </article>

    <form id="ar13SearchForm" name="ar13SearchForm" onsubmit="return false;">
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
                    <div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr"/></div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd"/></div>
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
                    <select id="reqState" name="reqState" value="L09080"></select>
                </td>
            </tr>
        </table>
    </form>

    <div id="grid01_wrap" class="gridResize"></div>

    <article class="subConStit">
        <h6>시료 정보</h6>
    </article>

    <div id="grid02_wrap" class="gridResize"></div>

    <article class="subConStit">
        <h6>항목 목록</h6>
        <div class="tbBtnBox">
            <!-- <button type="button"  id="ar13MBtn12" class="tbBtn">분석일지</button> -->
            <button type="button" id="ar13MBtn08" class="tbBtn">수치형기준보기</button>
            <button type="button" id="ar13MBtn09" class="tbBtn">선택형기준보기</button>
            <button type="button" id="ar13MBtn10" class="tbBtn">2/3군법기준보기</button>
            <button type="button" id="ar13MBtn11" class="tbBtn">서술형기준보기</button>
        </div>
    </article>

    <div id="grid03_wrap" class="gridResize"></div>
    <div id="popDiv"></div>
    <div id="popDialog"></div>

</div>
<script type="text/javascript">
    $(document).ready(function () {

        var data = {
            "preCode": "labDept", "exCode1": "testMth",
            "list": [{"preCode": "L01"}, {"preCode": "L02"}, {"preCode": "L03"},
                {"preCode": "L09"}, {"preCode": "L25"}, {"preCode": "L26"},
                {"preCode": "L27"}, {"preCode": "L28"}, {"preCode": "L11"},
                {"preCode": "L34"}, {"preCode": "L29"}, {"preCode": "L37"},
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid(codeList);
        initEvent();

        reqSearch();
    });

    function initSearch(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        $('#ar13SearchForm').find('#reqDtStr').val(fnGetToday(2, 0));
        $('#ar13SearchForm').find('#reqDtEnd').val(fnGetToday(-1, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        var reqStateLst = _.filter(getCodeList(codeList, "L09"), function (value) {
            return value.code == ('L09080') || value.code == 'L09051'
        }); //의뢰진행상태

        jsonComboForm("reqSe1", "ALL", null, "ar13SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", null, "ar13SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", null, "ar13SearchForm", reqSe3Lst);
        jsonComboForm("reqState", "L09080", null, "ar13SearchForm", reqStateLst);
    }

    function initGrid(codeList) {

        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        initReqGird(reqGridId, codeList, {showRowCheckColumn: true});
        initSmpGird(smpGridId, codeList);
        initItmGird(itmGridId, codeList, "ar12");

        AUIGrid.showColumnByDataField(reqGridId, ["apprDegree", "degree", "reqJdg", "apprId"]);

        //의뢰정보 선택
        AUIGrid.bind(reqGridId, "cellClick", function (event) {

            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputSmp.lims", smpGridId, {reqNo: items.reqNo});
            changeColumnsByCode(items.sampleInfoSe);
            AUIGrid.setGridData(itmGridId, []); // 시험항목 목록 초기화
        });

        //시료정보 선택
        AUIGrid.bind(smpGridId, "cellClick", function (event) {

            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputItm.lims", itmGridId, {reqNo: items.reqNo, smpNo: items.smpNo});
            itmLayout(itmGridId, "05");
        });
        fn_Enter_Search("ar13SearchForm", "ar13MBtn07");

    }

    function initEvent() {
        //dialog팝업
        dialogPop();
        var reqGridId = "#grid01_wrap";
        var itmGridId = "#grid03_wrap";

        var repeatPop = new LayerPop('popDiv', '/ar/ar1201P.lims');


        //의뢰정보
        $('#ar13MBtn02').click(function () {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var item = selectedItems[0].item;
            gfncShowWindow("/ar/ar0201P.lims?" + $.param(item), "의뢰정보", 1000, 600, "scrollbars=yes", null);

        });

        //RAWDATA
        $('#ar13MBtn03').click(function () {

        });

        //분석의견
        $('#ar13MBtn01').click(function () {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            repeatPop.open({
                cmtSe: "2",
                reqNo: selectedItems[0].item.reqNo,
                apprNo: selectedItems[0].item.apprNo,
                apprId: selectedItems[0].item.apprId,
                apprSeq: selectedItems[0].item.apprSeq,
                apprDtlCount: selectedItems[0].item.apprDtlCount
            });
        });

        //반려
        $('#ar13MBtn04').click(function () {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var data = {
                cmtSe: "5",
                reqNo: selectedItems[0].item.reqNo,
                apprId: selectedItems[0].item.apprId,
                apprNo: selectedItems[0].item.apprNo,
                apprDtlCount: selectedItems[0].item.apprDtlCount,
                apprSeq: selectedItems[0].item.apprSeq
            };
            //alert(JSON.stringify(data));
            repeatPop.open(data);
        });

        //승인
        $('#ar13MBtn05').click(() => {
            const selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            const {item} = selectedItems[0];
            const {reqJdg, reqNo, apprId, apprNo, apprDtlCount, apprSeq} = item;
            const param = {
                cmtSe: "7",
                reqNo,
                reqJdg,
                apprId,
                apprNo,
                apprDtlCount,
                apprSeq,
            };
            //alert(JSON.stringify(data));
            const NOT_SUITED = "L11002";
            if (trim(reqJdg) === NOT_SUITED) { // 의뢰 판정: 부적합
                repeatPop.open(param);
            } else { // 의뢰판정: 적합
                if (!confirm("승인하시겠습니까?")) {
                    return;
                }
                const url = "/ar13/updateRstAppr.lims";
                const method = "POST";
                const result = fnAjaxAction2(url, JSON.stringify(param), method);
                const {message} = result;
                if (message === 'FAIL') {
                    alert('승인할 순서가 아닙니다.');
                    return;
                }
                if (message === 'SUCESS') {
                    alert('승인되었습니다.');
                }

                //audit
                fnAuditTrail("", "", "", JSON.stringify(param), "분석결과결재>승인", "");
                reqSearch();
            }
        });

        //일괄승인
        $('#ar13MBtn06').click(() => {
            var chkReqGrid = _(AUIGrid.getCheckedRowItems(reqGridId)).pluck('item').map((value) => {
                const {reqNo, reqJdg, apprId, apprSeq, apprNo, apprDtlCount} = value;
                return {
                    reqNo,
                    reqJdg,
                    apprId,
                    apprSeq,
                    apprNo,
                    apprDtlCount,
                };
            });
            if (chkReqGrid.length < 1) {
                alert('체크된 의뢰 건이 없습니다.');
            } else if (!_.every(chkReqGrid, (value) => {
                return value.reqJdg === "L11001";
            })) {
                alert('판정이 부적합인 의뢰가 있는 경우 일괄승인할 수 없습니다. ');
                var reject = _.reject(chkReqGrid, (value) => {
                    const {reqJdg} = value;
                    const NOT_SUITED = "L11002";
                    return reqJdg === NOT_SUITED;
                }).map((value) => {
                    const {reqNo} = value;
                    return reqNo;
                });
                AUIGrid.setCheckedRowsByIds(reqGridId, reject);
            } else {
                var data = {list: chkReqGrid};
                if (!confirm("승인하시겠습니까?")) {
                    return;
                }
                const url = "/ar13/updateRstAllAppr.lims";
                const method = "POST";
                const result = fnAjaxAction2(url, JSON.stringify(data), method);
                const {message} = result;
                if (message === 'SUCESS') {
                    alert('승인되었습니다.');
                    reqSearch();

                    //audit
                    fnAuditTrail("", "", "", JSON.stringify(data), "분석결과결재>일괄승인", "");
                }
            }
        });

        //조회
        $('#ar13MBtn07').click(function () {
            reqSearch();
        });

        //수치형기준
        $('#ar13MBtn08').click(function () {
            itmLayout(itmGridId, "01");
        });

        //선택형기준
        $('#ar13MBtn09').click(function () {
            itmLayout(itmGridId, "02");
        });

        // 2/3군법기준
        $('#ar13MBtn10').click(function () {
            itmLayout(itmGridId, "03");
        });

        //서술형기준
        $('#ar13MBtn11').click(function () {
            itmLayout(itmGridId, "04");
        });
        //분석일지팝업
        //$('#ar13MBtn12').click(function() {
        //	var selItem = AUIGrid.getSelectedItems("#grid03_wrap");
        //});
        //성적서미리보기
        $("#ar13MBtn99").click(function () {
            var reqNo = "";
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
            } else {
                reqNo = selectedItems[0].item.reqNo;
                rdArView(reqNo);
            }
        });
        //미생물분석일지1,2
        var ad0202Pop = new LayerPop('popDiv', '/ad/ad0202P.lims');
        var ad0101Pop = new LayerPop('popDiv', '/ad/ad0101P.lims');
        $("#ar13MBtn13").click(function () {
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0)
                alert('한 건의 의뢰를 선택해주세요.');
            else
                ad0101Pop.open($.param({
                    reqNo: selectedItems[0].item.reqNo,
                    itmCd: "NON",
                    veriDt: "1000-01-01",
                    searchType: "AR"
                }));
        });
        $("#ar13MBtn14").click(function () {
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0)
                alert('한 건의 의뢰를 선택해주세요.');
            else
                ad0202Pop.open($.param({reqNo: selectedItems[0].item.reqNo, itmCd: "NON", searchType: "AR"}));
        });
    }

    function rdArView(reqNo) {
        var width = "100";
        var height = "100";
        var reqNo = reqNo;
        var data = "?reqNo=" + reqNo;
        var pop = window.open("cm/rdArView.lims" + data, "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
    }

    //분석의견 팝업 반영
    function popReqCmtReturn() {
        reqSearch();
    }

    function reqSearch() {
        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        var str = $('#ar13SearchForm').serializeFormJSON();
        str.srcMenuCd = '030500';
        fn_search_grid_data("/ar13/selectListApprReq.lims", reqGridId, str);
        AUIGrid.setGridData(smpGridId, []);
        AUIGrid.setGridData(itmGridId, []);
    }

    /*
    // 시료정보구분 동적 헤더
    function smpLayout(smpVal) {
        var showCol = [];
        var hideCol = [];

        var a = ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"];
        var b = ["fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"];
        var c = ["mFarmFishNm"];
        var d = ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"];

        switch (smpVal) {
            case "L05001":
                showCol = a;
                hideCol = b.concat(c, d);
                break;
            case "L05002":
                showCol = b;
                hideCol = a.concat(c, d);
                break;
            case "L05003":
                showCol = c;
                hideCol = a.concat(b, d);
                break;
            case "L05004":
                showCol = d;
                hideCol = a.concat(b, c);
                break;
            default:
                break;
        }
        AUIGrid.hideColumnByDataField("#grid02_wrap", hideCol);
        AUIGrid.showColumnByDataField("#grid02_wrap", showCol);

    }
    */

    // 시료 정보 구분 코드에 따라 컬럼을 바꾼다.
    function changeColumnsByCode(sampleInfoSe) {
        const columnMap = new Map();
        columnMap.set("L05001", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
        columnMap.set("L05002", ["fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnMap.set("L05003", ["mFarmFishNm"]);
        columnMap.set("L05004", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnMap.set("L05005", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
        columnMap.set("L05006", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
        columnMap.set("L05007", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnMap.set("L05008", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
        columnMap.set("L05009", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        const GRID_ID = "#grid02_wrap";
        const allColumns = ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn",
            "lmFileId", "fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo", "mFarmFishNm", "aPrcplantNm", "aSlthuNm", "aIdntfcNo"];
        AUIGrid.hideColumnByDataField(GRID_ID, allColumns);
        AUIGrid.showColumnByDataField(GRID_ID, columnMap.get(sampleInfoSe));
        changeExpiredDateColumnNameByCode(sampleInfoSe);
    }

    // 시료 정보 구분 코드에 따라 소비기한/유통기한 코드를 바꾼다.
    function changeExpiredDateColumnNameByCode(sampleInfoSe) {

        const columnMap = new Map();
        columnMap.set("L05001", "유통기한");
        columnMap.set("L05002", "유통기한");
        columnMap.set("L05003", "유통기한");
        columnMap.set("L05004", "유통기한");
        columnMap.set("L05005", "유통/소비기한");
        columnMap.set("L05006", "품질유지기한");
        columnMap.set("L05007", "유통/소비기한");
        columnMap.set("L05008", "소비기한");
        columnMap.set("L05009", "소비기한");
        const GRID_ID = "#grid02_wrap";
        const targetDataField = "shlifeDt";
        const targetColumnIndex = AUIGrid.getColumnIndexByDataField(GRID_ID, targetDataField);
        const propObject = {headerText: columnMap.get(sampleInfoSe)};
        AUIGrid.setColumnProp(GRID_ID, targetColumnIndex, propObject);
    }

    // 그리드 데이터 전부 삭제하기
    function clearGridData(GRID_ID) {
        AUIGrid.setGridData(GRID_ID, []);
    }
</script>