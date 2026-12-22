<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<body>
<div id="subWrap">

    <article class="subConStit">
        <h6>의뢰 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar12MBtn05" class="tbBtn">조회</button>
            <button type="button" id="ar12MBtn10" class="tbBtn">분석의견</button>
            <button type="button" id="ar12MBtn01" class="tbBtn">의뢰정보</button>
            <button type="button" id="ar12MBtn03" class="tbBtn">반려</button>
            <button type="button" id="ar12MBtn04" class="tbBtn">결과취합확인</button>

        </div>
    </article>

    <form id="ar12SearchForm" name="ar12SearchForm" onsubmit="return false;">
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
                    <select id="reqState" name="reqState"></select>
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
            <button type="button" id="ar12MBtn06" class="tbBtn">수치형기준보기</button>
            <button type="button" id="ar12MBtn07" class="tbBtn">선택형기준보기</button>
            <button type="button" id="ar12MBtn08" class="tbBtn">2/3군법기준보기</button>
            <button type="button" id="ar12MBtn09" class="tbBtn">서술형기준보기</button>
        </div>
    </article>

    <div id="grid03_wrap" class="gridResize"></div>
    <div id="popDiv"></div>

</div>
</body>

<script type="text/javascript">
    $(document).ready(() => {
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
        $('#ar12SearchForm').find('#reqDtStr').val(fnGetToday(2, 0));
        $('#ar12SearchForm').find('#reqDtEnd').val(fnGetToday(-1, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        var reqStateLst = _.filter(getCodeList(codeList, "L09"), (value) => {
            return value.code == 'L09070'
        }); //의뢰진행상태

        jsonComboForm("reqSe1", "ALL", null, "ar12SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", null, "ar12SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", null, "ar12SearchForm", reqSe3Lst);
        jsonComboForm("reqState", "NON", null, "ar12SearchForm", reqStateLst);
    }

    function initGrid(codeList) {
        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        initReqGird(reqGridId, codeList);
        initSmpGird(smpGridId, codeList);
        initItmGird(itmGridId, codeList, "ar12");

        //의뢰정보 선택
        AUIGrid.bind(reqGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputSmp.lims", smpGridId, {reqNo: items.reqNo});
            smpLayout(items.sampleInfoSe);
            AUIGrid.setGridData(itmGridId, []); // 시험항목 목록 초기화
        });

        //시료정보 선택
        AUIGrid.bind(smpGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputItm.lims", itmGridId, {reqNo: items.reqNo, smpNo: items.smpNo});
            itmLayout(itmGridId, "05");
        });
        fn_Enter_Search("ar12SearchForm", "ar12MBtn05");
    }

    function initEvent() {
        var reqGridId = "#grid01_wrap";
        var itmGridId = "#grid03_wrap";

        var repeatPop = new LayerPop('popDiv', '/ar/ar1201P.lims');

        //분석의견
        $('#ar12MBtn10').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            repeatPop.open({cmtSe: "2", reqNo: selectedItems[0].item.reqNo, apprId: selectedItems[0].item.apprId});
        });

        //반려
        $('#ar12MBtn03').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }

            var result = fnAjaxAction2("/ar12/rejectInputReqSum.lims", JSON.stringify({
                reqNo: selectedItems[0].item.reqNo,
                apprId: selectedItems[0].item.apprId
            }), 'POST');
            if (result.message === 'SUCESS') {
                alert('해당 의뢰건이 반려되었습니다.');
                reqSearch();

                //audit
                fnAuditTrail("", "", "", JSON.stringify({
                    reqNo: selectedItems[0].item.reqNo,
                    apprId: selectedItems[0].item.apprId
                }), "점담당확인>반려", "");
            }
        });


        //결과취합확인
        $('#ar12MBtn04').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var reqJdg = selectedItems[0].item.reqJdg;

            if (trim(reqJdg) === "L11002") { //의뢰 판정: 부적합
                repeatPop.open({cmtSe: "1", reqNo: selectedItems[0].item.reqNo});
            } else {//의뢰판정:적합
                var result = fnAjaxAction2("/ar12/updateInputReqSum.lims",
                    JSON.stringify({reqNo: selectedItems[0].item.reqNo}),
                    'POST');
                if (result.message === 'SUCESS') {
                    alert('해당 의뢰건이 결재되었습니다.');
                    reqSearch();
                    //audit
                    fnAuditTrail("", "", "", JSON.stringify({reqNo: selectedItems[0].item.reqNo}), "점담당확인>결재취합확인", "");
                }
            }
        });

        //조회
        $('#ar12MBtn05').click(() => {
            reqSearch();
        });

        //수치형기준보기
        $('#ar12MBtn06').click(() => {
            itmLayout(itmGridId, "01");
        });

        //선택형기준보기
        $('#ar12MBtn07').click(() => {
            itmLayout(itmGridId, "02");
        });

        //2/3군법기준보기
        $('#ar12MBtn08').click(() => {
            itmLayout(itmGridId, "03");
        });

        //서술형
        $('#ar12MBtn09').click(() => {
            itmLayout(itmGridId, "04");
        });

        //의뢰정보
        $('#ar12MBtn01').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length === 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var item = selectedItems[0].item;
            gfncShowWindow("/ar/ar0201P.lims?" + $.param(item), "의뢰정보", 1000, 600, "scrollbars=yes", null);
        });
    }

    //분석의견 팝업 반영
    function popReqCmtReturn() {
        reqSearch();
    }

    function reqSearch() {
        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        var str = $('#ar12SearchForm').serializeFormJSON();
        str.srcMenuCd = '030400';
        fn_search_grid_data("/ar09/selectListInputReq.lims", reqGridId, str);
        AUIGrid.setGridData(smpGridId, []);
        AUIGrid.setGridData(itmGridId, []);
    }

    // 시료정보구분 동적 헤더
    function smpLayout(smpVal) {
        /*
         * 가공식품					L05001
         *   농산물					L05002
         *	  수산물					L05003
         *	  축산물					L05004
         * 가공식품(유통/소비) 		L05005
         *	가공식품(품질유지기한)	    L05006
         * 축산물(유통/소비)			L05007
         * 가공식품                   L05008
         * 축산물                     L05009
         */
        const girdId = "#grid02_wrap";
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

</script>