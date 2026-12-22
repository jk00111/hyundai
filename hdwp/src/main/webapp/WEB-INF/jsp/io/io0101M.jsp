<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript">
    $(document).ready(() => {
        var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P05"});
        initGrid(brofcLst);
        initSearch(brofcLst);
        initEvent();

        io01searchGrid();
    });

    function initSearch(brofcLst) {
        fnDatePickerImg("tkawyDtStr");
        fnDatePickerImg("tkawyDtEnd");
        const searchForm = $('#io01SearchForm');
        searchForm.find('#tkawyDtStr').val(fnGetToday(3, 0));
        searchForm.find('#tkawyDtEnd').val(fnGetToday(0, 0));
        ajaxComboCheckBox("cch", "P10", "io01SearchForm");   //지도점검
        ajaxComboCheckBox("piu", "P11", "io01SearchForm");   //수거유형
        ajaxComboCheckBox("analy", "P12", "io01SearchForm"); //분석항목
        jsonComboForm("brofc", "ALL", null, "io01SearchForm", brofcLst); //점
        var choiceList = [{
            code: "tkawyObj",
            codeName: "점검목적"
        }, {
            code: "tkawyInsttNm",
            codeName: "소속"
        }];
        jsonComboForm("choice", "CHOICE", null, "io01SearchForm", choiceList);
    }

    function initGrid(brofcLst) {
        var columnLayout = [{
            dataField: "tkawyIdx",
            headerText: "대외기관IDX",
            visible: false
        }, {
            dataField: "tkawyDt",
            headerText: "수검일자"
        }, {
            dataField: "brofc",
            headerText: "해당점",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return gridComboLabel(brofcLst, value);
            }
        }, {
            dataField: "tkawyObj",
            headerText: "점검목적"
        }, {
            dataField: "chckAt",
            headerText: "점검구분"
        }, {
            dataField: "chckCchYn",
            headerText: "점검구분_지도",
            visible: false
        }, {
            dataField: "chckPiuYn",
            headerText: "점검구분_수거",
            visible: false
        }, {
            dataField: "tkawyInstt",
            headerText: "소속",
            visible: false
        }, {
            dataField: "tkawyInsttNm",
            headerText: "소속"
        }, {
            dataField: "chckOrganization",
            headerText: "점검기관"
        }, {
            dataField: "chckTarget",
            headerText: "수거/점검 대상"
        }, {
            dataField: "chckResultLabSide",
            headerText: "당소 결과"
        }, {
            dataField: "chckResultTargetSide",
            headerText: "대관 결과"
        }, {
            dataField: "tkawyNm",
            headerText: "점검자"
        }, {
            dataField: "createId",
            headerText: "등록자"
        }, {
            dataField: "createDate",
            headerText: "등록일자"
        }];
        AUIGrid.create("#grid_wrap", columnLayout, {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "multipleCells",
            height: gridHeight("grid_wrap"),
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호"
        });

        AUIGrid.bind("#grid_wrap", "cellDoubleClick", (event) => {
            var item = event.item;
            item.viewMode = 'view';
            fnViewPage('io/io0101I.hdwp', 'contents', item);
        });
    }

    function initEvent() {
        //조회
        $('#io01Btn01').click(() => {
            io01searchGrid();
        });
        //등록
        $('#io01Btn02').click(() => {
            fnViewPage('io/io0101I.hdwp', 'contents', null);
        });

        //엑셀
        $('#io01Btn03').click(() => {
            AUIGrid.setProperty("#grid_wrap", "exportURL", "export.hdwp");
            AUIGrid.exportToXlsx("#grid_wrap", false, {});
        });

        //엔터조회 이벤트
        fn_Enter_Search("io01SearchForm", "io01Btn01");
    }

    function io01searchGrid() {
        var data = $("#io01SearchForm").serializeFormJSON();
        var cch = getJsonCheckBox("cch");
        var piu = getJsonCheckBox("piu");
        var analy = getJsonCheckBox("analy");
        data.checkList = cch.concat(piu, analy);
        fn_search_grid_data("io/selectListkawy.hdwp", "#grid_wrap", data);
    }

    /** checkBox getJson */
    function getJsonCheckBox(div) {
        var cbm = $("#" + div).find("input:checkBox");
        var array = [];
        cbm.each(function (idx) {
            var id = $(this).attr('id');
            var name = $(this).attr('name');
            var chkSe = $(this).attr('chkSe');
            var etc = id.substr(3, 6);

            switch (chkSe) {
                case 'cch':
                    chkSe = 'P09001';
                    break;
                case 'piu':
                    chkSe = 'P09002';
                    break;
                case 'analy':
                    chkSe = 'P09003';
                    break;
            }

            var checked = $(this).prop('checked');
            if (checked) {
                var txVal = (etc == '999') ? $("#" + div).find("input:text").val() : '';
                var obj = {chckBoxSe: chkSe, comCode: id, etcNm: txVal};
                array.push(obj);
            }
        });
        return array;
    }
</script>

<div>
    <article class="subConStit">
        <h6>수검현황 조회</h6>
        <div class="tbBtnBox">
            <button id="io01Btn01" class="tbBtn">조회</button>
            <button id="io01Btn02" class="tbBtn">등록</button>
            <button id="io01Btn03" class="tbBtn">엑셀</button>
        </div>
    </article>

    <form id="io01SearchForm" name="io01SearchForm">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="wd8p">수검일</th>
                <td>
                    <div class="dateBox dateBox1 wd40p">
                        <input type="text" id="tkawyDtStr" name="tkawyDtStr" class="wd90p"/>
                    </div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox dateBox2 wd40p">
                        <input type="text" id="tkawyDtEnd" name="tkawyDtEnd" class="wd90p"/>
                    </div>
                </td>
                <th class="wd8p">해당점</th>
                <td>
                    <select id="brofc" name="brofc" class="wd100p"></select>
                </td>
                <th class="wd6p">선택</th>
                <td colspan="5">
                    <select id="choice" name="choice" class="wd30p"></select>
                    <input type="text" id="choiceTx" name="choiceTx" class="wd60p"/>
                </td>
            </tr>
            <tr>
                <th class="wd10p">점검구분</th>
                <td>
                    <label>
                        <input type="checkbox" id="chckCchYn" name="chckCchYn" value="Y">
                        <span>지도</span>
                    </label>
                    <label>
                        <input type="checkbox" id="chckPiuYn" name="chckPiuYn" value="Y">
                        <span>수거</span>
                    </label>
                </td>
                <th class="wd10p">
                    <label for="chckOrganization">점검기관</label>
                </th>
                <td>
                    <input type="text" id="chckOrganization" name="chckOrganization" class="wd200"/>
                </td>
                <th class="wd10p">
                    <label for="chckTarget">수거/점검 대상</label>
                </th>
                <td>
                    <input type="text" id="chckTarget" name="chckTarget" class="wd200">
                </td>
            </tr>
            <tr>
                <th class="wd10p">지도점검</th>
                <td colspan="5">
                    <div id="cch"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">수거유형</th>
                <td colspan="5">
                    <div id="piu"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">분석항목</th>
                <td colspan="5">
                    <div id="analy"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">
                    <label for="createId">등록자</label>
                </th>
                <td colspan="5">
                    <input type="text" id="createId" name="createId" class="wd20p"/>
                </td>
            </tr>
        </table>
    </form>

    <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
    <div id="grid_wrap" class="gridResize sub_blue_01 w100p"></div>
</div>