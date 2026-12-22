<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div id="subWrap">

    <article class="subConStit">
        <h6>의뢰정보</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar03Btn01" class="tbBtn">기술책임자 승인</button>
            <button type="button" id="ar03Btn02" class="tbBtn">반려</button>
        </div>
    </article>

    <form id="ar03InfoForm" name="ar03InfoForm" onsubmit="return false;">
        <input type="hidden" id="reqNo" name="reqNo" value="<c:out value='${arReqVO.reqNo}'/>"/>
        <input type="hidden" id="reqState" name="reqState" value="<c:out value='${arReqVO.reqState}'/>"/>
        <input type="hidden" id="rceptDeptCd" name="rceptDeptCd" value="<c:out value='${arReqVO.rceptDeptCd}'/>"/>
        <input type="hidden" id="skilId" name="skilId" value="<c:out value='${arReqVO.skilId}'/>"/>
        <table class="tb02 mgT10 mgB20">
            <tr>
                <th class="wd12p">제목</th>
                <td colspan="3">
                    <c:out value='${arReqVO.reqTitle}'/>
                </td>
                <th class="wd12p">의뢰번호</th>
                <td>
                    <c:out value='${arReqVO.reqNo}'/>
                </td>
                <th class="wd12p">의뢰일자</th>
                <td>
                    <c:out value='${arReqVO.reqDt}'/>
                </td>
            </tr>
            <tr>
                <th class="wd10p">의뢰부서</th>
                <td colspan="2" class="wd12p">
                    <c:out value='${arReqVO.reqDeptNm}'/> <c:out value='${arReqVO.reqUserNm}'/>
                </td>
                <th>참조부서</th>
                <td colspan="4" class="wd12p">
				<span>
					<c:out value='${arReqVO.refDept1Nm}'/> <c:out value='${arReqVO.refUser1Nm}'/> &nbsp;&nbsp;&nbsp;
					<c:out value='${arReqVO.refDept2Nm}'/> <c:out value='${arReqVO.refUser2Nm}'/>
				</span>
                </td>
            </tr>
            <tr>
                <th class="wd12p">의뢰업체명</th>
                <td>
                    <c:out value='${arReqVO.entpNm}'/>
                </td>
                <th class="wd12p">담당자명</th>
                <td>
                    <c:out value='${arReqVO.entpChrg}'/>
                </td>
                <th class="wd12p">대표자명</th>
                <td>
                    <c:out value='${arReqVO.entpCeo}'/>
                </td>
                <th>영업허가/신고번호</th>
                <td>
                    <c:out value='${arReqVO.entpRegNo}'/>
                </td>

            </tr>
            <tr>
            </tr>
            <th class="wd12p">연락처</th>
            <td class="wd12p">
                <c:out value='${arReqVO.entpChrgTel}'/>
            </td>
            <th class="wd12p">업체전화번호</th>
            <td>
                <c:out value='${arReqVO.entpTel}'/>
            </td>
            <th class="wd12p">업체FAX</th>
            <td>
                <c:out value='${arReqVO.entpFax}'/>
            </td>
            <th class="wd12p">업체소재지</th>
            <td>
                <c:out value='${arReqVO.entpAddr}'/>
            </td>
        </table>

        <article class="subConStit">
            <h6>의뢰 내용</h6>
        </article>

        <table class="tb02 mgT10 mgB20">
            <tr>
                <th class="wd10p">의뢰구분</th>
                <td class="wd18p">
                    <c:out value='${arReqVO.reqSe1Nm}'/>
                    <c:out value='${arReqVO.reqSe2Nm}'/>
                    <c:out value='${arReqVO.reqSe3Nm}'/>
                </td>
                <th class="wd10p">클레임</th>
                <td class="wd12p">
                    <c:out value='${arReqVO.complainNm}'/>
                </td>
                <th class="wd10p">재검</th>
                <td class="wd12p">
                    <c:out value='${arReqVO.reReqNm}'/>
                </td>
                <th class="wd12p">성적서양식</th>
                <td>
                    <c:out value='${arReqVO.reportSeNm}'/>
                </td>
            </tr>
            <tr>
                <th>온도</th>
                <td>
                    <c:out value='${arReqVO.tprt}'/> ℃
                </td>
                <th>운반상태</th>
                <td>
                    <c:out value='${arReqVO.trsptStateNm}'/>
                </td>
                <th>시료 도착일</th>
                <td>
                    <c:out value='${arReqVO.sampleArivDt}'/>
                </td>
                <th>처리기한</th>
                <td>
                    <c:out value='${arReqVO.deadlineDt}'/>
                </td>
            </tr>
            <tr>
                <th>시험항목</th>
                <td>
                    <label id="itmCnt">
                        <c:if test="${arReqVO.itmCnt > 0}"> <c:out value='${arReqVO.itmCnt}'/> 항목</c:if>
                    </label>
                </td>
                <th>시료갯수</th>
                <td>
                    <input type="hidden" id="smpCnt" name="smpCnt" value="<c:out value='${arReqVO.smpCnt}'/>">
                    <c:if test="${arReqVO.smpCnt > 0}"> <c:out value='${arReqVO.smpCnt}'/> 개</c:if>
                </td>
                <th>합계금액</th>
                <td>
                    <c:out value='${arReqVO.reqFee}'/> 원
                </td>
                <th>수수료 납입</th>
                <td>
                    <c:out value='${arReqVO.reqFeeSeNm}'/>
                </td>
            </tr>

            <tr>
                <th>품질책임자</th>
                <td colspan="3">
                    <label><c:out value='${arReqVO.qultNm}'/></label>
                </td>
                <th>점 담당</th>
                <td>
                    <label><c:out value='${arReqVO.brofcNm}'/></label>
                </td>
                <th>접수자</th>
                <td>
                    <label><c:out value='${arReqVO.rceptUserNm}'/></label>
                </td>
            </tr>

            <c:forEach var="labDept" items="${arReqVO.labLst}" varStatus="status">
                <c:if test="${!empty labDept.labState}">
                    <tr>
                        <th>접수부서</th>
                        <td>
                            <input type="hidden" id="recptDept${status.index}" name="recptDept"
                                   value="<c:out value='${labDept.labDeptCd}'/>"/>
                            <label><c:out value='${labDept.labDeptNm}'/></label>
                        </td>
                        <th>기술책임자</th>
                        <td>
                            <c:out value='${labDept.skilNm}'/>
                        </td>
                        <th>진행상황</th>
                        <td>
                            <c:out value='${labDept.labStateNm}'/>
                        </td>
                        <th>확인일시</th>
                        <td>
                            <c:out value='${labDept.skilCnfmDate}'/>
                        </td>
                    </tr>
                </c:if>
            </c:forEach>
            <tr>
                <th>특이사항</th>
                <td colspan="8">
                    <textarea id="spclCmt" name="spclCmt"><c:out value='${arReqVO.spclCmt}'/></textarea>
                </td>
            </tr>
            <tr>
                <th>첨부파일</th>
                <td colspan="8">
                    <div id="fileManageDiv"></div>
                </td>
            </tr>
        </table>

    </form>

    <article class="subConStit">
        <h6>시료정보</h6>
    </article>

    <div id="grid_wrap" class="gridResize"></div>

    <article class="subConStit">
        <h6>시험항목</h6>
    </article>

    <div id="grid2_wrap" class="gridResize"></div>
    <div id="popDiv"></div>
