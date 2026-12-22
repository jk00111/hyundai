<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script type="text/javascript" src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>

<!--
TODO 2. WIS 코드 팝업
-->
<div id="subWrap">

    <article class="subConStit">
        <h6>의뢰 정보</h6>
        <div class="tbBtnBox">
            <!--<button type="button"  id="ar01Btn20" class="tbBtn">신규의뢰</button>-->
            <button type="button" id="ar01Btn01" class="tbBtn">의뢰저장</button>
            <!-- <button type="button"  id="ar01Btn02" class="tbBtn">의뢰배정</button> -->
            <!--<button type="button"  id="ar01Btn12" class="tbBtn">의뢰취소</button>-->
        </div>
    </article>

    <form id="hiddenForm" name="hiddenForm" onsubmit="return false;">
        <input type="hidden" id="reqSe1" name="reqSe1" value="${arReqVO.reqSe1}">
        <input type="hidden" id="reqSe2" name="reqSe2" value="${arReqVO.reqSe2}">
        <input type="hidden" id="reqSe3" name="reqSe3" value="${arReqVO.reqSe3}">
        <input type="hidden" id="reportSe" name="reportSe" value="${arReqVO.reportSe}">
        <input type="hidden" id="trsptState" name="trsptState" value="${arReqVO.trsptState}">
        <input type="hidden" id="reqFeeSe" name="reqFeeSe" value="${arReqVO.reqFeeSe}">
        <input type="hidden" id="sampleInfoSe" name="sampleInfoSe" value="${arReqVO.sampleInfoSe}">
        <input type="hidden" id="reqBrofc" name="reqBrofc" value="${arReqVO.reqBrofc}">
        <input type="hidden" id="smpDsusSe" name="smpDsusSe" value="${arReqVO.smpDsusSe}">
    </form>

    <form id="ar01InfoForm" name="ar01InfoForm" onsubmit="return false;">
        <input type="hidden" id="fileId" name="fileId" value="${arReqVO.fileId}">
        <input type="hidden" id="fileSe" name="fileSe" value="AR01">
        <input type="hidden" id="reqState" name="reqState" value="<c:out value='${arReqVO.reqState}'/>"/>
        <input type="hidden" id="reqFeePay" name="reqFeePay" value="<c:out value='${arReqVO.reqFeePay}'/>"/>


        <table class="tb02 mgT10 mgB20">
            <tr>
                <th class="wd10p ensTh">제목</th>
                <td colspan="7">
                    <input type="text" id="reqTitle" name="reqTitle" class="wd100p inputCheck"
                           value="<c:out value='${arReqVO.reqTitle}'/>" class="wd50p">
                </td>

            </tr>
            <tr>
                <th class="ensTh">의뢰일자</th>
                <td>
                    <!-- <div class="dateBox dateBox1">
					<input type="text" id="reqDt"  name="reqDt" class="inputCheck" value="<c:out value='${arReqVO.reqDt}'/>"  >
					</div>-->

                    <input type="text" id="reqDt" name="reqDt" value="<c:out value='${arReqVO.reqDt}'/>"
                           readonly="readonly">
                </td>
                <th class="wd10p">의뢰번호</th>
                <td>
                    <input type="text" id="reqNo" name="reqNo" value="<c:out value='${arReqVO.reqNo}'/>"
                           readonly="readonly">
                </td>
                <th class="wd10p">의뢰점</th>
                <td>
                    <select id="reqBrofc" name="reqBrofc" class="wd120"></select>
                </td>

            </tr>
            <tr>
                <th class="wd13p ensTh">의뢰부서</th>
                <td>
                    <input type="hidden" id="sessionId" name="sessionId" value="${session.userId}"/>
                    <input type="hidden" id="reqDeptCd" name="reqDeptCd" value="<c:out value='${arReqVO.reqDeptCd}'/>"/>
                    <input type="hidden" id="reqUserId" name="reqUserId" value="<c:out value='${arReqVO.reqUserId}'/>"/>
                    <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd60p inputCheck"
                           value="<c:out value='${arReqVO.reqDeptNm}${arReqVO.reqUserNm}'/>" disabled="disabled"/>
                    <button type="button" id="ar01Frm09" class="tbBtn">찾기</button>
                </td>
                <th>참조부서 1</th>
                <td>
                    <input type="hidden" id="refDept1Cd" name="refDept1Cd"
                           value="<c:out value='${arReqVO.refDept1Cd}'/>"/>
                    <input type="hidden" id="refUser1Id" name="refUser1Id"
                           value="<c:out value='${arReqVO.refUser1Id}'/>"/>
                    <input type="text" id="refDept1Nm" name="refDept1Nm" class="wd100p"
                           value="<c:out value='${arReqVO.refDept1Nm}${arReqVO.refUser1Nm}'/>" disabled="disabled">
                </td>
                <th>참조부서 2</th>
                <td>
                    <input type="hidden" id="refDept2Cd" name="refDept2Cd"
                           value="<c:out value='${arReqVO.refDept2Cd}'/>"/>
                    <input type="hidden" id="refUser2Id" name="refUser2Id"
                           value="<c:out value='${arReqVO.refUser2Id}'/>"/>
                    <input type="text" id="refDept2Nm" name="refDept2Nm" class="wd100p"
                           value="<c:out value='${arReqVO.refDept2Nm}${arReqVO.refUser2Nm}'/>" disabled="disabled">
                </td>
            </tr>
            <tr>
                <th class="thAccordion">의뢰업체명</th>
                <td colspan="5">
                    <input type="text" id="entpNm" name="entpNm" class="wd90p"
                           value="<c:out value='${arReqVO.entpNm}'/>">
                    <button type="button" id="ar01Frm03" class="tbBtn">찾기</button>
                </td>
            </tr>
            <tr>
                <th>업체소재지</th>
                <td colspan="5">
                    <input type="text" id="entpAddr" name="entpAddr" class="wd100p"
                           value="<c:out value='${arReqVO.entpAddr}'/>">
                </td>
            </tr>
            <tr>
                <th>담당자명</th>
                <td>
                    <input type="text" id="entpChrg" name="entpChrg" class="wd100p"
                           value="<c:out value='${arReqVO.entpChrg}'/>">
                </td>

                <th class="wd10p">대표자명</th>
                <td>
                    <input type="text" id="entpCeo" name="entpCeo" class="wd100p"
                           value="<c:out value='${arReqVO.entpCeo}'/>">
                </td>
                <th>영업허가/신고번호</th>
                <td>
                    <input type="text" id="entpRegNo" name="entpRegNo" class="wd100p"
                           value="<c:out value='${arReqVO.entpRegNo}'/>">
                </td>
            </tr>
            <tr>
                <th>연락처</th>
                <td>
                    <input type="text" id="entpChrgTel" name="entpChrgTel" class="wd100p"
                           value="<c:out value='${arReqVO.entpChrgTel}'/>">
                </td>
                <th class="wd10p">업체FAX</th>
                <td>
                    <input type="text" id="entpFax" name="entpFax" class="wd100p"
                           value="<c:out value='${arReqVO.entpFax}'/>">
                </td>
                <th>업체전화번호</th>
                <td>
                    <input type="text" id="entpTel" name="entpTel" class="wd100p"
                           value="<c:out value='${arReqVO.entpTel}'/>">
                </td>

            </tr>
        </table>

        <article class="subConStit">
            <h6>의뢰 내용</h6>
        </article>

        <table class="tb02 mgT10 mgB20">
            <tr>
                <th class="wd10p">의뢰구분</th>
                <td colspan="5">
                    <select id="reqSe1" name="reqSe1" class="wd30p"></select>
                    <select id="reqSe2" name="reqSe2" class="wd30p"></select>
                    <select id="reqSe3" name="reqSe3" class="wd30p"></select>
                </td>


            </tr>
            <tr id="complain">
                <th>클레임</th>
                <td colspan="5">
                    <input type="hidden" id="complainIdx" name="complainIdx"
                           value="<c:out value='${arReqVO.complainIdx}'/>">
                    <input type="text" id="complainNm" name="complainNm" value="<c:out value='${arReqVO.complainNm}'/>"
                           disabled="disabled">
                    <button type="button" id="ar01Frm04" name="ar01Frm04" class="tbBtn">찾기</button>
                </td>
            </tr>
            <tr id="tkawy">
                <th>대외기관</th>
                <td colspan="5">
                    <input type="hidden" id="tkawyIdx" name="tkawyIdx">
                    <input type="text" id="tkawyNm" name="tkawyNm" value="<c:out value='${arReqVO.tkawyNm}'/>"
                           disabled="disabled">
                    <button type="button" id="ar01Frm08" name="ar01Frm08" class="tbBtn">찾기</button>
                </td>
            </tr>
            <tr>
                <th class="wd8p"><input type="checkbox" id="reReqChk" name="reReqChk" <c:if
                        test="${arReqVO.reReqIdx != '' && arReqVO.reReqIdx != null}"> checked="checked"</c:if>> 재검
                </th>
                <td>
                    <input type="hidden" id="reReqIdx" name="reReqIdx" value="<c:out value='${arReqVO.reReqIdx}'/>">
                    <input type="text" id="reReqNm" name="reReqNm" value="<c:out value='${arReqVO.reReqNm}'/>"
                           disabled="disabled" class="wd75p">
                    <button type="button" id="ar01Frm05" class="tbBtn">찾기</button>
                </td>
                <th>온도</th>
                <td>
                    <input type="text" id="tprt" name="tprt" value="<c:out value='${arReqVO.tprt}'/>" class="wd90p">℃
                </td>
                <th class="wd11p">운반상태</th>
                <td>
                    <select id="trsptState" name="trsptState" class="wd100p"></select>
                </td>

            </tr>
            <tr>
                <th>수수료</th>
                <td class="wd30p">
                    <input type="radio" id="reqFeeType1" name="reqFeeType" value="1"> 직접입력
                    <input type="radio" id="reqFeeType2" name="reqFeeType" value="2"> 항목수수료
                    <input type="radio" id="reqFeeType3" name="reqFeeType" value="3"> 견적수수료
                </td>
                <th>시료 도착일</th>
                <td>
                    <div class="dateBox dateBox1"><input type="text" id="sampleArivDt" name="sampleArivDt"
                                                         value="<c:out value='${arReqVO.sampleArivDt}'/>">
                </td>
                <th>견적서</th>
                <td>
                    <input type="text" id="estNm" name="estNm" class="wd60p"
                           value="<c:out value='${arReqVO.reqTitle}'/>" disabled="disabled">
                    <input type="hidden" id="estIdx" name="estIdx">
                    <button type="button" id="ar01Frm07" class="tbBtn">찾기</button>
                </td>
            </tr>
            <tr>
                <th>합계금액</th>
                <td>
                    <input type="text" id="reqFee" name="reqFee" value="<c:out value='${arReqVO.reqFee}'/>"
                           disabled="disabled" class="wd90p"> 원
                </td>
                <th>수수료 구분</th>
                <td>
                    <select id="reqFeeSe" name="reqFeeSe" class="wd100p"></select>
                </td>

                <th>처리기한</th>
                <td>
                    <div class="dateBox dateBox1"><input type="text" id="deadlineDt" name="deadlineDt"
                                                         value="<c:out value='${arReqVO.deadlineDt}'/>">
                </td>

            </tr>
            <tr>
                <th class="wd12p">점 담당</th>
                <td>
                    <input type="hidden" id="brofcId" name="brofcId" value="<c:out value='${arReqVO.brofcId}'/>">
                    <input type="text" id="brofcNm" name="brofcNm" value="<c:out value='${arReqVO.brofcNm}'/>"
                           disabled="disabled" class="wd75p">
                    <button type="button" id="ar01Frm06" class="tbBtn">찾기</button>
                </td>
                <th class="wd11p">성적서양식</th>
                <td colspan="2">
                    <select id="reportSe" name="reportSe"></select>
                </td>

            </tr>
            <tr>
                <th>특이사항</th>
                <td colspan="3">
                    <textarea id="spclCmt" name="spclCmt" style="min-height:50px;"><c:out
                            value='${arReqVO.spclCmt}'/></textarea>
                </td>
                <th>시료반환</th>
                <td>
                    <select id="smpDsusSe" name="smpDsusSe"></select>
                </td>
            </tr>
            <tr>
                <th>실험환경</th>
                <td colspan="9">
                    <textarea id="envrnt" name="envrnt" style="min-height:50px;"><c:out
                            value='${arReqVO.envrnt}'/></textarea>
                </td>
            </tr>
            <tr>
                <th>첨부파일</th>
                <td colspan="9">
                    <div id="fileManageDiv">
                        <div id="fileuploader">파일추가</div>
                        <div id="fileuploaderOutput"></div>

                    </div>
                </td>
            </tr>
        </table>

        <article class="subConStit">
            <h6>시료정보</h6>
            <select class="mgL5 wd120" id="sampleInfoSe" name="sampleInfoSe"></select>
        </article>
    </form>

    <div id="grid2_wrap" class="gridResize"></div>

    <div id="popDiv"></div>
