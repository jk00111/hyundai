<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript">
    $(document).ready(function() {
        const mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {});
        jsonComboForm("mtlrClCd", "ALL", null, "om1001MsearchForm", mtlrClCdLst);
        const useYnLst = [{code: "Y", codeName: "사용"}, {code: "N", codeName: "사용안함"}];
        jsonComboForm("useYn", "ALL", null, "om1001MsearchForm", useYnLst);

        initGrid(useYnLst);
        initBtn();

        //기본조회
        $('#om1001Mbtn01').click();
    });

    function initGrid(useYnLst) {
        const labUsers = fnAjaxAction2("cm01/selectListLabUsers.lims", null, 'POST');
        const columnLayout = [{
            dataField: "mtlrClCd",
            headerText: "mtlrClCd",
            visible: false
        }, {
            dataField: "mtlrClNm",
            headerText: "분류",
            style: "tbLft",
            width: "8%",
            editable: false
        }, {
            dataField: "mtlrCd",
            headerText: "mtlrCd",
            visible: false
        }, {
            dataField: "prdtCode",
            headerText: "단품코드",
            //headerText : "HOMS단품코드",
            width: "7.5%",
            editable: false
        }, {
            dataField: "prdtName",
            headerText: "단품명",
            style: "tbLft",
            width: "15%",
            editable: false
        }, {
            dataField: "mtlrChrgId",
            headerText: "담당자",
            width: "5%",
            editable: true,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                if (fnIsEmpty(value)) {
                    value = '${session.userId}';
                }
                return gridComboLabel(labUsers, value);
            },
            editRenderer: ddlLstRenderer(labUsers)
        }, {
            dataField: "mnfct",
            headerText: "제조원",
            style: "tbLft",
            editable: true
        }, {
            dataField: "dstr",
            headerText: "거래처",
            style: "tbLft",
            editable: true,
        }, {
            dataField: "capacity",
            headerText: "용량",
            style: "tbLft",
            editable: true
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            width: "5%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "qtyPerUnit",
            headerText: "입수",
            width: "5%",
            style: "tbLft",
            editable: true,
        }, {
            dataField: "prdtUnitname",
            headerText: "단위",
            width: "2.5%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "prprStock",
            headerText: "적정재고량",
            width: "5%",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0.##",
            editable: true
        }, {
            dataField: "inCount",
            headerText: "재고",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0.##",
            width: "5%",
            editable: false,
        }, {
            dataField: "prdtInqty",
            headerText: "prdtInqty",
            visible: false,
        }, {
            dataField: "prdtUnitcost",
            headerText: "단가",
            width: "5%",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            editable: false
        }, {
            dataField: "useYn",
            headerText: "사용여부",
            width: "5%",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return gridComboLabel(useYnLst, value);
            },
            editRenderer: ddlLstRenderer(useYnLst)
        }, {
            dataField: "etc",
            headerText: "비고",
            style: "tbLft",
            editable: true,
        }];

        const auiGridProps = {
            // multipleRows 선택모드
            selectionMode: "multipleCells",
            // 소팅
            enableSorting: true,
            // 줄번호 칼럼 렌더러 출력
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            // 담당자 일괄변경 대상 선택용 체크박스
            showRowCheckColumn: true,
            editable: true,
            showStateColumn: true,
            noDataMessage: "조회 목록이 없습니다.",
            height: gridHeight("grid_om1001M")
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid_om1001M", columnLayout, auiGridProps);

        initBulkChrg(labUsers);
    }

    // 화면을 다시 열면 이 스크립트가 전역에서 다시 실행되므로 const가 아니라 var로 둔다.
    var BULK_CHRG_HINT = "행을 체크하면 담당자를 일괄 변경할 수 있습니다.";

    // 담당자 일괄변경 줄: 체크한 행이 있을 때만 콤보와 적용 버튼을 보여 준다.
    function refreshBulkChrg(hint) {
        const cnt = AUIGrid.getCheckedRowItems("#grid_om1001M").length;
        if (cnt > 0) {
            $('#om1001MbulkCnt').text("선택 " + cnt + "건");
            $('#om1001MbulkHint').hide();
            $('#om1001MbulkCtrl').show();
        } else {
            $('#om1001MbulkCtrl').hide();
            if (hint !== undefined) {
                $('#om1001MbulkHint').text(hint);
            }
            $('#om1001MbulkHint').show();
        }
    }

    function initBulkChrg(labUsers) {
        const gridId = "#grid_om1001M";

        // 그리드 담당자 칸과 같은 목록을 쓴다.
        const $chrg = $('#om1001MbulkChrgId');
        $chrg.append($('<option>').val("").text("변경할 담당자 선택"));
        labUsers.forEach((user) => {
            $chrg.append($('<option>').val(user.code).text(user.codeName));
        });

        // 체크 상태가 바뀔 때마다 일괄변경 줄 갱신
        AUIGrid.bind(gridId, "rowCheckClick", () => refreshBulkChrg(BULK_CHRG_HINT));
        AUIGrid.bind(gridId, "rowAllChkClick", () => refreshBulkChrg(BULK_CHRG_HINT));
        // 전체선택 체크박스 등 위 이벤트로 잡히지 않는 경우 대비
        $(gridId).on("click", () => {
            setTimeout(() => {
                if (AUIGrid.getCheckedRowItems(gridId).length > 0 || $('#om1001MbulkCtrl').is(':visible')) {
                    refreshBulkChrg(BULK_CHRG_HINT);
                }
            }, 0);
        });

        // 선택한 행에 적용: 화면 값만 바꾸고, DB 반영은 저장 버튼으로 한다.
        $('#om1001Mbtn05').click(() => {
            const checkedItems = AUIGrid.getCheckedRowItems(gridId);
            if (checkedItems.length <= 0) {
                alert("체크된 행이 없습니다.");
                return;
            }
            const chrgId = $chrg.val();
            if (fnIsEmpty(chrgId)) {
                alert("변경할 담당자를 선택해주세요.");
                $chrg.focus();
                return;
            }
            let changedCnt = 0;
            checkedItems.forEach((checked) => {
                if (checked.item.mtlrChrgId !== chrgId) {
                    AUIGrid.updateRow(gridId, {mtlrChrgId: chrgId}, checked.rowIndex);
                    changedCnt++;
                }
            });
            AUIGrid.setAllCheckedRows(gridId, false);
            const chrgNm = gridComboLabel(labUsers, chrgId);
            $chrg.val("");
            refreshBulkChrg(changedCnt > 0
                ? changedCnt + "건의 담당자를 " + chrgNm + "(으)로 바꿨습니다. 저장을 눌러야 반영됩니다."
                : "선택한 행은 이미 담당자가 " + chrgNm + "입니다.");
        });
    }

    function initBtn() {
        const om1001Pop = new LayerPop('subWrap', 'om/om1001P.lims');
        const om1002Pop = new LayerPop('subWrap', 'om/om1002P.lims');

        $('#om1001Mbtn01').click(() => {
            // 재조회하면 체크가 풀리므로 일괄변경 줄도 처음 상태로 돌린다.
            AUIGrid.setAllCheckedRows("#grid_om1001M", false);
            refreshBulkChrg(BULK_CHRG_HINT);
            fn_search_grid("om/selectOmMtlrMstList.lims", "om1001MsearchForm", "#grid_om1001M");
        });
        //엔터조회 이벤트
        //이 화면은 편집 그리드가 검색 폼 안에 있어서, 공통 fn_Enter_Search(폼 전체 대상) 대신 검색 조건 입력란에만 건다.
        //이 화면은 팝업(LayerPop)이 subWrap 안 입력란의 엔터 keydown을 막아 keypress가 발생하지 않으므로 keydown에 건다.
        $('#om1001MsearchForm > table').find('input, select').keydown((e) => {
            if (e.which === 13 || e.keyCode === 13) {
                $('#om1001Mbtn01').click();
            }
        });
        //발주분류관리 팝업
        $('#om1001Mbtn02').click(() => {
            om1001Pop.open();
        });
        //발주단품추가 팝업
        $('#om1001Mbtn03').click(() => {
            om1002Pop.open();
        });
        //저장
        $('#om1001Mbtn04').click(() => {
            //수정된 행이 있는지 확인
            const editedRowItems = AUIGrid.getEditedRowItems("#grid_om1001M");
            if (editedRowItems.length <= 0) {
                alert("수정된 정보가 없습니다.");
                return;
            }
            //gridValidation
            const chckCol = ["prdtCode", "prdtName", "mtlrClCd", "mtlrClNm", "useYn"];
            if (gridValidationCheck("#grid_om1001M", chckCol)) {
                return;
            }
            let data = {};
            data.uptMlst = editedRowItems;

            // DB저장
            const saveType = fnAjaxAction2("om/omMtlrMstSave.lims", JSON.stringify(data), 'POST');

            if (saveType !== 0) {
                alert("저장되었습니다.");
                $('#om1001Mbtn01').click();
            }
        });
    }
