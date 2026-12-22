<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: 'L35'});
        jsonComboForm("state", "ALL", null, "om0501MsearchForm", stateLst);
        fnOrdrYrCombo("om0501MsearchForm");
        //기술책임자
        var skilIdLst = fnAjaxAction("/rs/selectRs0102Plist.lims", {rsfcSe: "L30002"});

        initGrid(stateLst);
        initGrid2();
        initGrid3(skilIdLst);
        initEvent();

        //기본조회
        $('#om0501Mbtn01').click();
    });

    // 구매 목록 그리드
    function initGrid3(skilIdLst) {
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
            width: "15%",
            editable: false
        }, {
            dataField: "prdtCode",
            headerText: "단품코드",
            width: "15%",
            editable: false
        }, {
            dataField: "prdtName",
            headerText: "시약/소모품명",
            style: "tbLft",
            width: "28%",
            editable: false
        }, {
            dataField: "dstr",
            headerText: "거래처",
            editable: false,
        }, {
            dataField: "unit",
            headerText: "단위",
            style: "tbLft",
            width: "7.5%",
            editable: false
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            editable: false,
        }, {
            dataField: "prprStock",
            headerText: "적정 재고량",
            editable: false,
        }, {
            dataField: "inCount",
            headerText: "재고",
            editable: false,
        }, {
            dataField: "ordrReqQy",
            headerText: "요청수량",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            width: "7.5%",
            editable: false
        }, {
            dataField: "ordrFixQy",
            headerText: "확정수량",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            width: "7.5%"
        }, {
            dataField: "cost",
            headerText: "단가",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "17.5%"
        }, {
            dataField: "totalCost",
            headerText: "총계",
            style: "tbRgt",
            //sortable : true, 함수라서 정렬안됨
            width: "17.5%",
            editable: false,
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                value = commafy(item.ordrFixQy * item.cost) + " 원";
                return value;
            }
        }, {
            dataField: "ordrDt",
            headerText: "발주일",
            width: "15%",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "mtlrChrgNm",
            headerText: "담당자",
            width: "10%",
            editable: false
        }, {
            dataField: "etc",
            headerText: "비고",
            editable: false,
        }, {
            dataField: "spclCmt",
            headerText: "특이사항",
            style: "tbLft",
            editable: false,
        }, {
            dataField: "skilId",
            headerText: "기술책임자",
            width: "10%",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return gridComboLabel(skilIdLst, value);
            },
            editRenderer: ddlLstRenderer(skilIdLst)
        }, {
            dataField: "substId",
            headerText: "substId",
            visible: false
        }, {
            dataField: "substNm",
            headerText: "업무대행자",
            width: "10%",
            editable: false
        }, {
            dataField: "skilCnfmDate",
            headerText: "기·책확인일",
            width: "15%",
            editable: false
        }, {
            dataField: "state",
            headerText: "state",
            visible: false
        }];

        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            editable: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            noDataMessage: "구매 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid3_om0501M", columnLayout, auiGridProps);
        // 에디팅 시작 이벤트 바인딩
        AUIGrid.bind("#grid3_om0501M", "cellEditBegin", (event) => {
            if (event.item.state === "L33002" || !fnIsEmpty($.trim(event.item.skilCnfmDate))) {
                alert("확인이 완료된 품목입니다. 수정할 수 없습니다.");
                return false;
            }
        });
    }

    function initGrid2() {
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
            style: "tbLft",
            width: "35%"
        }, {
            dataField: "fixAmut",
            headerText: "책정액",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "35%"
        }, {
            dataField: "firstSum",
            headerText: "1차",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "30%"
        }, {
            dataField: "secondSum",
            headerText: "2차",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "30%"
        }, {
            dataField: "totalCost",
            headerText: "총금액",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원",
            width: "30%"
        }, {
            dataField: "mdatAmut",
            headerText: "조정금액",
            dataType: "numeric",
            visible: false
        }, {
            dataField: "sumAmut",
            headerText: "합계금액",
            dataType: "numeric",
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
        AUIGrid.create("#grid2_om0501M", columnLayout, auiGridProps);
        AUIGrid.setFooter("#grid2_om0501M", footerObject);
    }

    function initGrid(stateLst) {
        initOmOrdrInfoGird("#grid_om0501M", stateLst);
        AUIGrid.bind("#grid_om0501M", "cellClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                fnSubGridsReset();
                return;
            }
            fnSubGridsSearch(items);
            //구매확정일 경우 수정 못함
            if (items.state === 'L35003') {
                AUIGrid.setProperty("#grid3_om0501M", "editable", false);
            } else {
                AUIGrid.setProperty("#grid3_om0501M", "editable", true);
            }

            ordrIdx = event.item.ordrIdx;
            ordrNo = event.item.ordrNo;
        });
    }

    function fnSubGridsReset() {
        AUIGrid.setGridData("#grid2_om0501M", []);
        AUIGrid.setGridData("#grid3_om0501M", []);
    }

    function fnSubGridsSearch(items) {
        //구매상세정보목록
        fn_search_grid_data("om/selectOmOrdrDetailLst.lims", "#grid2_om0501M", {ordrIdx: items.ordrIdx});
        //구매목록
        fn_search_grid_data("om/selectOmOrdrReqDetailLst.lims", "#grid3_om0501M", {
            ordrIdx: items.ordrIdx,
            ordrNo: items.ordrNo
        });
    }

    function initEvent() {
        $('#om0501Mbtn01').click(() => {
            fnSearchOmOrdr("om0501MsearchForm", "#grid_om0501M");
            fnSubGridsReset();
        });
        // HIPS 전송
        $('#om0501Mbtn04').click(() => {

//		var data = {};
//		var uptG = AUIGrid.getEditedRowItems("#grid3_om0501M");
//		data.uptReqGrid = uptG;
//		data.userId = '${session.userId}';

//		data.ordrIdx = uptG[0].ordrIdx;
//		data.ordrNo = uptG[0].ordrNo;

            //grid Data가 있는지 없는지 확인
            var gData = AUIGrid.getGridData("#grid3_om0501M");
            if (gData.length <= 0) {
                alert("구매목록이 없습니다.");
                return;
            }
            //	alert(JSON.stringify(gData)+"!");
            let data = {};
            data.userId = '${session.userId}';
            data.ordrIdx = gData[0].ordrIdx;
            data.ordrNo = gData[0].ordrNo;
            data.ordrDt = gData[0].ordrDt.replace(/-/gi, '').substr(0, 6);
            //	alert(JSON.stringify(data));
            // HIPS 전송
            var value = fnAjaxAction2("om/updateOmOrdrOmsLink.lims", JSON.stringify(data), 'POST');
            if (value !== 0) {
                alert("전송 되었습니다.");
            }

        });
        //반려
        $('#om0501Mbtn05').click(() => {
            //수정이 가능한 상태인지?
            if (!AUIGrid.getProperty("#grid3_om0501M", "editable")) {
                alert("완료된 구매 정보 입니다.");
                return;
            }
            //grid Data가 있는지 없는지 확인
            var gData = AUIGrid.getGridData("#grid3_om0501M");
            if (gData.length <= 0) {
                alert("구매목록이 없습니다.");
                return;
            }
            var data = {};
            data.userId = '${session.userId}';
            data.ordrIdx = ordrIdx;
            data.ordrNo = ordrNo;
            //반려 전 승인이 완료되었는지 확인할것
            var rState = fnAjaxAction("om/chkStateOmOrdrInfo.lims", {ordrIdx: ordrIdx});
            if (rState.exception) {
                alert("승인 확인에 실패했습니다.");
                return;
            }
            if (!!rState) {
                if ((ordrNo == '1' && rState.state === 'L35002') || (ordrNo == '2' && rState.state2 === 'L35002')) {
                    alert("승인요청 중입니다. 반려가 불가능합니다.");
                    //다시조회? or 구매목록 그리드 수정안되게?
                    AUIGrid.setProperty("#grid3_om0501M", "editable", false);
                    return;
                }
                if ((ordrNo == '1' && rState.state === 'L35003') || (ordrNo == '2' && rState.state2 === 'L35003')) {
                    alert("기술책임자 확인이 완료되었습니다. 반려가 불가능합니다.");
                    //다시조회? or 구매목록 그리드 수정안되게?
                    AUIGrid.setProperty("#grid3_om0501M", "editable", false);
                    return;
                }
            }
            //DB에서 삭제
            /*
            var reject = fnAjaxAction2("om/rejectOmOrdrReqCnfm.lims",JSON.stringify(data),'POST');
            if(reject > 0) {
                alert("반려되었습니다.");
                fnSubGridsReset();
            }
            */
        });

        //엑셀버튼 기능추가 211122
        $('#om0501Mbtn03').click(() => {
            AUIGrid.setProperty("#grid3_om0501M", "exportURL", "export.lims");
            AUIGrid.exportToXlsx("#grid3_om0501M", false, {});
        });

        //구매요청승인
        $('#om0501Mbtn02').click(() => {
            //수정이 가능한 상태인지?
            if (!AUIGrid.getProperty("#grid3_om0501M", "editable")) {
                alert("완료된 구매 정보 입니다.");
                return;
            }
            //grid Data가 있는지 없는지 확인
            var gData = AUIGrid.getGridData("#grid3_om0501M");
            if (gData.length <= 0) {
                alert("구매목록이 없습니다.");
                return;
            }
            //validation check 확정수량, 기술책임자, 단가123
            var chckCol = ["skilId", "ordrDt"];
            if (gridValidationCheck("#grid3_om0501M", chckCol))
                return;

            /*
            for(var i in gData) {
                if(gData[i].totalCost == 0) {
                    chk = false;
                    AUIGrid.setSelectionByIndex("#grid3_om0501M", i, AUIGrid.getColumnIndexByDataField("#grid3_om0501M", "totalCost"));
                    alert("총계가 0원입니다.");
                    return;
                }
            }
            */
            // 저장
            var data = {};
            data.userId = '${session.userId}';
            //update 된 데이터들
            var uptG = AUIGrid.getEditedRowItems("#grid3_om0501M");
            if (uptG.length <= 0) {
                alert("수정된 구매목록이 없습니다.");
                return;
            }
            data.uptReqGrid = uptG;
            //OM_ORDR_INFO 상태변경
            data.state = 'L35002';
            data.ordrIdx = uptG[0].ordrIdx;
            data.ordrNo = uptG[0].ordrNo;

            //저장 전 승인이 완료되었는지 확인할것
            var rState = fnAjaxAction("om/chkStateOmOrdrInfo.lims", {ordrIdx: uptG[0].ordrIdx});
            if (rState.exception) {
                alert("승인 확인에 실패했습니다.");
                return;
            }
            if (!!rState) {
                if ((uptG[0].ordrNo == '1' && rState.state === 'L35003') || (uptG[0].ordrNo == '2' && rState.state2 === 'L35003')) {
                    alert("기술책임자 확인이 완료되었습니다. 수정이 불가능합니다.");
                    //다시조회? or 구매목록 그리드 수정안되게?
                    AUIGrid.setProperty("#grid3_om0501M", "editable", false);
                    return;
                }
            }

            // DB저장
            const saver = fnAjaxAction2("om/updateOmOrdrReqCnfm.lims", JSON.stringify(data), 'POST');
            if (saver !== 0) {
                alert("저장되었습니다.");
                const selItem = AUIGrid.getSelectedItems("#grid_om0501M");
                if (selItem.length <= 0 || selItem.length > 1) {
                    alert("상단의 구매정보를 선택해 주세요");
                    fnSubGridsReset();
                } else {
                    fnSubGridsSearch(selItem[0].item); //개인시약목록 조회
                    //상단의 진행상태 승인요청으로 변경
                    const item = selItem[0].item;
                    item.state = 'L35002';
                    AUIGrid.updateRow("#grid_om0501M", item, 'selectedIndex');
                }
            }
        });
    }
