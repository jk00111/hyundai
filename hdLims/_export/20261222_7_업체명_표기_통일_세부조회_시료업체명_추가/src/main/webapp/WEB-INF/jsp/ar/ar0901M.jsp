<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<body>
<div id="subWrap">
    <article class="subConStit">
        <h6>결과입력(시료별)</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar09MBtn03" class="tbBtn">조회</button>
            <button type="button" id="ar14MBtn01" class="tbBtn">성적서미리보기</button>
            <button type="button" id="ar09MBtn21" class="tbBtn">분석일지(미생물)</button>
            <button type="button" id="ar09MBtn22" class="tbBtn">분석일지</button>
            <button type="button" id="ar09MBtn01" class="tbBtn">의뢰정보</button>
            <button type="button" id="ar09MBtn80" class="tbBtn">분석의견</button>
            <button type="button" id="ar09MBtn11" class="tbBtn">분석취소</button>
            <button type="button" id="ar09MBtn09" class="tbBtn">최종결과 결재상신</button>
        </div>
    </article>

    <form id="ar09SearchForm" name="ar09SearchForm" onsubmit="return false;">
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
            <button type="button" id="ar09MBtn12" class="tbBtn">판정</button>
            <button type="button" id="ar09MBtn04" class="tbBtn">수치형기준보기</button>
            <button type="button" id="ar09MBtn05" class="tbBtn">선택형기준보기</button>
            <button type="button" id="ar09MBtn06" class="tbBtn">2/3군법기준보기</button>
            <button type="button" id="ar09MBtn07" class="tbBtn">서술형기준보기</button>
            <button type="button" id="ar09MBtn08" class="tbBtn">2/3군법결과입력</button>
            <button type="button" id="ar09MBtn10" class="tbBtn">저장</button>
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
                {"preCode": "L29"}, {"preCode": "L34"}, {"preCode": "L37"},
                {preCode: "L05"}
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid(codeList);
        initEvent(codeList);

        rstIntReqSearch();
    });

    function initSearch(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        $('#ar09SearchForm').find('#reqDtStr').val(fnGetToday(6, 0));
        $('#ar09SearchForm').find('#reqDtEnd').val(fnGetToday(0, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        var reqStateLst = _.filter(getCodeList(codeList, "L09"), (value) => {
            return value.code == 'L09050' || value.code == 'L09051';
        }); //의뢰진행상태

        reqStateLst.unshift({code: "ALL5051", codeName: "분석전체"}); //진행상태 전체 선택 추가

        jsonComboForm("reqSe1", "ALL", null, "ar09SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", null, "ar09SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", null, "ar09SearchForm", reqSe3Lst);
        jsonComboForm("reqState", "NON", null, "ar09SearchForm", reqStateLst);
    }

    function initGrid(codeList) {
        var reqGridId = "#grid01_wrap";
        var smpGridId = "#grid02_wrap";
        var itmGridId = "#grid03_wrap";
        initReqGird(reqGridId, codeList);
        initSmpGird(smpGridId, codeList);
        initItmGird(itmGridId, codeList, "ar09");

        //의뢰정보 선택
        AUIGrid.bind(reqGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            const {sampleInfoSe} = items;
            fn_search_grid_data("/ar09/selectListInputSmp.lims", smpGridId, {srcMenuCd: "030100", reqNo: items.reqNo});
            smpLayout(sampleInfoSe);

            AUIGrid.setGridData(itmGridId, []); // 시험항목 목록 초기화
        });

        //시료정보 선택
        AUIGrid.bind(smpGridId, "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            fn_search_grid_data("/ar09/selectListInputItm.lims", itmGridId, {
                srcMenuCd: "030100",
                reqNo: items.reqNo,
                smpNo: items.smpNo
            });
            itmLayout(itmGridId, "05");
        });
        fn_Enter_Search("ar09SearchForm", "ar09MBtn03");
    }

    function initEvent(codeList) {
        var reqGridId = "#grid01_wrap";
        var itmGridId = "#grid03_wrap";
        //판정
        $('#ar09MBtn12').click(() => {
            var gData = AUIGrid.getGridData("#grid03_wrap");
            var gDataRow = null;
            for (var i in gData) {
                gDataRow = gData[i];
                if (gDataRow.rstVal != null) {
                    var resultJdg = autoJdg(gDataRow);
                    var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
                    var markVal = markValChange(gDataRow, choicLst);
                    AUIGrid.updateRow("#grid03_wrap", {itmJdg: resultJdg, markVal: markVal}, i);
                }
            }
            //alert(JSON.stringify(selectedItems));
        });

        //조회
        $('#ar09MBtn03').click(() => {
            rstIntReqSearch();
        });

        //수치형기준보기
        $('#ar09MBtn04').click(() => {
            itmLayout(itmGridId, "01");
        });

        //선택형기준보기
        $('#ar09MBtn05').click(() => {
            itmLayout(itmGridId, "02");
        });

        //2/3군법기준보기
        $('#ar09MBtn06').click(() => {
            itmLayout(itmGridId, "03");
        });

        //서술형
        $('#ar09MBtn07').click(() => {
            itmLayout(itmGridId, "04");
        });

        var repeatPop2 = new LayerPop('popDiv', '/ar/ar0901P.lims');

        //2/3군법결과입력
        $('#ar09MBtn08').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(itmGridId);
            if (selectedItems.length !== 1) {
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
            //alert($.param(data));
            repeatPop2.open($.param(data));
        });

        //저장
        $('#ar09MBtn10').click(() => {
            saveRstInt();
        });

        //결과확인
        $('#ar09MBtn09').click(() => {
            rstIntStatePopOpen("1");
        });

        //반려
        $('#ar09MBtn11').click(() => {
            rstIntStatePopOpen("2");
        });

        //의뢰정보
        $('#ar09MBtn01').click(() => {
            var selectedItems = AUIGrid.getSelectedItems(reqGridId);
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            var item = selectedItems[0].item;
            gfncShowWindow("/ar/ar0201P.lims?" + $.param(item), "의뢰정보", 1000, 600, "scrollbars=yes", null);
        });

        //분석의견
        var repeatPop = new LayerPop('popDiv', '/ar/ar1201P.lims');
        $("#ar09MBtn80").click(() => {
            //분석의견
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length !== 1) {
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

        //성적서 발행
        $('#ar14MBtn01').click(() => {
            var reqNo = "";
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            reqNo = selectedItems[0].item.reqNo;
            rdArView(reqNo);
        });

        var ad0202Pop = new LayerPop('popDiv', '/ad/ad0202P.lims');
        var ad0101Pop = new LayerPop('popDiv', '/ad/ad0101P.lims');

        //미생물 확인
        $("#ar09MBtn21").click(() => {
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            ad0101Pop.open($.param({
                reqNo: selectedItems[0].item.reqNo,
                itmCd: "NON",
                veriDt: "1000-01-01",
                searchType: "AR"
            }));
        });
        //분석일지
        $("#ar09MBtn22").click(() => {
            var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
            if (selectedItems.length !== 1) {
                alert('한 건의 의뢰를 선택해주세요.');
                return;
            }
            ad0202Pop.open($.param({reqNo: selectedItems[0].item.reqNo, itmCd: "NON", searchType: "AR"}));
        });
    }

    function rdArView(reqNo) {
        var width = "100";
        var height = "100";
        var reqNo = reqNo;
        var data = "?reqNo=" + reqNo;
        var pop = window.open("cm/rdArView.lims" + data,
            "arRd",
            "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
    }

    //의뢰 조회
    function rstIntReqSearch() {
        var str = $('#ar09SearchForm').serializeFormJSON();
        str.srcMenuCd = '030100';
        fn_search_grid_data("/ar09/selectListInputReq.lims", "#grid01_wrap", str);
        AUIGrid.setGridData("#grid03_wrap", []); // 시험항목 목록 초기화
        AUIGrid.setGridData("#grid02_wrap", []); // 시료 목록 초기화
    }

    //결과입력진행상황 팝업오픈(num 1:확인,2:반려)
    function rstIntStatePopOpen(num) {
        var selectedItems = AUIGrid.getSelectedItems("#grid01_wrap");
        if (selectedItems.length !== 1) {
            alert('한 건의 의뢰를 선택해주세요.');
            return;
        }
        var rstIntStatePop = new LayerPop('popDiv', '/ar/ar0902P.lims');
        rstIntStatePop.open({
            reqNo: selectedItems[0].item.reqNo,
            popNum: num,
            brofcId: selectedItems[0].item.brofcId
        });
    }

    // 결과입력확인/반려 리턴
    function popRstStateReturn() {
        rstIntReqSearch();
    }

    // 결과입력 저장
    function saveRstInt() {
        var itmGridId = "#grid03_wrap";
        //결과확인시 전체 데이터 변경/ 저장시 수정데이터만 변경
        var itmGrid = AUIGrid.getGridData(itmGridId);

        if (AUIGrid.getEditedRowItems(itmGridId).length < 1) {
            alert('수정할 시험항목이 없습니다.');
            return;
        }

        var result = fnAjaxAction2("/ar09/updateRstInt.lims",
            JSON.stringify({
                reqNo: itmGrid[0].reqNo,
                smpNo: itmGrid[0].smpNo,
                brofcId: itmGrid[0].brofcId,
                rstCnfmYn: 'N',
                itmLst: itmGrid
            }), 'POST');

        if (result.message === 'SUCESS') {
            alert('저장되었습니다.');
            fn_search_grid_data("/ar09/selectListInputItm.lims", itmGridId, {
                srcMenuCd: "030100",
                reqNo: result.reqNo,
                smpNo: result.smpNo
            });

            //audit
            var editGrid = AUIGrid.getEditedRowColumnItems(itmGridId)

            fnAuditTrail("", "", "", JSON.stringify({
                reqNo: itmGrid[0].reqNo,
                smpNo: itmGrid[0].smpNo,
                brofcId: itmGrid[0].brofcId,
                rstCnfmYn: 'N',
                itmLst: editGrid
            }), "결과입력(시료별)>항목목록 저장", "");
            return;
        }
        alert('저장에 실패했습니다.');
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

    //팝업의 반복실험결과판정 리턴
    function popItmReptitSubmit(result) {
        var selectedItems = AUIGrid.getSelectedItems("#grid03_wrap");
        var data = selectedItems[0];
        AUIGrid.updateRow("#grid03_wrap", {
            rstVal: result.rstVal,
            itmJdg: result.itmJdg,
            markVal: result.markVal
        }, data.rowIndex);
    }

</script>