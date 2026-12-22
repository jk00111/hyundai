<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<script type="text/javascript">
    var fileObj;
    $(document).ready(() => {
        fnDatePickerImg("veriDt");
        fnDatePickerImg("cmplDt");

        var data = {"list": [{"preCode": "L20"}, {"preCode": "L21"}, {"preCode": "L22"}]};
        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        var dspsSeLst = getCodeList(codeList, "L20"); //분주기
        var cumdSeLst = getCodeList(codeList, "L21"); //배양기
        var clbhSeLst = getCodeList(codeList, "L22"); //클린벤치

        jsonComboForm("dsps1Se", '${rs05VO.dsps1Se}', null, "rs0103Pform", dspsSeLst);
        jsonComboForm("dsps2Se", '${rs05VO.dsps2Se}', null, "rs0103Pform", dspsSeLst);
        jsonComboForm("cumd1Se", '${rs05VO.cumd1Se}', null, "rs0103Pform", cumdSeLst);
        jsonComboForm("cumd2Se", '${rs05VO.cumd2Se}', null, "rs0103Pform", cumdSeLst);
        jsonComboForm("clbh1Se", '${rs05VO.clbh1Se}', null, "rs0103Pform", clbhSeLst);
        jsonComboForm("clbh2Se", '${rs05VO.clbh2Se}', null, "rs0103Pform", clbhSeLst);
        const skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe: "L30002"});
        jsonComboForm("skilId", '${rs05VO.skilId}', null, "rs0103Pform", skilIdLst);

        initGrid();
        initBtnEvent();

        initFile();

        //분석일지가 있으면 분석일지 조회 없으면 기본 배지정보 상세 조회
        if ("${rs05VO.strinDiarIdx}" != null && "${rs05VO.strinDiarIdx}" != "") {
            //상세보기 조회
            fn_search_grid_data("rs/selectRsStrinDiarDtl.lims", "#grid_rs0103P", {strinDiarIdx: "${rs05VO.strinDiarIdx}"});
        } else {
            //기본 배지제조 정보 조회
            var data = {};
            data.mdumCd = "${rs05VO.mdumCd}";
            data.mdumNm = "${rs05VO.mdumNm}";
            data.makeDt = "${rs05VO.makeDt}";
            data.mdumMakeIdx = "${rs05VO.mdumMakeIdx}";
            data.mdumImg = " ";

            AUIGrid.addRow("#grid_rs0103P", data, 'last');
        }

        $('#title').html('<span style="font-weight: bold;">${rs05VO.title}</span>');

        //상태가 완료일때 view 모드
        if ("${rs05VO.state}" != null && "${rs05VO.state}" == "L33002") {
            //detail view
            $('#popContent').dcViewMode({
                mode: 'view'
            });
        }
    });

    function initFile() {
        var fileOptions = fileUploadOpt("rs0103Pform", "fileId", "fileuploader");
        fileObj = $("#fileuploader").uploadFile(fileOptions);
    }

    function initGrid() {
        var fnSearchMdumMakeFuc = (rowIndex, columnIndex, value, item) => {
            fnSearchMdumMake(rowIndex, item.mdumMakeIdx);
        };

        var columnLayout = [{
            dataField: "strinDiarIdx",
            headerText: "배지분석일지IDX",
            visible: false
        }, {
            dataField: "diarSeq",
            headerText: "분석일지번호",
            visible: false
        }, {
            dataField: "analsDt",
            headerText: "분석일자",
            style: "tbLft",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "mdumMakeIdx",
            headerText: "배지제조IDX",
            visible: false,
            editable: false
        }, {
            dataField: "mdumCd",
            headerText: "배지코드",
            visible: false,
            editable: false
        }, {
            dataField: "mdumNm",
            headerText: "배지",
            editable: false,
            style: "tbLft"
        }, {
            dataField: "mdumImg",  //RS 배지제조 테이블 팝업에서 찾기 - 배지제조일, 배지, 배지코드, 배지제조idx
            headerText: " ",
            editable: false,
            width: "3%",
            renderer: searchIconRenderer(fnSearchMdumMakeFuc)
        }, {
            dataField: "makeDt",
            headerText: "배지제조일",
            editable: false
        }, {
            dataField: "etc",
            headerText: "비고",
            width: "40%",
            style: "tbLft"
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            editable: true,
            showStateColumn: true,
            rowNumHeaderText: "번호",
            noDataMessage: "배지 목록이 없습니다.",
            // 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
            // 즉, 바로 삭제함.
            softRemovePolicy: "exceptNew"
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid_rs0103P", columnLayout, auiGridProps);
        //날짜입력 유효성검사
        AUIGrid.bind("#grid_rs0103P", "cellEditEndBefore", (event) => {
            if (event.dataField == 'analsDt') {
                return calendarValidator(event);
            }
            return event.value;
        });
    }

    function fnSearchMdumMake(rowIndex, mdumMakeIdx) {
        dialogOpen("rs/rs0504P.lims", {rowIndex, mdumMakeIdx}, "popupWrap", 900, 450);
    }

    function initBtnEvent() {
        dialogPop();
        //행추가
        $('#rs0103Pbtn05').click(() => {
            var data = {};
            data.mdumMakeIdx = "";
            data.mdumCd = "";
            data.analsDt = "";
            data.mdumNm = "";
            data.mdumImg = " ";
            AUIGrid.addRow("#grid_rs0103P", data, "last");
        });

        //행삭제
        $('#rs0103Pbtn06').click(() => {
            AUIGrid.removeRow("#grid_rs0103P", "selectedIndex");
        });

        //저장
        $('#rs0103Pbtn01').click(() => {
            //승인이 되었는지 DB check
            if (!fnIsEmpty($.trim($('#rs0103Pform').find('#strinDiarIdx').val()))) {
                var saveType = fnAjaxAction("rs/cofmRs0103P.lims", {
                    strinDiarIdx: $.trim($('#rs0103Pform').find('#strinDiarIdx').val())
                });
                if (saveType) {
                    alert("승인이 완료되었습니다.\n수정할 수 없습니다.");
                    //detail view
                    $('#popContent').dcViewMode({
                        mode: 'view'
                    });
                    return;
                }
            }
            rs0103Psave(1);
        });

        //승인요청
        $('#rs0103Pbtn02').click(() => {
            if (!fnIsEmpty($.trim($('#rs0103Pform').find('#state').val()))) {
                alert("승인요청이 완료된 심사입니다.");
                return;
            }
            rs0103Psave(2);
        });

        $("#searchSkilIdList").click(() => {
            dialogOpen("rs/rs0104P.lims", {}, "popupWrap", 850, 600);
        });
    }

    function rs0103Psave(type) {
        if (formValidationCheck("rs0103Pform")) {
            return;
        }
        var chckCol = ["analsDt", "mdumNm", "mdumCd", "mdumMakeIdx"];
        if (gridValidationCheck("#grid_rs0103P", chckCol)) {
            return;
        }

        var msg = "저장하시겠습니까?";
        if (type == 2) {
            msg = "변경된 내용 자동 저장 후 기술책임자에게 승인요청됩니다.\n승인요청하시겠습니까?";
        }

        if (!confirm(msg)) {
            return;
        }

        fileObj.callBack = () => {
            rs0103Psave2(type);
        };
        fileObj.startUpload();
    }

    function rs0103Psave2(type) {
        var data = $("#rs0103Pform").serializeFormJSON();
        data.subject = $('#title span').html();
        console.log("rs0103Psave2", data);
        var itemsR = AUIGrid.getGridData("#grid_rs0103P");
        if (itemsR.length > 0) {
            //수정, 삭제, 추가 아이템들 얻기
            var addedItems = AUIGrid.getAddedRowItems("#grid_rs0103P");
            var editedItems = AUIGrid.getEditedRowItems("#grid_rs0103P");
            var removedItems = AUIGrid.getRemovedItems("#grid_rs0103P");

            if (addedItems.length > 0) {
                data.addDiarDtlList = addedItems;
            }
            if (editedItems.length > 0) {
                data.uptDiarDtlList = editedItems;
            }
            if (removedItems.length > 0) {
                data.delDiarDtlList = removedItems;
            }
        }
        if (fnIsEmpty($.trim($('#strinDiarIdx').val()))) {
            data.saveType = "C";
        } else {
            data.saveType = "U";
        }

        data.userId = '${session.userId}';

        //분석일지 상세
        var sUrl = "rs/rs0103Psave.lims";
        if (type == 2) {
            sUrl = "rs/updateCofmRs0103P.lims";
            data.state = 'L33001'; //요청
        }
        var saveKey = fnAjaxAction2(sUrl, JSON.stringify(data), 'POST');

        if (Math.abs(saveKey) > 0) {
            //부모창에 key값 전달
            var returnKey = {};
            returnKey.strinDiarIdx = saveKey;
            returnKey.diarType = $('#rs0103Pform').find('#diarType').val();
            returnKey.veriDt = $('#rs0103Pform').find('#veriDt').val();
            returnKey.skilId = $('#rs0103Pform').find('#skilId').val();
            returnKey.skil2Id = $('#rs0103Pform').find('#skil2Id').val();
            returnKey.skilNm = $('#rs0103Pform').find('#popUpSkilNmList').val();
            getStrinDiarIdxReturnValue(returnKey);

            var rMsg = '저장이 완료되었습니다.\n팝업창을 닫으시겠습니까?';
            if (type == 2) {
                rMsg = '승인요청이 완료되었습니다.\n팝업창을 닫으시겠습니까?';
            }

            if (confirm(rMsg)) {
                $('#pop03Btn').click();
                return;
            }
            $('#rs0103Pform').find('#strinDiarIdx').val(saveKey);
            if (type == 2) {
                $('#rs0103Pform').find('#state').val('L33001');
            }
        }
    }

    //배지제조 팝업 리턴
    function getMdumMakeValue(returnValue) {
        var data = {};
        data.mdumMakeIdx = returnValue.mdumMakeIdx;
        data.mdumCd = returnValue.mdumCd;
        data.mdumNm = returnValue.mdumNm;
        data.makeDt = returnValue.makeDt;
        AUIGrid.updateRow("#grid_rs0103P", data, returnValue.rowIndex);
    }

    function getSearchSkilIdListPopUpReturn(data) {
        document.getElementById("popUpSkilNmList").value = data.popUpSkilNmList;
        document.getElementById("popUpSkilId").value = data.popUpSkilId;
        document.getElementById("popUpSkil2Id").value = data.popUpSkil2Id;
        console.log("getSearchSkilIdListPopUpReturn", data);

    }
</script>

<section class="popupWrap" id="popupWrap">
    <div class="popup popContent wd800 hei830">
        <div id="popContent">
            <article class="subConStit">
                <h6 id="title">${rs05VO.title}</h6>
                <div class="tbBtnBox">
                    <button type="button" id="rs0103Pbtn01" class="tbBtn">저장</button>
                    <button type="button" id="rs0103Pbtn02" class="tbBtn">승인요청</button>
                    <input type="reset" id="pop03Btn" value="취소">
                </div>
            </article>
            <form id="rs0103Pform">
                <input type="hidden" id="strinDiarIdx" name="strinDiarIdx" value="${rs05VO.strinDiarIdx}">
                <input type="hidden" id="pcouCd" name="pcouCd" value="${rs05VO.pcouCd}">
                <input type="hidden" id="stdCd" name="stdCd" value="${rs05VO.stdCd}">
                <input type="hidden" id="workCd" name="workCd" value="${rs05VO.workCd}">
                <input type="hidden" id="diarType" name="diarType" value="${rs05VO.diarType}">
                <input type="hidden" id="state" name="state" value="${rs05VO.state}">
                <table class="tb02 mgT5 mgB5">
                    <tr>
                        <th>균주명</th>
                        <td>
                            <input type="hidden" id="strinMstCd" name="strinMstCd" value="${rs05VO.strinMstCd}"/>
                            ${rs05VO.strinNm}
                        </td>
                        <th>등록일/등록자</th>
                        <td>
                            ${rs05VO.chngDate}&nbsp;/&nbsp;${rs05VO.chngNm}
                        </td>
                    </tr>
                    <tr>
                        <th class="wd15p">분양일자</th>
                        <td class="wd40p">
                            <div class="dateBox"><input type="text" id="cultDt" name="cultDt" value="${rs05VO.cultDt}"
                                                        readonly="readonly"/></div>
                        </td>
                        <th class="wd15p ensTh"><label for="popUpSkilNmList">기술책임자</label></th>
                        <td>
                            <span>
                            <input type="text" id="popUpSkilNmList" name="skilNmList" value="${rs05VO.skilNm}"
                                   style="width: 50%;!important;" readonly>
                            <button type="button" id="searchSkilIdList" class="tbBtn">찾기</button>
                            <input type="text" id="popUpSkilId" name="skilId" style="display: none;"
                                   value="${rs05VO.skilId}" readonly>
                            <input type="text" id="popUpSkil2Id" name="skil2Id" style="display: none;"
                                   value="${rs05VO.skil2Id}" readonly>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <th>검증일자</th>
                        <td>
                            <div class="dateBox"><input type="text" id="veriDt" name="veriDt" value="${rs05VO.veriDt}"
                                                        readonly="readonly"/></div>
                        </td>
                        <th>분주기</th>
                        <td>
                            <select id="dsps1Se" name="dsps1Se" class="wd45p"></select>
                            <select id="dsps2Se" name="dsps2Se" class="wd45p"></select>
                        </td>
                    </tr>
                    <tr>
                        <th>음성대조군</th>
                        <td>
                            <input type="text" id="negStrin" name="negStrin" value="${rs05VO.negStrin}" class="wd70p"/>
                        </td>
                        <th>배양기</th>
                        <td>
                            <select id="cumd1Se" name="cumd1Se" class="wd45p"></select>
                            <select id="cumd2Se" name="cumd2Se" class="wd45p"></select>
                        </td>
                    </tr>
                    <tr>
                        <th>배양온도</th>
                        <td>
                            <input type="text" id="cultTprt" name="cultTprt" value="${rs05VO.cultTprt}" class="wd40p"/>
                            <span class="mgL5">℃</span>
                        </td>
                        <th>클린벤치</th>
                        <td>
                            <select id="clbh1Se" name="clbh1Se" class="wd45p"></select>
                            <select id="clbh2Se" name="clbh2Se" class="wd45p"></select>
                        </td>
                    </tr>
                    <tr>
                        <th>결과값/기준</th>
                        <td>
                            <input type="text" id="rstVal" name="rstVal" value="${rs05VO.rstVal}" class="wd15p"/>
                            <span class="mgL5 mgR5">/</span>
                            <input type="text" id="spec" name="spec" value="${rs05VO.spec}" class="wd15p"/>
                        </td>
                        <th>완료일</th>
                        <td>
                            <div class="dateBox"><input type="text" id="cmplDt" name="cmplDt" value="${rs05VO.cmplDt}"
                                                        readonly="readonly"/></div>
                        </td>
                    </tr>
                </table>
                <article class="subConStit">
                    <h6>상세목록</h6>
                    <div class="tbBtnBox">
                        <button type="button" id="rs0103Pbtn05" class="tbBtn">행추가</button>
                        <button type="button" id="rs0103Pbtn06" class="tbBtn">행삭제</button>
                    </div>
                </article>
                <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
                <div id="grid_rs0103P" class="mgT5 w100p gridResize"></div>
                <!-- 이미지 -->
                <table class="tb02 mgT5 mgB5">
                    <tr>
                        <td>
                            <input type="hidden" id="fileSe" name="fileSe" value="RS01"/>
                            <input type="hidden" id="fileId" name="fileId" value="${rs05VO.fileId}"/>
                            <div id="fileManageDiv" class="wd100p">
                                <div id="fileuploader">파일추가</div>
                                <div id="fileuploaderOutput"
                                     style="overflow-y: auto; overflow-x:hidden; height: 120px;"></div>
                            </div>
                        </td>
                    </tr>
                </table>
            </form>
            ※ 표준균주관리 지침서(HGF-TI-06) 개정에 따라 문구 변경 적용(16.12.2 부 적용)<br>
            : 보관용 → 분양, 작업용 → 보관용, 계대정보 → 작업용
        </div>
    </div>
    <!-- 수정창 다이얼로그 -->
    <!--  jQuery UI Dialog 정의 -->
    <div id="popDialog"></div>
</section>