</script>

<body>
<div id="subWrap">
    <article class="subConStit">
        <h6>구매정보목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="om0501Mbtn01" class="tbBtn">조회</button>
        </div>
    </article>
    <form id="om0501MsearchForm" name="om0501MsearchForm" onsubmit="return false;">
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
    <div id="grid_om0501M" class="gridResize"></div>

    <div id="subWrap2">
        <section class="subConArea mgT5">
            <div class="conLine conLineBoxWdR3" style="margin-right: 1%">
                <article class="subConStit">
                    <h6>구매상세정보목록</h6>
                </article>
                <div id="grid2_om0501M" class="gridResize"></div>
            </div>
            <div class="conLine conLineBoxWdR4">
                <form id="om0501MsaveForm" name="om0501MsaveForm" onsubmit="return false;">
                    <article class="subConStit">
                        <h6>구매목록</h6>
                        <div class="tbBtnBox">
                            <button type="button" id="om0501Mbtn03" class="tbBtn">엑셀</button>
                            <!-- <button type="button" id="om0501Mbtn05" class="tbBtn">반려</button> -->
                            <button type="button" id="om0501Mbtn02" class="tbBtn">구매요청승인</button>
                            <button type="button" id="om0501Mbtn04" class="tbBtn">HIPS 전송</button>
                        </div>
                    </article>
                    <div id="grid3_om0501M" class="gridResize"></div>
                </form>
            </div>
        </section>
    </div>
</div>
</body>