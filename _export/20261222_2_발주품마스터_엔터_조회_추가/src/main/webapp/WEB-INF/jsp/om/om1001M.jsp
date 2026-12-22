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
            editable: true,
            showStateColumn: true,
            noDataMessage: "조회 목록이 없습니다.",
            height: gridHeight("grid_om1001M")
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid_om1001M", columnLayout, auiGridProps);
    }

    function initBtn() {
        const om1001Pop = new LayerPop('subWrap', 'om/om1001P.lims');
        const om1002Pop = new LayerPop('subWrap', 'om/om1002P.lims');

        $('#om1001Mbtn01').click(() => {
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
        <div id="grid_om1001M" class="gridResize"></div>
    </form>
    <div id="popDiv"></div>
</div>
</body>