</div>


<script type="text/javascript">
    $(document).ready(function () {


        var fileObj = initFile();
        var reqDt = $('#ar01InfoForm').find('#reqDt').val();
        var deadlineDt = $('#ar01InfoForm').find('#deadlineDt').val();
        var sampleArivDt = $('#ar01InfoForm').find('#sampleArivDt').val();
        var reqNo = $('#ar01InfoForm').find('#reqNo').val();

        if (fnIsEmpty(reqNo)) {
            $('#ar01Btn12').hide();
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
                {"preCode": "L36"}, , {"preCode": "L37"}
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initGrid(codeList);
        initCombo(codeList);
        initEvent(fileObj);

        if (!fnIsEmpty(reqNo)) {
            fn_search_grid_data("/ar01/selectListSmp.lims", "#grid2_wrap", {reqNo: reqNo});

        }


    });


    function initGrid(codeList) {

        var smpGridId = "#grid2_wrap";

        var jdgFomLst = getCodeList(codeList, "L25"); //결과유형
        var mimmSeLst = getCodeList(codeList, "L26"); //하한구분
        var mxmmSeLst = getCodeList(codeList, "L27"); //상한구분
        var choicLst = getCodeList(codeList, "L28"); //적합/부적합구분
        var unitLst = getCodeList(codeList, "L29"); //단위
        var smpUnitList = getCodeList(codeList, "L37"); //시료단위
        //그리드사용 팝업 객체
        var prdlstCdPop = new LayerPop('bigPopDiv', '/cm/cm1202P.lims'); //자사 유형 팝업
        var brandPop = new LayerPop('popDiv', '/cm/cm0701P.lims'); //브랜드 팝업
        var plantPop = new LayerPop('popDiv', '/cm/cm0801P.lims'); //농장 팝업
        var fishPop = new LayerPop('popDiv', '/cm/cm2501P.lims'); //양식장 팝업
        var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims'); //첨부파일 팝업

        var preFuncValidation = function () {
            var state = $("#ar01InfoForm").find("#reqState").val();
            if (state == "L09090" || state == "L09091") {
                return false;
            }
            return true;
        }

        //자사 유형 펑션
        var prdlstCdPopFuc = function (rowIndex, columnIndex, value, item) {
            if (!preFuncValidation()) return false;
            prdlstCdPop.open();
        }
        //브랜드 펑션
        var brandPopFuc = function (rowIndex, columnIndex, value, item) {
            if (!preFuncValidation()) return false;
            brandPop.open();
        }
        //농장 펑션
        var plantPopFuc = function (rowIndex, columnIndex, value, item) {
            if (!preFuncValidation()) return false;
            plantPop.open();
        }
        //양식장 평션
        var fishPopFuc = function (rowIndex, columnIndex, value, item) {
            if (!preFuncValidation()) return false;
            fishPop.open();
        }
        //표시사항 첨부파일 펑션
        var labelFilePopFuc = function (rowIndex, columnIndex, value, item) {
            if (!preFuncValidation()) return false;
            if (fnIsEmpty(item.smpNo)) {
                alert('해당 시료가 저장된 이후에 파일을 첨부해주세요.');
            } else {
                filePop.open({fileId: value, fileSe: "LM01", objId: smpGridId, editYn: "Y"});
            }
        }

        checkBoxEditRenderer.checkableFunction = function (rowIndex, columnIndex, value, isChecked, item, dataField) {
            var state = $("#ar01InfoForm").find("#reqState").val();
            if (state == "L09090" || state == "L09091") {
                return false;
            }
            return true;
        }

        var columnLayout = [
            {dataField: "reqNo", headerText: "의뢰번호", visible: false, editable: false},
            {dataField: "smpNo", headerText: "시료번호", editable: false, width: 80},
            {dataField: "smpNm", headerText: "시료명", width: 150, style: "tbLft"},
            {dataField: "prdlstCd", headerText: "자사유형코드", visible: false},
            {dataField: "prdlstNm", headerText: '유형', editable: false}, //자사유형명
            {
                dataField: "prdlstImg",
                headerText: " ",
                headerStyle: 'search-icon-header-left',
                editable: false,
                width: 25,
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
            {dataField: "aSlthuNm", headerText: "도축장", visible: false},
            {dataField: "aPrcplantNm", headerText: "가공장", visible: false},
            {dataField: "mnfct", headerText: "제조원", width: 80},
            {dataField: "smpEntpNm", headerText: "시료업체명", width: 80},
            {
                dataField: "packDt", headerText: "제조일", visible: false, width: 110,
                dataType: "date", formatString: "yyyy-mm-dd", editRenderer: calendarRenderer
            },//제조포장일
            {dataField: "shlifeDt", headerText: "유통기한", visible: false, width: 110},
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
                //renderer : searchIconRenderer
            }// , //WIS단품코드
            //       { dataField : "wisImg",  headerText : " ",  headerStyle:'search-icon-header-left', editable : false, width: 25,
            //       	renderer : searchIconRenderer
            //       }
        ];
        //시험분야
        var keyValueLst = [];
        $("#ar01InfoForm").find("input[name=recptDept]").each(function (idx) {
            keyValueLst.push({code: $(this).val(), codeName: $(this).next('label').text()});
        });

        AUIGrid.create(smpGridId, columnLayout, { //항목 그리드
            selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
            editable: true, //수정여부
            showRowCheckColumn: true,// 체크박스 표시 설정
            softRemoveRowMode: false,
            processValidData: true, // dataType 에 맞게 validData 기능 사용
            //enableSorting:false, //정렬 가능 여부
            height: gridHeight("grid2_wrap"),
            rowNumHeaderText: "번호",
            noDataMessage: "등록된 시험항목이 없습니다."
        });

        //날짜입력 유효성검사
        AUIGrid.bind(smpGridId, "cellEditBegin", function (event) {
            var state = $("#ar01InfoForm").find("#reqState").val();
            if (state == "L09090" || state == "L09091") {
                return false;
            }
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
            }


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
                //fnAuditTrail( "","","",JSON.stringify(data),"설정>의뢰정보수정","");
            }
        });

        //의뢰접수
        $('#ar01Btn02').click(function () {

            if (formValidationCheck("ar01InfoForm")) {
                return;
            }

            var data = getReqInfo();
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

    //시료정보구분 변경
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
        const girdId = "#grid2_wrap";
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

    function getReqInfo() {
        var data = $("#ar01InfoForm").serializeFormJSON();
        data.reqFee = $("#ar01InfoForm").find('#reqFee').val();  //disabled되어 있음
        data.reqState = 'L09010'; //진행상태(실험의뢰)

        data.smpLst = _(AUIGrid.getGridData("#grid2_wrap")).map(function (value) {
            delete value._$uid;
            return value;
        });
        data.smpCnt = data.smpLst.length;

        data.reqNo = $('#ar01InfoForm').find('#reqNo').val();

        return data;
    }

    function reqSave(num, data) {
        var reuslt = fnAjaxAction2("/sm13/saveArReq.lims", JSON.stringify(data), 'POST');
        var result = fnAjaxAction2("/ar01/saveArSmp.lims", JSON.stringify(data), 'POST');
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
                    $('#010200').click();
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

        //smpLayout("L05001");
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


    //브랜드 팝업 리턴
    function getReturnValueBrand(returnValue, submitAllYn) {
        var smpGridId = '#grid2_wrap';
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
        var smpGridId = '#grid2_wrap';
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
        var smpGridId = '#grid2_wrap';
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
            case "#grid2_wrap": //시료 그리드
                data = {lmFileId: returnValue.fileId};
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

    //시료 그리드 유형 팝업반영
    function popCm12Submit(returnVal, submitAllYn) {
        var smpGridId = '#grid2_wrap';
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
        var smpGridId = '#grid2_wrap';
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

</script>