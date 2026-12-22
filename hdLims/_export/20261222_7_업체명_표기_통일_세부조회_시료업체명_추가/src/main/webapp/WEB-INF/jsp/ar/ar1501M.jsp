<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<div id="subWrap">

    <article class="subConStit">
        <h6>의뢰 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar15MBtn01" class="tbBtn">조회</button>
            <button type="button" id="ar15MBtn18" class="tbBtn">기안일자확인</button>
            <button type="button" id="ar15MBtn13" class="tbBtn">분석일지(미생물)</button>
            <button type="button" id="ar15MBtn14" class="tbBtn">분석일지</button>
            <button type="button" id="ar15MBtn16" class="tbBtn">의뢰서보기</button>
            <button type="button" id="ar15MBtn07" class="tbBtn">의뢰정보</button>
            <button type="button" id="ar15MBtn15" class="tbBtn">분석의견</button>
            <button type="button" id="ar15MBtn06" class="tbBtn">의뢰복사</button>
            <button type="button" id="ar15MBtn98" class="tbBtn">엑셀</button>
            <button type="button" id="ar15MBtn17" class="tbBtn">결재회수</button>
        </div>
    </article>

    <form id="ar15SearchForm" name="ar15SearchForm" onsubmit="return false;">
        <input type="hidden" id="srcType" name="srcType" value="${srcType}">
        <input type="hidden" id="reqJdg" name="reqJdg" value="">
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
                    <input type="text" id="reqNo" name="reqNo" class="wd100p">
                </td>
                <th class="wd8p">제목</th>
                <td>
                    <input type="text" id="reqTitle" name="reqTitle" class="wd100p">
                </td>
                <th class="wd8p">의뢰업체명</th>
                <td>
                    <input type="text" id="entpNm" name="entpNm" class="wd100p">
                </td>
            </tr>
            <tr>
                <th class="wd8p">의뢰부서</th>
                <td>
                    <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p">
                </td>
                <th class="wd8p">진행상태</th>
                <td>
                    <select id="reqState" name="reqState"></select>
                </td>
                <th class="wd8p">의뢰자</th>
                <td>
                    <input type="text" id="reqUserNm" name="reqUserNm" class="wd100p">
                </td>
            </tr>
        </table>
    </form>

    <div id="grid01_wrap" class="gridResize"></div>

    <article class="subConStit">
        <h6>시료 정보</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar01Btn13" class="tbBtn">시료구분코드출력</button>
            <button type="button" id="ar15MBtn99" class="tbBtn">엑셀</button>
        </div>
    </article>

    <div id="grid02_wrap" class="gridResize"></div>

    <article class="subConStit">
        <h6>항목 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar15MBtn02" class="tbBtn">수치형기준보기</button>
            <button type="button" id="ar15MBtn03" class="tbBtn">선택형기준보기</button>
            <button type="button" id="ar15MBtn04" class="tbBtn">2/3군법기준보기</button>
            <button type="button" id="ar15MBtn05" class="tbBtn">서술형기준보기</button>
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
                {"preCode": "L29"}, {"preCode": "L34"}, {"preCode": "L37"},
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid(codeList);
        initEvent();

        rstIntReqSearch();
    });

    function initSearch(codeList) {

        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        $('#ar15SearchForm').find('#reqDtStr').val(fnGetToday(2, 0));
        $('#ar15SearchForm').find('#reqDtEnd').val(fnGetToday(-1, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        var reqStateLst = getCodeList(codeList, "L09"); //시험의뢰 진행상태

        jsonComboForm("reqSe1", "null", "ALLNAME", "ar15SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "null", "ALLNAME", "ar15SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "null", "ALLNAME", "ar15SearchForm", reqSe3Lst);

        var srcType = $('#ar15SearchForm').find('#srcType').val();

        if (!fnIsEmpty(srcType)) {
            var reqState = null;
            if (srcType == 'latelyReq') {
                reqState = 'L09010';
            } else if (srcType == 'incongruityReq') {
                reqState = 'L09090';
                $('#ar15SearchForm').find('#reqJdg').val('L11002');
            }

            jsonComboForm("reqState", reqState, "ALLNAME", "ar15SearchForm", reqStateLst);
        } else {
            jsonComboForm("reqState", null, "ALLNAME", "ar15SearchForm", reqStateLst);
        }
    }

    function initGrid(codeList) {

        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        initReqGird(reqGridId, codeList);
        initSmpGirdChk(smpGridId, codeList);
        initItmGird(itmGridId, codeList, "ar15");
        var hideCol = ["fileId"];

        AUIGrid.hideColumnByDataField(reqGridId, hideCol);
        AUIGrid.hideColumnByDataField(smpGridId, hideCol);
        AUIGrid.hideColumnByDataField(itmGridId, hideCol);

        var showCol = ["reqNo", "reqTitle", "reqJdg"];
        AUIGrid.showColumnByDataField(reqGridId, showCol);

        AUIGrid.showColumnByDataField(reqGridId, ["reqJdg", "apprId"]);

        //의뢰정보 선택
        AUIGrid.bind(reqGridId, "cellClick", function (event) {

            var items = event.item; // 선택 아이템들
            if ((items.length <= 0) || (items.length > 1)) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputSmp.lims", smpGridId, {reqNo: items.reqNo});
            smpLayout(items.sampleInfoSe);
            AUIGrid.setGridData(itmGridId, []); // 시험항목 목록 초기화
        });

        //시료정보 선택
        AUIGrid.bind(smpGridId, "cellClick", function (event) {

            var items = event.item; // 선택 아이템들
            if ((items.length <= 0) || (items.length > 1)) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputItm.lims", itmGridId, {reqNo: items.reqNo, smpNo: items.smpNo});
            itmLayout(itmGridId, "05");
        });
        fn_Enter_Search("ar15SearchForm", "ar15MBtn01");
    }

    function initEvent() {
        dialogPop();
        var reqGridId = "#grid01_wrap";
        var itmGridId = "#grid03_wrap";

        var ad0202Pop = new LayerPop('popDiv', '/ad/ad0202P.lims');
        var ad0101Pop = new LayerPop('popDiv', '/ad/ad0101P.lims');
        //결재상신일자 확인팝업 추가 220411
        var ar1501Pop = new LayerPop('popDiv', '/ar/ar1501P.lims');
        //미생물
        $("#ar15MBtn13").click(function () {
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
        $("#ar15MBtn14").click(function () {
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0)
                alert('한 건의 의뢰를 선택해주세요.');
            else
                ad0202Pop.open($.param({reqNo: selectedItems[0].item.reqNo, itmCd: "NON", searchType: "AR"}));
        });
        //분석의견
        var repeatPop = new LayerPop('popDiv', '/ar/ar1201P.lims');
        $("#ar15MBtn15").click(function () {
            //분석의견
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            repeatPop.open({
                cmtSe: "4",
                reqNo: selectedItems[0].item.reqNo,
                apprNo: selectedItems[0].item.apprNo,
                apprId: selectedItems[0].item.apprId,
                apprSeq: selectedItems[0].item.apprSeq,
                apprDtlCount: selectedItems[0].item.apprDtlCount
            });
        });

        //의뢰조회
        $('#ar15MBtn01').click(function () {
            rstIntReqSearch();
        });

        //수치형기준보기
        $('#ar15MBtn02').click(function () {
            itmLayout(itmGridId, "01");
        });

        //선택형기준보기
        $('#ar15MBtn03').click(function () {
            itmLayout(itmGridId, "02");
        });

        //2/3군법기준보기
        $('#ar15MBtn04').click(function () {
            itmLayout(itmGridId, "03");
        });

        //서술형
        $('#ar15MBtn05').click(function () {
            itmLayout(itmGridId, "04");
        });

        // 의뢰복사
        $('#ar15MBtn06').click(function () {
            const selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            if (!confirm("의뢰를 복사하시겠습니까?")) {
                return;
            }
            const data = {reqNo: selectedItems[0].item.reqNo};
            const result = fnAjaxAction2("/ar15/reqCopy.lims", JSON.stringify(data), 'POST');
            if (result === 'success') {
                alert('의뢰가 복사 되었습니다.');
                $('#ar15SearchForm').find('#reqState').val('L09010');
                rstIntReqSearch();
            }
        });

        //의뢰정보
        $('#ar15MBtn07').click(function () {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var item = selectedItems[0].item;
            gfncShowWindow("/ar/ar0201P.lims?" + $.param(item), "의뢰정보", 1000, 480, "scrollbars=yes", null);
        });

        //결재회수
        $('#ar15MBtn17').click(function () {

            var selectedItems = AUIGrid.getSelectedItems(reqGridId);

            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            if (selectedItems[0].item.skillId == null) {
                alert('기책결재승인중만 회수가 가능합니다.');

                return;
            }
            if (!confirm("결재회수 하시겠습니까?"))
                return;

            var result = fnAjaxAction2("/ar15/skillApprReturn.lims", JSON.stringify({
                reqNo: selectedItems[0].item.reqNo,
                apprId: selectedItems[0].item.apprId
            }), 'POST');
            if (result.message == 'SUCESS') {
                alert('해당 의뢰건이 회수되었습니다.');
                rstIntReqSearch();

            }

        });

        //결재상신일자 확인
        $('#ar15MBtn18').click(function () {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);

            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }

            ar1501Pop.open($.param({reqNo: selectedItems[0].item.reqNo}));

        });

        //RD출력
        $("#ar01Btn13").click(function () {
            var chkLst = AUIGrid.getCheckedRowItems("#grid02_wrap");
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
                    var data = "?reqNo=" + chkItems[i].reqNo + "&smpNo=" + chkItems[i].smpNo + "&printCnt=1";
                    var pop = window.open("cm/rdArSmpView.lims" + data, "arSmpRd" + i, "width=" + width + ", height=" + height + ", toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
                }
            }
            AUIGrid.setAllCheckedRows("#grid02_wrap", false);
        });

        $("#ar15MBtn99").click(function () {
            AUIGrid.setProperty("#grid02_wrap", "exportURL", "export.lims");
            AUIGrid.exportToXlsx("#grid02_wrap", false, {});
        });
        $("#ar15MBtn98").click(function () {
            AUIGrid.setProperty("#grid01_wrap", "exportURL", "export.lims");
            AUIGrid.exportToXlsx("#grid01_wrap", false, {});
        });
        //시험분석 의뢰서 출력
        $('#ar15MBtn16').click(function () {
            var reqNo = "";
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 의뢰를 선택해주세요.');
            } else {
                reqNo = selectedItems[0].item.reqNo;
                rdArView(reqNo);
            }
        });


    }

    //RD출력 의뢰서
    function rdArView(reqNo) {
        var width = "100";
        var height = "100";
        var reqNo = reqNo;
        var data = "?reqNo=" + reqNo;
        var pop = window.open("cm/rdReqView.lims" + data, "arRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
    }

    //의뢰 조회
    function rstIntReqSearch() {
        var str = $('#ar15SearchForm').serializeFormJSON();
        fn_search_grid_data("/ar09/selectListInputReq.lims", "#grid01_wrap", str);
        AUIGrid.setGridData("#grid03_wrap", []); // 시험항목 목록 초기화
        AUIGrid.setGridData("#grid02_wrap", []); // 시료 목록 초기화
    }

    // 시료정보구분 동적 헤더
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

        var columnListWithCodeMap = new Map();
        const allChangeableColumn = ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop",
            "fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo", "mFarmFishNm", "aPrcplantNm", "aSlthuNm", "aIdntfcNo"];

        columnListWithCodeMap.set("L05001", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
        columnListWithCodeMap.set("L05002", ["fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnListWithCodeMap.set("L05003", ["mFarmFishNm"]);
        columnListWithCodeMap.set("L05004", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnListWithCodeMap.set("L05005", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
        columnListWithCodeMap.set("L05006", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFilePop"]);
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