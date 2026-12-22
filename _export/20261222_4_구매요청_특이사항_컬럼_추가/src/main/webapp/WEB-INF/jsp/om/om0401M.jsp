<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: 'L35'});
        jsonComboForm("state", "ALL", null, "om0401MsearchForm", stateLst);
        fnOrdrYrCombo("om0401MsearchForm");

        initGrid(stateLst);
        initGrid2();
        initGrid3();
        initEvent();

        //기본조회
        $('#om0401Mbtn01').click();
    });

    function initGrid3() {
        var columnLayout = [{
            dataField: "ordrIdx",
            headerText: "발주Idx",
            visible: false
        }, {
            dataField: "mtlrClCd",
            headerText: "단품구분코드",
            visible: false
        }, {
            dataField: "mtlrClNm",
            headerText: "구분",
            style: "tbLft"
        }, {
            dataField: "fixAmut",
            headerText: "책정액",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원"
        }, {
            dataField: "firstSum",
            headerText: "1차",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원"
        }, {
            dataField: "secondSum",
            headerText: "2차",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원"
        }, {
            dataField: "totalCost",
            headerText: "총금액",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원"
        }, {
            dataField: "mdatAmut",
            headerText: "조정금액",
            dataType: "numeric",
            visible: false
        }, {
            dataField: "sumAmut",
            headerText: "합계금액",
            visible: false
        }];
        //푸터설정
        var footerObject = [{
            positionField: "mtlrClNm",
            style: "tbLft",
            labelFunction: (value, columnValues, footerValues) => {
                return "합계 :<br/>&nbsp;&nbsp;조정금액 :";
            }
        }, {
            dataField: "mdatAmut",
            dataType: "numeric",
            operation: "AVG"
        }, {
            dataField: "fixAmut",
            operation: "SUM",
            dataType: "numeric"
        }, {
            positionField: "fixAmut",
            postfix: " 원",
            style: "tbRgt",
            labelFunction: (value, columnValues, footerValues) => {
                value = commafy(footerValues[2]) + "&nbsp;원<br/>" + commafy(footerValues[1]);
                return value;
            }
        }, {
            dataField: "firstSum",
            positionField: "firstSum",
            operation: "SUM",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            style: "tbRgt"
        }, {
            dataField: "secondSum",
            positionField: "secondSum",
            operation: "SUM",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            style: "tbRgt"
        }, {
            dataField: "totalCost",
            positionField: "totalCost",
            operation: "SUM",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            style: "tbRgt"
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            showFooter: true,
            footerHeight: 45, // 푸터 높이
            noDataMessage: "구매상세정보 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid3_om0401M", columnLayout, auiGridProps);
        AUIGrid.setFooter("#grid3_om0401M", footerObject);


    }

    // 구매 목록 그리드
    function initGrid2() {
        var columnLayout = [{
            dataField: "ordrIdx",
            headerText: "ordrIdx",
            visible: false
        }, {
            dataField: "mtlrCd",
            headerText: "mtlrCd",
            visible: false
        }, {
            dataField: "mtlrClCd",
            headerText: "mtlrClCd",
            visible: false
        }, {
            dataField: "mtlrClNm",
            headerText: "구분",
            style: "tbLft",
            width: "7.5%",
            editable: false
        }, {
            dataField: "prdtName",
            headerText: "시약/소모품명",
            style: "tbLft",
            width: "10%",
            editable: false
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            editable: false,
        }, {
            dataField: "unit",
            headerText: "단위",
            style: "tbLft",
            width: "5%",
            editable: false,
        }, {
            dataField: "prprStock",
            headerText: "적정 재고량",
            width: "5%",
            editable: false,
        }, {
            dataField: "inCount",
            headerText: "재고",
            width: "5%",
            editable: false,
        }, {
            dataField: "dstr",
            headerText: "거래처",
            editable: false,
        }, {
            dataField: "ordrReqQy",
            headerText: "요청수량",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            width: "5%",
            editable: false
        }, {
            dataField: "ordrFixQy",
            headerText: "확정수량",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            width: "5%"
        }, {
            dataField: "cost",
            headerText: "단가",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "7.5%"
        }, {
            dataField: "etc",
            headerText: "비고",
            width: "5%",
            editable: false,
        }, {
            dataField: "spclCmt",
            headerText: "특이사항",
            style: "tbLft",
            editable: false,
        }, {
            dataField: "totalCost",
            headerText: "총계",
            style: "tbRgt",
            width: "7.5%",
            editable: false,
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                value = commafy(item.ordrFixQy * item.cost) + " 원";
                return value;
            }
        }, {
            dataField: "skilId",
            headerText: "skilId",
            visible: false
        }, {
            dataField: "skilNm",
            headerText: "기술책임자",
            width: "5%"
        }, {
            dataField: "substId",
            headerText: "substId",
            visible: false
        }, {
            dataField: "substNm",
            headerText: "업무대행자",
            width: "5%",
            editable: false
        }, {
            dataField: "skilCnfmDate",
            headerText: "기·책확인일",
            width: "7.5%",
            editable: false
        }, {
            dataField: "fileyn",
            headerText: "첨부파일 여부",
            width: 100,
            width: "7.5%",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (!value) {
                    return "";
                }
                if (!!value) {
                    return "Y";
                }
                return value;
            }
        }];

        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            //showRowCheckColumn : true,
            noDataMessage: "구매 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid2_om0401M", columnLayout, auiGridProps);
    }

    function initGrid(stateLst) {
        initOmOrdrInfoGird("#grid_om0401M", stateLst);
        AUIGrid.bind("#grid_om0401M", "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                //아래 그리드 reset
                fnSubGridsReset();
                return;
            }
            fnSubGridsSearch(items);
        });

        //엔터조회 이벤트
        fn_Enter_Search("om0401MsearchForm", "om0401Mbtn01");

    }

    function fnSubGridsSearch(items) {
        //구매상세정보목록
        fn_search_grid_data("om/selectOmOrdrDetailLst.lims", "#grid3_om0401M", {ordrIdx: items.ordrIdx});
        //구매목록
        fn_search_grid_data("om/selectOmOrdrReqDetailLst.lims", "#grid2_om0401M", {
            ordrIdx: items.ordrIdx,
            ordrNo: items.ordrNo,
            userId: '${session.userId}',
            searchType: 'confirm'
        });
    }

    function fnSubGridsReset() {
        AUIGrid.setGridData("#grid2_om0401M", []);
        AUIGrid.setGridData("#grid3_om0401M", []);
    }

    function initEvent() {
        $('#om0401Mbtn01').click(() => {
            fnSearchOmOrdr("om0401MsearchForm", "#grid_om0401M");
            fnSubGridsReset();
        });

        //기술책임자 확인
        $('#om0401Mbtn02').click(() => {
            var gData = AUIGrid.getGridData("#grid2_om0401M");
            if (fnIsEmpty(gData) || gData.length <= 0) {
                alert("확인할 구매목록이 없습니다.");
                return;
            }
            var data = {};
            var strUserId = '${session.userId}';
            if (strUserId != gData[0].skilId)
                data.substId = strUserId;

            data.uptReqGrid = gData;
            data.ordrNo = gData[0].ordrNo;
            data.ordrIdx = gData[0].ordrIdx;
            data.skilId = gData[0].skilId;

            var saver = fnAjaxAction2("om/updateOmOrdrReqCnfmDt.lims", JSON.stringify(data), 'POST');
            if (saver > 0) {
                alert("저장되었습니다.");
                //상위 그리드 조회
                $('#om0401Mbtn01').click();
            }
        });
        //반려
        $('#om0401Mbtn03').click(() => {
            var gData = AUIGrid.getGridData("#grid2_om0401M");
            if (fnIsEmpty(gData) || gData.length <= 0) {
                alert("반려할 구매목록이 없습니다.");
                return;
            }
            if (!confirm("반려하시겠습니까?")) {
                return;
            }
            var data = {};
            data.ordrNo = gData[0].ordrNo;
            data.ordrIdx = gData[0].ordrIdx;
            var reject = fnAjaxAction2("om/rejectOmOrdrReqCnfm.lims", JSON.stringify(data), 'POST');
            if (reject > 0) {
                alert("반려되었습니다.");
                //상위 그리드 조회
                $('#om0401Mbtn01').click();
            }
        });
    }
</script>

<body>
<div id="subWrap">
    <article class="subConStit">
        <h6>구매요청확인</h6>
        <div class="tbBtnBox">
            <button type="button" id="om0401Mbtn01" class="tbBtn">조회</button>
        </div>
    </article>
    <form id="om0401MsearchForm" name="om0401MsearchForm" onsubmit="return false;">
        <input type="hidden" id="searchType" name="searchType" value="confirm"/>
        <input type="hidden" id="userId" name="userId" value="${session.userId}"/>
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
            </tr>
        </table>
    </form>
    <div id="grid_om0401M" class="gridResize"></div>
    <div id="subWrap2">
        <article class="subConStit">
            <h6>구매목록</h6>
            <div class="tbBtnBox">
                <button type="button" id="om0401Mbtn02" class="tbBtn zIdx999">기술책임자확인</button>
                <button type="button" id="om0401Mbtn03" class="tbBtn zIdx999">반려</button>
            </div>
        </article>
        <div id="grid2_om0401M" class="gridResize"></div>
    </div>
    <div id="subWrap3">
        <article class="subConStit">
            <h6>구매상세정보</h6>
        </article>
        <div id="grid3_om0401M" class="gridResize"></div>
    </div>
</div>
</body>