</div>

<script type="text/javascript" src="<c:url value='/js/ar/rstInput.js'/>"></script>
<script type="text/javascript">
    $(document).ready(function () {
        var data = {
            "list": [{"preCode": "L25"}, {"preCode": "L26"},
                {"preCode": "L27"}, {"preCode": "L28"}, {"preCode": "L29"}, {"preCode": "L37"}
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');
        initGrid(codeList);
        smpLayout('${arReqVO.sampleInfoSe}');
        initEvent();
        var reqNo = '${arReqVO.reqNo}';
        if (!fnIsEmpty(reqNo)) {
            fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo: reqNo});
            // 시험항목 목록 초기화
            AUIGrid.setGridData("#grid2_wrap", null);
        }
        initFile("fileManageDiv", '${arReqVO.fileId}');
    });

    function initGrid(codeList) {
        var smpGridId = "#grid_wrap";
        var itmGridId = "#grid2_wrap";

        var jdgFomLst = getCodeList(codeList, "L25"); //결과유형
        var mimmSeLst = getCodeList(codeList, "L26"); //하한구분
        var mxmmSeLst = getCodeList(codeList, "L27"); //상한구분
        var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
        var unitLst = getCodeList(codeList, "L29"); //단위
        var smpUnitList = getCodeList(codeList, "L37"); //시료단위
        var iconSearch = "../../../img/search.png";
        //연구소부서
        var keyValueLst = [];
        $("#ar03InfoForm").find("input[name=recptDept]").each(function (idx) {
            keyValueLst.push({code: $(this).val(), codeName: $(this).next('label').text()});
        });

        var columnLayout2 = [
            {dataField: "reqNo", headerText: "의뢰번호", visible: false, editable: false},
            {dataField: "smpNo", headerText: "시료번호", visible: false, editable: false},
            {dataField: "itmSeq", headerText: "시험항목순번", visible: false, editable: false, dataType: "numeric"},
            {dataField: "repsItmCd", headerText: "대표시험항목코드", visible: false},
            {dataField: "repsItmNm", headerText: "항목명", editable: false, style: "tbLft"}, //대표시험항목명
            {dataField: "dtlItmYn", headerText: "상세시험험항목YN_N없음", visible: false},
            {dataField: "itmCd", headerText: "시험항목코드", visible: false},
            {dataField: "itmNm", headerText: "세부항목", editable: false, style: "tbLft"}, //시험항목명
            {dataField: "piamKorNm", headerText: "단서조항", editable: false, style: "tbLft"}, //단서조항명
            {dataField: "specVal", headerText: "기준값"}, //기준규격
            {
                dataField: "unitCd", headerText: "단위",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(unitLst, value);
                }
            },
            {
                dataField: "labCd", headerText: "시험분야",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(keyValueLst, value);
                }
            },
            {dataField: "rstId", headerText: "분석담당자ID", visible: false},
            {dataField: "rstNm", headerText: "담당자", editable: false, style: "tbLft"}, //담당자
            {dataField: "sorc", headerText: "출처", editable: false}, //출처
            {
                dataField: "jdgFomCd", headerText: "결과유형",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(jdgFomLst, value);
                }
            }, //판정형식L25

            {dataField: "valdManli", headerText: "유효자리", dataType: "numeric"},
            {dataField: "mimmVal", headerText: "기준하한", dataType: "numeric"}, //하한값
            {
                dataField: "mimmSe", headerText: "하한구분",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(mimmSeLst, value);
                }
            }, //하한구분L26
            {dataField: "mxmmVal", headerText: "기준상한", dataType: "numeric"}, //상한값
            {
                dataField: "mxmmSe", headerText: "상한구분",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(mxmmSeLst, value);
                }
            }, //상한구분L27
            {
                dataField: "choicFit", headerText: "기준적합값",
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(choicLst, value);
                }
            }, //선택형적합L28
            {
                dataField: "choicImpropt", headerText: "기준부적합", width: 100,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    return gridComboLabel(choicLst, value);
                }
            }, //선택형부적합L28
            {dataField: "mcrn2n", headerText: "n(검사시료수)", dataType: "numeric"},
            {dataField: "mcrn2m", headerText: "m(허용기준)"},
            {dataField: "mcrn2c", headerText: "c(최대허용시료수)", dataType: "numeric"},
            {dataField: "mcrn3m", headerText: "M(최대허용한계치)", dataType: "numeric"},
            {
                dataField: "fileId", headerText: "첨부", editable: false, width: 60,
                labelFunction: fileLabel,
                renderer: {
                    type: "IconRenderer",
                    iconWidth: 15, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                    iconHeight: 15,
                    iconPosition: "aisleRight",
                    iconTableRef: { // icon 값 참조할 테이블 레퍼런스
                        "default": "../../../img/add_file.png" // default
                    },
                    onclick: function (rowIndex, columnIndex, value, item) {
                        if (fnIsEmpty(item.itmSeq)) {
                            alert('해당 항목이 저장된 이후에 파일을 첨부해주세요.');
                        } else {
                            filePop({fileId: value, fileSe: "AR01", objId: itmGridId, editYn: "N"});
                        }
                    }
                }
            },
            {dataField: "itmFee", headerText: "수수료", dataType: "numeric"}
        ];

        const columnLayout = getSmpGridcolumnLayout(codeList);
        AUIGrid.create("#grid_wrap", columnLayout, { //시료 그리드
            selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
            triggerSelectionChangeOnCell: true,
            editable: false, //수정여부
            showRowCheckColumn: false,// 체크박스 표시 설정
            rowNumHeaderText: "번호",
            noDataMessage: "등록된 시료가 없습니다.",
            height: gridHeight("grid_wrap")
        });

        AUIGrid.create("#grid2_wrap", columnLayout2, { //항목 그리드
            selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
            //enableSorting:false, //정렬 가능 여부
            height: gridHeight("grid_wrap"),
            noDataMessage: "등록된 시험항목이 없습니다."
        });

        AUIGrid.setInfoMessage("#grid2_wrap", "<div class='info-message'>시료를 선택하세요.</div>");

        var oldSelectedItemInfo = null;
        var isSeletionForceFlag = false;

        //시료 선택 변경
        AUIGrid.bind("#grid_wrap", "selectionChange", function (event) {
            var selectedItems = event.selectedItems;
            if (selectedItems.length <= 0) return;
            if (selectedItems.length > 1) return;

            var first = selectedItems[0];
            var itmGrid = getAddEditItemList("#grid2_wrap");

            if (!fnIsEmpty(first.item.reqNo)) {
                var skilId = '${arReqVO.skilId}';
                fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap",
                    {reqNo: first.item.reqNo, smpNo: first.item.smpNo, skilId: skilId});
            }

        });


    }

    function initEvent() {
        //확인
        $('#ar03Btn01').click(function () {
            saveReqLabSkilCheck();
        });
        $('#ar03Btn02').click(function () {
            saveReqLabSkilDel();
            //saveReqLabSkilCheck();
        });

    }

    //기술책임자 확인
    function saveReqLabSkilDel() {
        var data = $("#ar03InfoForm").serializeFormJSON();
        var reuslt = fnAjaxAction2("/ar03/saveReqLabSkilDel.lims", JSON.stringify(data), 'POST');
        if (reuslt.exception) {
            alert('취소에 실패했습니다.');
        } else {

            alert('취소 되었습니다.');
            $('#subTab_sub1').removeClass("active");
            $('#subTab_sub2').removeClass("active");
            $('#subTab_menu1').click();
            //audit
            fnAuditTrail("", "", "", JSON.stringify(data), "의뢰접수결재(기술)>기술책임자취소", "");
        }

    }

    //기술책임자 확인
    function saveReqLabSkilCheck() {
        var data = $("#ar03InfoForm").serializeFormJSON();
        var reuslt = fnAjaxAction2("/ar03/saveReqLabSkilCheck.lims", JSON.stringify(data), 'POST');
        if (reuslt.exception) {
            alert('저장에 실패했습니다.');
        } else {
            if (reuslt.reqState == 'L09030') {
                alert('품질 책임자에게 항목 승인 요청되었습니다.');
                $('#subTab_sub1').removeClass("active");
                $('#subTab_sub2').removeClass("active");
                $('#subTab_menu1').click();
                //audit
                fnAuditTrail("", "", "", JSON.stringify(data), "의뢰접수결재(기술)>기술책임자확인", "");
            } else {
                alert('항목 승인 요청하였습니다.');
                var data = $("#ar03InfoForm").serializeFormJSON();
                fnViewPage("/ar/ar0301I.lims", "subTab_sub2", data);
            }
        }

    }

    //시험항목 저장
    function itmSave(reqNo, smpNo, afterSmpNo) {
        var itmGrid = AUIGrid.getGridData("#grid2_wrap");
        if (fnIsEmpty(reqNo)) {
            alert('의뢰정보가 저장되지 않았습니다.');
        } else if (fnIsEmpty(smpNo)) {
            alert('시료가 저장되지 않았습니다.');
        } else if (itmGrid == 0) {
            alert('저장할 시험항목이 없습니다.');
        } else {
            var result = fnAjaxAction2("/ar01/saveArItm.lims", JSON.stringify({
                reqNo: reqNo,
                smpNo: smpNo,
                itmLst: itmGrid
            }), 'POST');
            var reqFeeType = $('#ar03InfoForm').find('input[name=reqFeeType]:checked').val();
            if (reqFeeType == '2') {
                $('#ar03InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee)) ? 0 : result.reqFee);
            }

            fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap", {reqNo: reqNo, smpNo: afterSmpNo}); // 시료정보 재조회
        }
    }

    //그리드 첨부파일 팝업
    function filePop(param) {
        var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');
        filePop.open($.param(param));
    }

    function initFile(divId, fileId) {
        var json = fnAjaxAction("/selectFileList.lims", {fileId: fileId});
        var html = "";
        if (json != null && json.length > 0) {
            for (var idx in json) {
                var fileIdx = Number(idx) + 1;
                html += "<a href='/downLoadFile.lims?fileId=" + json[idx].fileId + "&fileSeq=" + json[idx].fileSeq + "' download>";
                html += fileIdx + ". " + json[idx].fileNm + "<br>";
                html += "</a>";
            }
            $('#' + divId).html(html);
        }

    }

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
        console.log("smpVal", smpVal);
        const gridId = "#grid_wrap";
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

        determinColumnNameMatcheCommonCode(gridId, smpVal, changeableTargetColumnName, columnNameAccordingToCodeMap);

        const columnListWithCodeMap = new Map();
        const allChangeableColumn = ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId", "fFarmPlantNm", "fMkerNm",
            "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo", "mFarmFishNm", "aPrcplantNm", "aSlthuNm", "aIdntfcNo"];

        columnListWithCodeMap.set("L05001", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
        columnListWithCodeMap.set("L05002", ["fFarmPlantNm", "fMkerNm", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnListWithCodeMap.set("L05003", ["mFarmFishNm"]);
        columnListWithCodeMap.set("L05004", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnListWithCodeMap.set("L05005", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
        columnListWithCodeMap.set("L05006", ["prdlstNm", "pBrandMstNm", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
        columnListWithCodeMap.set("L05007", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);
        columnListWithCodeMap.set("L05008", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
        columnListWithCodeMap.set("L05009", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);

        AUIGrid.hideColumnByDataField(gridId, allChangeableColumn);
        AUIGrid.showColumnByDataField(gridId, columnListWithCodeMap.get(smpVal));
    }

    function determinColumnNameMatcheCommonCode(girdId, smpVal, targetColumnName, targetMap) {
        // targetColumnName 인덱스 찾고
        const targetColumnIndex = AUIGrid.getColumnIndexByDataField(girdId, targetColumnName);
        // 해당하는 인덱스에 컬럼 이름 변경
        AUIGrid.setColumnProp(girdId, targetColumnIndex, {headerText: targetMap.get(smpVal)});
    }

</script>
