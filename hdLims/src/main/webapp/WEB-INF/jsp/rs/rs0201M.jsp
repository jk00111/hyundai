<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="<c:url value='/js/dc/dcView.js'/>"></script>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        initGrid();
        initStdGrid();
        initWorkGrid();
        initPasgGrid();
        initBtn();

        //달력
        fnDatePickerImg("cultDt1");
        fnDatePickerImg("cultDt2");
        $('#cultDt1').val(fnGetToday(12, 0));
        $('#cultDt2').val(fnGetToday(0, 0));

        //관리여부구분 L19
        var mngSeLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: 'L19'});
        jsonComboForm("mngSe", "ALL", null, "rs0201MsearchForm", mngSeLst);

        $('#rs0201MdetailDiv').hide();

        //기본조회
        $('#rs0201Mbtn01').click();
    });

    function initPasgGrid() {
        var columnLayout = [{
            dataField: "strinMstCd",
            headerText: "strinMstCd",
            visible: false,
            editable: false
        }, {
            dataField: "pcouCd",
            headerText: "pcouCd",
            visible: false,
            editable: false
        }, {
            dataField: "stdCd",
            headerText: "stdCd",
            visible: false,
            editable: false
        }, {
            dataField: "workCd",
            headerText: "workCd",
            visible: false,
            editable: false
        }, {
            dataField: "pasgCd",
            headerText: "pasgCd",
            visible: false,
            editable: false
        }, {
            dataField: "pasgNo",
            headerText: "pasgNo",
            visible: false,
            editable: false
        }, {
            dataField: "code",
            headerText: "코드",
            width: "40%",
            editable: false
        }, {
            dataField: "strinUseDt",
            headerText: "사용 및 사용 예정일자",
            dataType: "date",
            editRenderer: calendarRenderer,
            styleFunction: (rowIndex, columnIndex, value, headerText, item, dataField) => {
                const {strinUseDt} = item;
                const today = new Date();
                const useDate = new Date(strinUseDt);
                if (today < useDate) {
                    return "plan-to-use";
                }
                return "";
            },
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: false,
            rowNumHeaderText: "번호",
            editable: true,
            showStateColumn: true,
            noDataMessage: "조회 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#pasgGrid", columnLayout, auiGridProps);
        AUIGrid.bind("#pasgGrid", "cellEditEndBefore", (event) => {
            return fnCellEditEndBefore1(event, "#pasgGrid");
        });
    }

    function initWorkGrid() {
        var columnLayout = [{
            dataField: "strinMstCd",
            headerText: "표준균주코드",
            visible: false,
            editable: false
        }, {
            dataField: "pcouCd",
            headerText: "분양코드",
            visible: false,
            editable: false
        }, {
            dataField: "stdCd",
            headerText: "표준형코드",
            visible: false,
            editable: false
        }, {
            dataField: "workCd",
            headerText: "작업용코드",
            visible: false,
            editable: false
        }, {
            dataField: "code",
            headerText: "코드",
            width: 50,
            editable: false
        }, {
            dataField: "strinUseDt",
            headerText: "사용일자",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "veriDt",
            headerText: "검증일자",
            editable: false
        }, {
            dataField: "skilId",
            headerText: "기술자아이디",
            visible: false,
            editable: false
        }, {
            dataField: "skilNm",
            headerText: "기술책임자",
            width: 125,
            editable: false
        }, {
            dataField: "strinDiarIdx",
            headerText: "분석일지",
            visible: false,
            editable: false
        }, {
            dataField: "diar",
            headerText: "분석일지",
            width: 55,
            editable: false,
            renderer: {
                type: "TemplateRenderer"
            },
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return '<span onclick=fnSearchStrinDiar("'
                    + rowIndex
                    + '","'
                    + item.strinDiarIdx
                    + '","'
                    + item.strinMstCd
                    + '","'
                    + item.pcouCd
                    + '","'
                    + item.stdCd
                    + '","'
                    + item.workCd
                    + '","WORK") class="grid-icon-diar"></span>';
            }
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: false,
            rowNumHeaderText: "번호",
            editable: true,
            showStateColumn: true,
            noDataMessage: "조회 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#workGrid", columnLayout, auiGridProps);

        AUIGrid.bind("#workGrid", "cellDoubleClick", (event) => {
            if (event.item == null || event.item.length <= 0) {
                alert("선택된 데이터가 없습니다.");
                return;
            }
            fn_search_grid_data("rs/selectRsPasgList.lims", "#pasgGrid", event.item);
        });
        AUIGrid.bind("#workGrid", "cellEditEndBefore", (event) => {
            return fnCellEditEndBefore1(event, "#workGrid");
        });
    }

    function initStdGrid() {
        var columnLayout = [{
            dataField: "strinMstCd",
            headerText: "표준균주코드",
            visible: false,
            editable: false
        }, {
            dataField: "pcouCd",
            headerText: "분양코드",
            visible: false,
            editable: false
        }, {
            dataField: "stdCd",
            headerText: "코드",
            width: 50,
            editable: false
        }, {
            dataField: "strinUseDt",
            headerText: "사용일자",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "veriDt",
            headerText: "검증일자",
            editable: false
        }, {
            dataField: "skilId",
            headerText: "기술자아이디",
            visible: false,
            editable: false
        }, {
            dataField: "skilNm",
            headerText: "기술책임자",
            width: 125,
            editable: false
        }, {
            dataField: "strinDiarIdx",
            headerText: "분석일지",
            visible: false,
            editable: false
        }, {
            dataField: "diar",
            headerText: "분석일지",
            width: 55,
            editable: false,
            renderer: {
                type: "TemplateRenderer"
            },
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return '<span onclick=fnSearchStrinDiar("'
                    + rowIndex
                    + '","'
                    + item.strinDiarIdx
                    + '","'
                    + item.strinMstCd
                    + '","'
                    + item.pcouCd
                    + '","'
                    + item.stdCd
                    + '","","STD") class="grid-icon-diar"></span>';
            }
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: false,
            rowNumHeaderText: "번호",
            editable: true,
            showStateColumn: true,
            noDataMessage: "조회 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#stdGrid", columnLayout, auiGridProps);

        AUIGrid.bind("#stdGrid", "cellDoubleClick", (event) => {
            if (event.item == null || event.item.length <= 0) {
                alert("선택된 데이터가 없습니다.");
                return;
            }
            fn_search_grid_data("rs/selectRsWorkList.lims", "#workGrid", event.item);
            AUIGrid.setGridData("#pasgGrid", []);
        });
        AUIGrid.bind("#stdGrid", "cellEditEndBefore", (event) => {
            return fnCellEditEndBefore1(event, "#stdGrid");
        });
    }

    function fnCellEditEndBefore2(event, isEdit) {
        if (!isEdit && !fnIsEmpty(event.oldValue) && fnIsEmpty(event.value)) {
            alert("이미 등록된 사용일자를 빈값으로 변경할 수 없습니다.");
            return event.oldValue;
        }
        var val = calendarValidator(event);
        if (val == event.oldValue) {
            return val;
        }
        //검증일자가 사용일자보다 빠를 순 없음
        if (!fnIsEmpty(val) && !fnIsEmpty(event.item.veriDt)) {
            if (new Date(val).getTime() > new Date(event.item.veriDt).getTime()) {
                alert("검증일자가 사용일자보다 빠릅니다.");
                return event.oldValue;
            }
        }
        return val;
    }

    function fnCellEditEndBefore1(event, gridId) {
        // edit상태가 아닌경우, value 가 empty가 아닐경우→오늘날짜 이전 변경 불가능
        if (event.dataField == 'strinUseDt') {
            var isEdit = AUIGrid.isEditedById(gridId, event.item[AUIGrid.getProperty("#pasgGrid", "rowIdField")]);
            if (gridId == "#pasgGrid") {
                if (!isEdit && !fnIsEmpty(event.oldValue) && event.oldValue != event.value) {
                    if (new Date(event.oldValue).getTime() < new Date().getTime()) {
                        alert("이미 사용된 계대입니다. 변경할 수 없습니다.");
                        return event.oldValue;
                    }
                }
                return event.value;
            }
            return fnCellEditEndBefore2(event, isEdit);
        }
    }

    function initGrid() {
        var columnLayout = [{
            dataField: "strinMstCd",
            headerText: "표준균주코드",
            visible: false
        }, {
            dataField: "strinNm",
            headerText: "표준균주명",
            style: "tbLft"
        }, {
            dataField: "mngSe",
            headerText: "관리여부",
            visible: false
        }, {
            dataField: "mngNm",
            headerText: "관리여부",
            width: "7%"
        }, {
            dataField: "cultCnterSe",
            headerText: "분양기관코드",
            visible: false
        }, {
            dataField: "cultCnterNm",
            headerText: "분양기관",
            width: "8%",
            style: "tbLft"
        }, {
            dataField: "strinNo",
            headerText: "균주번호",
            width: "7%"
        }, {
            dataField: "cultDt",
            headerText: "분양일자",
            width: "10%"
        }, {
            dataField: "pcouUserId",
            headerText: "분양자아이디",
            visible: false
        }, {
            dataField: "pcouUserNm",
            headerText: "분양자",
            width: "5%"
        }, {
            dataField: "strinNngNo",
            headerText: "관리번호",
            width: "15%",
            style: "tbLft"
        }, {
            dataField: "spclCmt",
            headerText: "특이사항",
            width: "25%",
            style: "tbLft"
        }, {
            dataField: "cstdMthSe",
            headerText: "보존방법",
            visible: false
        }, {
            dataField: "cstdMthTrrp",
            headerText: "보존방법온도",
            visible: false
        }, {
            dataField: "pcouStateSe",
            headerText: "분양상태",
            visible: false
        }, {
            dataField: "pcouStateText",
            headerText: "분양상태TEXT",
            visible: false
        }, {
            dataField: "pcouCd",
            headerText: "분양코드",
            visible: false
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            noDataMessage: "조회 목록이 없습니다."
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid_rs0201M", columnLayout, auiGridProps);

        AUIGrid.bind("#grid_rs0201M", "cellClick", (event) => {
            if (event.item == null || event.item.length <= 0) {
                alert("선택된 데이터가 없습니다.");
                return;
            }

            fn_form_bind("rs0201MdetailForm", event.item);

            if ($('#rs0201MdetailDiv').css('display') == 'none')
                $('#rs0201MdetailDiv').show();

            fn_search_grid_data("rs/selectRsStdList.lims", "#stdGrid", event.item);
            //하위 그리드 빈값
            AUIGrid.setGridData("#workGrid", []);
            AUIGrid.setGridData("#pasgGrid", []);

            AUIGrid.resize("#stdGrid");
            AUIGrid.resize("#workGrid");
            AUIGrid.resize("#pasgGrid");
        });
    }

    //분석일지 팝업
    function fnStrinDiarClick(strinDiarIdx) {
        if (!fnIsEmpty(strinDiarIdx) && strinDiarIdx != 'null') {
            alert(strinDiarIdx);
            return;
        }
        alert("분석일지가 등록되지 않았습니다.");
    }

    function initBtn() {
        //조회
        $('#rs0201Mbtn01').click(() => {
            fn_search_grid("rs/selectRs0101Mlist.lims", "rs0201MsearchForm", "#grid_rs0201M");
        });

        //저장
        $('#rs0201Mbtn03').click(() => {
            //grid 의 수정한 데이터가 있는지 확인
            var editedRowItemsW = AUIGrid.getEditedRowItems("#workGrid");
            var editedRowItemsS = AUIGrid.getEditedRowItems("#stdGrid");
            var editedRowItemsP = AUIGrid.getEditedRowItems("#pasgGrid");

            if (editedRowItemsW.length == 0 && editedRowItemsS.length == 0 && editedRowItemsP.length == 0) {
                alert("수정된 데이터가 없습니다.");
                return;
            }
            if (!confirm("저장하시겠습니까?")) {
                return;
            }

            var data = $('#rs0201MdetailForm').serializeFormJSON();

            if (editedRowItemsW.length > 0) {
                data.workSave = editedRowItemsW;
            }
            if (editedRowItemsS.length > 0) {
                data.stdSave = editedRowItemsS;
            }
            if (editedRowItemsP.length > 0) {
                data.pasgSave = editedRowItemsP;
            }

            var returnSave = fnAjaxAction2("rs/updateRs0201M.lims", JSON.stringify(data), 'POST');
            if (returnSave > 0) {
                alert("저장되었습니다.");
                fnDetailReset();
            }
        });
    }

    function fnDetailReset() {
        $('#rs0201MdetailDiv').hide();
        //하위 그리드 빈값
        AUIGrid.setGridData("#stdGrid", []);
        AUIGrid.setGridData("#workGrid", []);
        AUIGrid.setGridData("#pasgGrid", []);
    }

    function fnSearchStrinDiar(rowIndex, strinDiarIdx, strinMstCd, pcouCd, stdCd, workCd, diarType) {
        strinDiarIdx = strinDiarIdx == "null" ? "" : strinDiarIdx;

        new LayerPop('subWrap',
            'rs/rs0103P.lims?strinDiarIdx='
            + strinDiarIdx
            + '&strinMstCd='
            + strinMstCd
            + '&pcouCd='
            + pcouCd
            + '&stdCd='
            + stdCd
            + '&workCd='
            + workCd
            + '&diarType='
            + diarType).open();
    }

    //분석일지 저장후 키값전달
    function getStrinDiarIdxReturnValue(returnVal) {
        var grid = '';
        if (returnVal.diarType == 'STD') {
            grid = '#stdGrid';
        }
        if (returnVal.diarType == 'WORK') {
            grid = '#workGrid';
        }

        if (fnIsEmpty(grid)) {
            return;
        }

        //선택되어 있는 아이템 - update
        var index = AUIGrid.getSelectedIndex(grid);
        var item = {};
        item.strinDiarIdx = returnVal.strinDiarIdx;
        item.veriDt = returnVal.veriDt;
        item.skilId = returnVal.skilId;
        item.skilNm = returnVal.skilNm;
        AUIGrid.updateRow(grid, item, index[0]);
    }
</script>
<div id="rs0201Mdiv">
    <article class="subConStit">
        <h6>균주분양목록</h6>

        <div class="tbBtnBox">
            <button type="button" id="rs0201Mbtn01" class="tbBtn">조회</button>
        </div>
    </article>
    <form id="rs0201MsearchForm" name="rs0201MsearchForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th>분양일자</th>
                <td colspan="3">
                    <div class="dateBox"><input type="text" id="cultDt1" name="cultDt1"/></div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox"><input type="text" id="cultDt2" name="cultDt2"/></div>
                </td>
                <th>관리여부</th>
                <td>
                    <select id="mngSe" name="mngSe" class="wd60p"></select>
                </td>
            </tr>
            <tr>
                <th>표쥰균주명</th>
                <td>
                    <input type="text" id="strinNm" name="strinNm"/>
                </td>
                <th>균주번호</th>
                <td>
                    <input type="text" id="strinNngNo" name="strinNngNo"/>
                </td>
                <th>분양자</th>
                <td>
                    <input type="text" id="pcouUserId" name="pcouUserId" class="wd60p"/>
                </td>
            </tr>
        </table>
        <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
        <div id="grid_rs0201M" class="mgT5 w100p gridResize"></div>
    </form>
    <div id="subWrap">
        <div class="w100p" id="rs0201MdetailDiv">
            <form id="rs0201MdetailForm">
                <article class="subConStit">
                    <h6>균주관리정보</h6>
                    <div class="tbBtnBox">
                        <button type="button" id="rs0201Mbtn03" class="tbBtn">저장</button>
                    </div>
                </article>

                <table class="tb02 mgT5 mgB5">
                    <tr>
                        <th>균주명</th>
                        <td>
                            <input type="hidden" id="strinMstCd" name="strinMstCd"/>
                            <input type="hidden" id="pcouCd" name="pcouCd"/>
                            <span id="strinNm"></span>
                        </td>
                        <th>분양처</th>
                        <td>
                            <input type="hidden" id="cultCnterSe" name="cultCnterSe"/>
                            <span id="cultCnterNm"></span>
                        </td>
                        <th>균주번호</th>
                        <td>
                            <span id="strinNo"></span>
                        </td>
                    </tr>
                </table>

                <div class="wd38p" style="float: left">
                    <article class="subConStit">
                        <h6>분양</h6>
                    </article>
                    <div id="stdGrid" class="w100p gridResize"></div>
                </div>
                <div class="wd38p" style="float: left; margin-left: 1%">
                    <article class="subConStit">
                        <h6>보관용</h6>
                    </article>
                    <div id="workGrid" class="w100p gridResize"></div>
                </div>
                <div class="wd22p" style="float: left; margin-left: 1%">
                    <article class="subConStit">
                        <h6>작업용</h6>
                    </article>
                    <div id="pasgGrid" class="w100p gridResize"></div>
                    <div>
                        <ul>
                            <li>
                                <span class="legend legend-plan-to-use"></span>&nbsp;<span>사용 예정</span>
                            </li>
                        </ul>
                    </div>
                </div>
            </form>
            ※ 표준균주관리 지침서(HGF-TI-06) 개정에 따라 문구 변경 적용(16.12.2 부 적용)
            : 보관용 → 분양, 작업용 → 보관용, 계대정보 → 작업용
        </div>
    </div>
    <div id="popDiv"></div>
</div>
<style>
    .plan-to-use {
        background: powderblue;
    }

    .legend {
        display: inline-block;
        text-align: center;
        width: 12px;
        height: 12px;
    }

    .legend-plan-to-use {
        background: powderblue;
        border-color: black;
        border: 1px;
    }
</style>