</script>
<body>
<div id="subWrap">
    <article class="subConStit">
        <h6>발주 단품 마스터 관리</h6>
        <div class="tbBtnBox">
            <button type="button" id="om1001Mbtn01" class="tbBtn">조회</button>
            <button type="button" id="om1001Mbtn04" class="tbBtn">저장</button>
            <button type="button" id="om1001Mbtn02" class="tbBtn">발주분류관리</button>
            <button type="button" id="om1001Mbtn03" class="tbBtn">발주단품추가</button>
        </div>
    </article>

    <form id="om1001MsearchForm" name="om1001MsearchForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th>분류</th>
                <td>
                    <select id="mtlrClCd" name="mtlrClCd" class="wd100p"></select>
                </td>
                <th>담당자</th>
                <td>
                    <input type="text" id="mtlrChrgNm" name="mtlrChrgNm" class="wd100p"/>
                </td>
                <th>시약명</th>
                <td>
                    <input type="text" id="prdtName" name="prdtName" class="wd100p"/>
                </td>
            </tr>
            <tr>
                <th>규격</th>
                <td>
                    <input type="text" id="prdtSpec" name="prdtSpec" class="wd100p"/>
                </td>
                <th>사용여부</th>
                <td>
                    <select id="useYn" name="useYn" class="wd100p"></select>
                </td>
            </tr>
        </table>
        <!-- 담당자 일괄변경 줄: 체크한 행이 있을 때만 콤보와 버튼이 보인다. (콤보에 name을 주지 않아 조회 조건으로 넘어가지 않는다) -->
        <div id="om1001MbulkBar" style="height: 28px; line-height: 28px; margin-bottom: 5px;">
            <span id="om1001MbulkHint" style="color: #999;">행을 체크하면 담당자를 일괄 변경할 수 있습니다.</span>
            <span id="om1001MbulkCtrl" style="display: none;">
                <strong id="om1001MbulkCnt">선택 0건</strong>
                <span class="mgL5 mgR5">담당자</span>
                <select id="om1001MbulkChrgId" class="wd140"></select>
                <button type="button" id="om1001Mbtn05" class="tbBtn mgL5">선택한 행에 적용</button>
            </span>
        </div>
        <div id="grid_om1001M" class="gridResize"></div>
    </form>
    <div id="popDiv"></div>
</div>
</body>