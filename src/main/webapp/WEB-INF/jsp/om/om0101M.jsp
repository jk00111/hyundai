<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/om/ordrInfo.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        var mtlrClCdLst = fnAjaxAction("om/selectOmMtlrClCombo.lims", {});
        jsonComboForm("mtlrClCd", "ALL", null, "om0101MsearchForm", mtlrClCdLst);

        initGrid();
        initEvent();

        fn_tab('#subTab', 0, ["om/om0101D.lims", "om/om0102D.lims"]);
        $('#subTab_menu2').click();

        $('#tabDiv').hide();

        // 기본조회
        $('#om0101Mbtn02').click();
    });

    function initGrid() {
        var columnLayout = [{
            dataField: "mtlrClCd",
            headerText: "mtlrClCd",
            visible: false
        }, {
            dataField: "mtlrClNm",
            headerText: "단품구분",
            width: "8%",
            style: "tbLft"
        }, {
            dataField: "prdtCode",
            headerText: "prdtCode",
            visible: false
        }, {
            dataField: "prdtName",
            headerText: "단품명",
            width: "25%",
            style: "tbLft"
        }, {
            dataField: "mtlrChrgId",
            headerText: "mtlrChrgId",
            visible: false
        }, {
            dataField: "mtlrChrgNm",
            headerText: "담당자",
            width: "5%"
        }, {
            dataField: "mnfct",
            headerText: "제조원",
            width: "5%",
            style: "tbLft"
        }, {
            dataField: "dstr",
            headerText: "거래처",
            width: "5%",
            style: "tbLft"
        }, {
            dataField: "capacity",
            headerText: "용량",
            width: "5%",
            style: "tbLft"
        }, {
            dataField: "prdtSpec",
            headerText: "규격",
            style: "tbLft",
        }, {
            dataField: "qtyPerUnit",
            headerText: "입수",
            style: "tbLft"
        }, {
            dataField: "unit",
            headerText: "단위",
            style: "tbLft"
        }, {
            dataField: "cost",
            headerText: "단가",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0",
            postfix: " 원"
        }, {
            dataField: "prprStock",
            headerText: "적정재고량",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0.##",
            width: "5%",
        }, {
            dataField: "inCount",
            headerText: "재고",
            width: "5%",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0"
        }, {
            dataField: "notInCount",
            headerText: "미입고",
            width: "5%",
            style: "tbRgt",
            dataType: "numeric",
            formatString: "#,##0"
        }, {
            dataField: "etc",
            headerText: "비고",
        }, {
            dataField: "fileyn",
            headerText: "첨부파일 여부",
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
        }, {
            dataField: "dgsYn",
            headerText: "위험물 지정 시약",
            width: "7.5%",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (!value) {
                    return "";
                }
                return value;
            }
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            //showRowCheckColumn : true,
            noDataMessage: "시약/소모품 목록이 없습니다."
        };

        // 실제로 #grid_wrap 에 그리드 생성
        var gridId = AUIGrid.create("#grid_om0101M", columnLayout, auiGridProps);

        AUIGrid.bind(gridId, "cellClick", function (event) {
            var items = event.item;
            //기본 reset
            if (typeof resetOm0102D == 'function')
                resetOm0102D();
            if (typeof resetOm0101D == 'function')
                resetOm0101D(items);


            if (items.length <= 0 || items.length > 1) {
                return;
            }
            if ($('#tabDiv').css('display') == 'none')
                $('#tabDiv').show();

            //입고,사용이력
            if (typeof searchOm0102D == 'function')
                searchOm0102D(items);
            //MSDS
            if (typeof searchOm0101D == 'function')
                searchOm0101D(items);
        });

        //엔터조회 이벤트
        fn_Enter_Search("om0101MsearchForm", "om0101Mbtn02");

    }

    function initEvent() {
        //조회
        $('#om0101Mbtn02').click(function () {
            var data = $("#om0101MsearchForm").serializeFormJSON();
            //alert( JSON.stringify(data));
            fn_search_grid_data("om/selectOm0101MList.lims", "#grid_om0101M", data);

            //fn_search_grid("om/selectOm0101MList.lims", "om0101MsearchForm", "#grid_om0101M");
        });
        //저장, MSDS & 입고/사용이력 저장
        $('#om0101Dbtn01').click(function () {
            var id = "";
            //탭이 활성화 되어있는 화면의 내용만 저장
            $('.port_back').each(function () {
                id = $(this).prop("id");
            });
            if (fnIsEmpty($.trim(id)))
                return;
            if (id == 'subTab_menu1') {
                //MSDS
                if (typeof saveOm0101D == 'function') {
                    if (!confirm("MSDS 정보를 저장하시겠습니까?"))
                        return;
                    fileObj.callBack = function () {
                        saveOm0101D();
                    }
                    fileObj.startUpload();
                }
            } else {
                //입고,사용 입력
                if (typeof saveOm0102D == 'function')
                    saveOm0102D();
            }
        });
        //출력
        $('#om0101Mbtn03').click(function () {
            var selectedItems = AUIGrid.getSelectedItems("#grid_om0101M");
            if (selectedItems.length > 1 || selectedItems.length == 0) {
                alert('한 건의 시약/소모품을 선택해주세요.');
            } else {
                //var width = "100";
                //var height = "100";
                var mtlrCd = selectedItems[0].item.mtlrCd;
                var data = "?mtlrCd=" + mtlrCd;
                var pop = window.open("cm/rdOmRgtView.lims" + data, "omRgtRd", "width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
            }
        });

        $('#om0101Mbtn04').click(function () {
            AUIGrid.setProperty("#grid_om0101M", "exportURL", "export.lims");
            var excelProps = {
                //현재 그리드의 히든 처리된 칼럼의 dataField 들 얻어 똑같이 동기화 시키기
                exceptColumnFields: ["mtlrClCd", "prdtCode", "mtlrChrgId"]
            };
            AUIGrid.exportToXlsx("#grid_om0101M", excelProps);
        });
    }
</script>
<div id="subWrap">
    <article class="subConStit">
        <h6>시약/소모품 조회</h6>
        <div class="tbBtnBox">
            <!-- <button type="button" id="om0101Mbtn01" class="tbBtn">바코드출력</button> -->
            <button type="button" id="om0101Mbtn02" class="tbBtn">조회</button>
            <button type="button" id="om0101Mbtn03" class="tbBtn">출력</button>
            <button type="button" id="om0101Mbtn04" class="tbBtn">엑셀</button>
        </div>
    </article>
    <form id="om0101MsearchForm" name="om0101MsearchForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="wd10p">단품구분</th>
                <td>
                    <select id="mtlrClCd" name="mtlrClCd" class="wd100p"></select>
                </td>
                <th class="wd10p">시약명</th>
                <td>
                    <input type="text" id="prdtName" name="prdtName" class="wd100p"/>
                </td>
                <th class="wd10p">담당자</th>
                <td>
                    <input type="text" id="mtlrChrgNm" name="mtlrChrgNm" class="wd100p"/>
                </td>
                <th class="wd10p">위험물 지정 시약</th>
                <td>
                    <input type="radio" id="dgsYn" name="dgsYn" value="A" checked> 전체
                    <input type="radio" id="dgsYn" name="dgsYn" value="Y"> Y
                    <input type="radio" id="dgsYn" name="dgsYn" value="N"> N
                </td>
            </tr>
        </table>
    </form>
    <div id="grid_om0101M" class="gridResize"></div>

    <!-- 탭 메뉴 부분 시작 -->
    <div id="tabDiv">
        <div id="subTab" class="tab tab01 mgT10">
            <ul>
                <li id="subTab_menu1" class="port_back tab_menu">MSDS</li>
                <li id="subTab_menu2" class="tab_menu">입고/사용 이력</li>
            </ul>
        </div>
        <div class="tbBtnBox mgT410 mgR22" style="position: absolute">
            <button type="button" id="om0101Dbtn01" class="tbBtn">저장</button>
        </div>
        <!-- 탭 메뉴 부분 끝 -->
        <!-- 탭 컨텐츠 부분 시작 -->
        <article id="subTab_list" class="tab_list">
            <div id="tab_sub1" class="tab_sub1 tab_sub"></div>
            <div id="tab_sub2" class="tab_sub2 tab_sub"></div>
        </article>
    </div>
</div>