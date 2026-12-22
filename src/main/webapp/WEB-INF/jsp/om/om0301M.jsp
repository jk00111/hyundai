<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: 'L35'});
        jsonComboForm("state", "ALL", null, "om0301MsearchForm", stateLst);
        fnOrdrYrCombo("om0301MsearchForm");

        initGrid(stateLst);
        initPersonalReagentGrid();
        initGrid2("#grid3_om0301M");
        initEvent();

        //기본조회
        $('#om0301Mbtn01').click();
    });

    // 구매 요청 목록 그리드 생성
    function initGrid2(gridId) {
        const columnLayout = [{
            dataField: "ordrIdx",
            headerText: "ordrIdx",
            visible: false
        }, {
            dataField: "ordrNo",
            headerText: "ordrNo",
            visible: false
        }, {
            dataField: "mtlrCd",
            headerText: "mtlrCd",
            visible: false
        }, {
            dataField: "prdtCode",
            headerText: "단품코드",
            width: "17.5%",
            editable: false
        }, {
            dataField: "prdtName",
            headerText: "단품명",
            width: "17.5%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "dstr",
            headerText: "거래처",
            style: "tbLft",
            editable: false
        }, {
            dataField: "mtlrClCd",
            headerText: "mtlrClCd",
            visible: false
        }, {
            dataField: "mtlrClNm",
            headerText: "구분",
            style: "tbLft",
            editable: false
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            width: "7.5%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "prdtUnitname",
            headerText: "단위",
            width: "7.5%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "prprStock",
            headerText: "적정재고량",
            width: "10%",
            editable: false,
        }, {
            dataField: "inCount",
            headerText: "재고",
            width: "7.5%",
            editable: false,
        }, {
            dataField: "notInCount",
            headerText: "미입고",
            width: "7.5%",
            dataType: "numeric",
            editable: false,
            formatString: "#,##0"
        }, {
            dataField: "ordrReqQy",
            headerText: "구매수량",
            style: "tbRgt",
            width: "10%",
            visible: true,
            dataType: "numeric",
            formatString: "#,##0"
        }, {
            dataField: "prdtUnitcost",
            headerText: "단가",
            style: "tbRgt",
            width: "15%",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            editable: false,
        }, {
            dataField: "etc",
            headerText: "비고",
            editable: false,
        }, {
            dataField: "spclCmt",
            headerText: "특이사항",
            style: "tbLft",
        }];

        const msg = "구매요청 목록이 없습니다.";
        var auiGridProps = {
            // multipleRows 선택모드
            selectionMode: "multipleCells",
            // 소팅
            enableSorting: true,
            // 줄번호 칼럼 렌더러 출력
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            editable: true,
            showStateColumn: true,
            noDataMessage: msg
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create(gridId, columnLayout, auiGridProps);
    }

    // 개인 시약 목록 그리드 생성
    function initPersonalReagentGrid() {
        const GRID_ID = "#grid2_om0301M";
        const columnLayout = [{
            dataField: "ordrIdx",
            headerText: "ordrIdx",
            visible: false,
        }, {
            dataField: "ordrNo",
            headerText: "ordrNo",
            visible: false,
        }, {
            dataField: "mtlrCd",
            headerText: "mtlrCd",
            visible: false,
        }, {
            dataField: "prdtCode",
            headerText: "단품코드",
            width: "17.5%",
            editable: false,
        }, {
            dataField: "prdtName",
            headerText: "단품명",
            style: "tbLft",
            width: "17.5%",
            editable: false,
        }, {
            dataField: "mtlrClCd",
            headerText: "mtlrClCd",
            visible: false,
        }, {
            dataField: "mtlrClNm",
            headerText: "구분",
            style: "tbLft",
            editable: false,
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            width: "5%",
            style: "tbLft",
            visible: false,
        }, {
            dataField: "dstr",
            headerText: "거래처",
            style: "tbLft",
            visible: false,
        }, {
            dataField: "ordrReqQy",
            headerText: "ordrReqQy",
            visible: false,
            dataType: "numeric",
            formatString: "#,##0"
        }, {
            dataField: "prdtUnitname",
            headerText: "단위",
            style: "tbLft",
            width: "7.5%",
            visible: true,
            editable: false,
        }, {
            dataField: "prdtUnitcost",
            headerText: "단가",
            style: "tbRgt",
            width: "12.5%",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            editable: false
        }, {
            dataField: "prprStock",
            headerText: "적정재고량",
            width: "10%",
            editable: false,
        }, {
            dataField: "inCount",
            headerText: "재고",
            width: "7.5%",
            editable: false,
        },];
        const msg = "개인시약 목록이 없습니다.";
        const auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            editable: false,
            showStateColumn: false,
            noDataMessage: msg,
            height: 265
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create(GRID_ID, columnLayout, auiGridProps);
    }

    function initGrid(stateLst) {
        initOmOrdrInfoGird("#grid_om0301M", stateLst);
        AUIGrid.bind("#grid_om0301M", "cellClick", function (event) {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                fnChekMsg("");
                return;
            }
            //승인여부
            if (items.state != 'L35001') {
                fnChekMsg("승인중이거나 승인완료된 구매정보입니다.");
                return;
            }
            //시작일 종료일 확인
            var sDate = items.beginDate;
            sDate = sDate.substr(0, sDate.length - 3) + 'T' + sDate.substr(sDate.length - 2) + ':00:00';
            var eDate = items.endDate;
            eDate = eDate.substr(0, eDate.length - 3) + 'T' + eDate.substr(eDate.length - 2) + ':00:00';
            var d = new Date().getTime();

            if (d <= new Date(eDate).getTime() && d >= new Date(sDate).getTime()) {
                //개인시약 목록 조회
                fn_search_grid_data("om/selectMyOmMtlrMstLst.lims", "#grid2_om0301M", {
                    userId: '${session.userId}',
                    ordrIdx: items.ordrIdx,
                    ordrNo: items.ordrNo
                });
                //발주요청목록
                fn_search_grid_data("om/selectOmOrdrReqLst.lims", "#grid3_om0301M", {
                    userId: '${session.userId}',
                    ordrIdx: items.ordrIdx,
                    ordrNo: items.ordrNo
                });
            } else {
                if (d > new Date(eDate).getTime()) {
                    fnChekMsg(items.title + "이 끝났습니다.");
                }
                if (d < new Date(sDate).getTime()) {
                    fnChekMsg(items.title + "이 시작되지 않았습니다.");
                }
            }
        });
    }

    function fnChekMsg(msg) {
        if (!fnIsEmpty($.trim(msg)))
            alert(msg);
        AUIGrid.setGridData("#grid2_om0301M", []);
        AUIGrid.setGridData("#grid3_om0301M", []);
    }

    function addPurchaseRequests() {
        const GRID_ID = {
            PURCHASE_INFORMATION: "#grid_om0301M",
            PERSONAL_REAGENT: "#grid2_om0301M",
            PURCHASE_REQUEST: "#grid3_om0301M",
        };
        const checkedReagentItems = AUIGrid.getCheckedRowItems(GRID_ID.PERSONAL_REAGENT);
        const checkedItems = [];
        checkedReagentItems.forEach(({item}) => checkedItems.push(item));
        const requestRows = AUIGrid.getGridData(GRID_ID.PURCHASE_REQUEST);
        if (checkedReagentItems.length < 1) {
            alert("선택된 시약 목록이 없습니다.");
            return;
        }
        const rowsToAdd = getNotDuplicateReagents();
        setOrderInfoTo(rowsToAdd);
        AUIGrid.addRow(GRID_ID.PURCHASE_REQUEST, rowsToAdd, "last");
    }

    function getNotDuplicateReagents() {
        const GRID_ID = {
            PURCHASE_INFORMATION: "#grid_om0301M",
            PERSONAL_REAGENT: "#grid2_om0301M",
            PURCHASE_REQUEST: "#grid3_om0301M",
        };
        const requestRows = AUIGrid.getGridData(GRID_ID.PURCHASE_REQUEST);
        const checkedReagents = AUIGrid.getCheckedRowItems(GRID_ID.PERSONAL_REAGENT);
        const reagents = [];
        const requests = [];
        checkedReagents.forEach(({ item }) => {
           const {prdtCode} = item;
           reagents.push(item);
        });
        requestRows.forEach(({prdtCode}) => {
            requests.push(prdtCode);
        });
        const newReagents = reagents.filter(({prdtCode}) => !requests.includes(prdtCode));
        return newReagents;
    }

    function setOrderInfoTo(newReagents) {
        const GRID_ID = {
            PURCHASE_INFORMATION: "#grid_om0301M",
            PERSONAL_REAGENT: "#grid2_om0301M",
            PURCHASE_REQUEST: "#grid3_om0301M",
        };
        const [orderInfo] = AUIGrid.getSelectedItems(GRID_ID.PURCHASE_INFORMATION);
        const {ordrIdx, ordrNo} = orderInfo.item;
        newReagents.forEach((newReagent) => {
            newReagent.ordrIdx = ordrIdx;
            newReagent.ordrNo = ordrNo;
            newReagent.ordrReqQy = 0;
            newReagent.ordrReqId = "${session.userId}";
            newReagent.state = "L33001";
        });
        return newReagents;
    }

    function removePurchaseRequests() {
        const GRID_ID = {
            PURCHASE_INFORMATION: "#grid_om0301M",
            PERSONAL_REAGENT: "#grid2_om0301M",
            PURCHASE_REQUEST: "#grid3_om0301M",
        };
        const checkedRequests = AUIGrid.getGridData(GRID_ID.PURCHASE_REQUEST);
        if (checkedRequests.length< 1) {
            alert("선택된 구매 요청 목록이 없습니다.");
            return;
        }
        AUIGrid.removeCheckedRows(GRID_ID.PURCHASE_REQUEST);
    }

    function initEvent() {
        const GRID_ID = {
            PURCHASE_INFORMATION: "#grid_om0301M",
            PERSONAL_REAGENT: "#grid2_om0301M",
            PURCHASE_REQUEST: "#grid3_om0301M",
        };
        const userId = "${session.userId}";

        //상단 그리드 조회
        $('#om0301Mbtn01').click(function () {
            fnSearchOmOrdr("om0301MsearchForm", "#grid_om0301M");
            fnChekMsg("");
        });

        //버튼 >
        $('#om0301Mbtn05').click(function () {
            addPurchaseRequests();
        });

        $('#om0301Mbtn06').click(function () {
            removePurchaseRequests();
        });

        //개인시약목록 조회
        document.querySelector("#om0301Mbtn03").addEventListener("click", () => {
            const selectedItems = AUIGrid.getSelectedItems(GRID_ID.PURCHASE_INFORMATION);
            if (selectedItems.length < 1) {
                alert("선택된 구매 정보가 없습니다. 상단의 구매 정보를 선택해 주세요.");
                return;
            }
            const [selectedItem] = selectedItems;
            const {ordrIdx, ordrNo} = selectedItem.item;
            const prdtName = document.querySelector("#prdtName").value;
            const personalReagentParam = {userId, ordrIdx, ordrNo, prdtName};
            fn_search_grid_data("om/selectMyOmMtlrMstLst.lims", GRID_ID.PERSONAL_REAGENT, personalReagentParam);
        });

        $('#om0301Mbtn04').click(() => {
            var gridId = "#grid3_om0301M";
            //그리드 validation
            const delG = AUIGrid.getRemovedItems(gridId);
            var gData = AUIGrid.getSelectedItems("#grid_om0301M");
            const requests = AUIGrid.getGridData(gridId);
            if (delG.length < 1 && gData.length < 1 && requests.length < 1) {
                alert("구매요청할 시약목록이 없습니다.");
                return;
            }

            var chk = true;
            for (var i in requests) {
                if (requests[i].ordrReqQy == 0) {
                    chk = false;
                    AUIGrid.setSelectionByIndex(gridId, i, AUIGrid.getColumnIndexByDataField(gridId, "ordrReqQy"));
                    alert("구매요청수량은 0보다 커야 합니다.");
                    return;
                }
            }

            //Db확인 → 구매요청상태인지 확인할 것
            var rState = fnAjaxAction("om/chkStateOmOrdrInfo.lims", {ordrIdx: gData[0].item.ordrIdx});
            if (rState != null) {
                if ((gData[0].ordrNo == '1' && rState.state !== 'L35001') || (gData[0].ordrNo == '2' && rState.state2 !== 'L35001')) {
                    alert("승인중이거나 승인완료된 구매정보입니다.");
                    //구매정보목록 재조회
                    $('#om0301Mbtn01').click();
                    return;
                }
            }
            //del, upt, addGrid
            const addG = AUIGrid.getAddedRowItems(gridId);
            const uptG = AUIGrid.getEditedRowItems(gridId);

            if (addG.length < 1 && uptG.length < 1 && delG.length < 1) {
                alert("변경된 구매요청목록이 없습니다.");
                return;
            }

            let data = {};
            const {ordrNo, ordrIdx} = gData[0];
            const [orderInfo] = AUIGrid.getSelectedItems(GRID_ID.PURCHASE_INFORMATION);
            data.ordrReqId = "${session.userId}"; //구매요청아이디
            data.state = "L33001"; //요청
            data.ordrNo = orderInfo.item.ordrNo;
            data.ordrIdx = orderInfo.item.ordrIdx;
            if (addG.length > 0) {
                data.addGrid = addG;
            }
            if (uptG.length > 0) {
                data.uptGrid = uptG;
            }
            if (delG.length > 0) {
                data.delGrid = delG;
            }

            // DB저장
            const result = fnAjaxAction2("om/omOrdrReqSave.lims", JSON.stringify(data), 'POST');
            if (result !== 0) {
                alert("저장되었습니다.");
                // 개인시약목록 조회
                $('#om0301Mbtn03').click();
                const [orderInfo] = AUIGrid.getSelectedItems(GRID_ID.PURCHASE_INFORMATION);
                fn_search_grid_data("om/selectOmOrdrReqLst.lims", "#grid3_om0301M", {
                    userId: '${session.userId}',
                    ordrIdx: orderInfo.item.ordrIdx,
                    ordrNo: orderInfo.item.ordrNo
                });
            }
        });

        document.querySelector(".onEnterInput").addEventListener("keydown", (event) => {
            const {key} = event;
            if (key === "Enter") {
                document.querySelector("#om0301Mbtn03").click();
            }
        })
    }
</script>

<div id="subWrap">
    <article class="subConStit">
        <h6>구매정보목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="om0301Mbtn01" class="tbBtn">조회</button>
        </div>
    </article>
    <form id="om0301MsearchForm" name="om0301MsearchForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="wd10p">구매년도</th>
                <td>
                    <select id="ordrYr" name="ordrYr" class="wd100p"></select>
                </td>
                <th class="wd10p">구매월</th>
                <td>
                    <select id="ordrMt" name="ordrMt" class="wd100p">
                        <option value="">전체</option>
                        <c:forEach begin="1" end="12" varStatus="sc">
                            <option value="${sc.count}">${sc.count}</option>
                        </c:forEach>
                    </select>
                </td>
                <th class="wd10p">구매명칭</th>
                <td>
                    <input type="text" id="title" name="title" class="wd100p"/>
                </td>
                <th class="wd10p">진행상태</th>
                <td>
                    <select id="state" name="state" class="wd100p"></select>
                </td>
            </tr>
        </table>
    </form>
    <div id="grid_om0301M" class="gridResize"></div>

    <div id="subWrap2">
        <section class="subConArea mgT5">
            <form id="om0301Grid2SearchForm" name="om0301Grid2SearchForm" onsubmit="return false;">
                <div class="conLine conLineBoxWdR5">
                    <article class="subConStit">
                        <h6>개인시약목록</h6>
                        <div class="tbBtnBox">
                            <button type="button" id="om0301Mbtn03" class="tbBtn">조회</button>
                        </div>
                    </article>

                    <table class="tb02 mgT5">
                        <tr>
                            <th class="wd10p">단품명</th>
                            <td>
                                <input type="text" id="prdtName" name="prdtName" class="wd80p onEnterInput">
                            </td>
                        </tr>
                    </table>
                    <div id="grid2_om0301M"></div>
                </div>
            </form>

            <div style="margin-right: 1%; margin-left: 1%; width:4%; float: left; margin-top: 140px; text-align: center;">
                <div id="tbBtnBox">
                    <div>
                        <button id="om0301Mbtn05" class="raBtn raBtn10">></button>
                    </div>
                    <div class="mgT15">
                        <button id="om0301Mbtn06" class="raBtn raBtn10"><</button>
                    </div>
                </div>
            </div>

            <form id="om0301MsaveForm" name="om0301MsaveForm" onsubmit="return false;">
                <div class="conLine conLineBoxWdR5">
                    <article class="subConStit">
                        <h6>구매요청목록</h6>
                        <div class="tbBtnBox">
                            <button type="button" id="om0301Mbtn04" class="tbBtn">구매요청</button>
                        </div>
                    </article>
                    <div id="grid3_om0301M"></div>
                </div>
            </form>
        </section>
    </div>

    <div id="popDiv"></div>
</div>