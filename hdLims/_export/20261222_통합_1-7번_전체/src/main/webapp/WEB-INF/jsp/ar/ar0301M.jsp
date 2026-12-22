<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 의뢰 접수 결재(기술) - 접수 목록 -->
<style type="text/css"> /* 커스텀 summary total  스타일 */
.aui-grid-my-footer-sum-total {
    font-weight: bold;
    color: #4374D9;
}

.aui-grid-my-footer-sum-total2 {
    text-align: right;
}

.my-right-column {
    text-align: right;
}

/* 커스텀 열 스타일 */
.my-column-style {
    background: #eeeeee;
    color: #005500;
    font-weight: bold;
}

/* 커스텀 열 스타일 */
.my-column-style2 {
    background: #FFEBFE;
    color: #0000ff;
    font-weight: bold;
}

/* 커스텀 행 스타일 */
.my-row-style {
    background: #9FC93C;
    font-weight: bold;
    color: #22741C;
}

/* 커스텀 셀 스타일 */
.my-cell-style {
    background: #FF007F;
    font-weight: bold;
    color: #fff;
}
</style>
<div id="subWrap">
    <article class="subConStit">
        <h6>접수 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar03MBtn01" class="tbBtn">조회</button>
        </div>
    </article>

    <form id="ar0301SearchForm" name="ar0301SearchForm" onsubmit="return false;">
        <table class="tb02 mgT10 mgB20">
            <tr>
                <th class="wd8p">의뢰구분</th>
                <td>
                    <select id="reqSe1" name="reqSe1" class="wd30p"></select>
                    <select id="reqSe2" name="reqSe2" class="wd30p"></select>
                    <select id="reqSe3" name="reqSe3" class="wd30p"></select>
                </td>
                <th class="wd8p">의뢰일</th>
                <td>
                    <div class="dateBox dateBox1"><input type="text" id="reqDtStr" name="reqDtStr"/></div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox dateBox2"><input type="text" id="reqDtEnd" name="reqDtEnd"/></div>
                </td>
            </tr>
            <tr>
                <th class="wd8p">의뢰부서</th>
                <td>
                    <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd100p"/>
                </td>
                <th>의뢰번호</th>
                <td>
                    <input type="text" id="reqNo" name="reqNo" class="wd100p"/>
                </td>
            </tr>
            <tr>
                <th class="wd8p">의뢰제목</th>
                <td>
                    <input type="text" id="reqTitle" name="reqTitle" class="wd100p"/>
                </td>
                <th class="wd8p">의뢰업체명</th>
                <td>
                    <input type="text" id="entpNm" name="entpNm" class="wd100p"/>
                </td>
            </tr>
        </table>
    </form>
    <div id="gridL_wrap" class="gridResize gridMinH"></div>
</div>

<script type="text/javascript">
    $(document).ready(function () {

        var data = {
            "preCode": "labDept",
            "list": [{"preCode": "L01"}, {"preCode": "L02"},
                {"preCode": "L03"}
            ]
        };

        var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid();
        initEvent();

        $('#ar03MBtn01').click();
    });

    function initSearch(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        $('#ar0301SearchForm').find('#reqDtStr').val(fnGetToday(2, 0));
        $('#ar0301SearchForm').find('#reqDtEnd').val(fnGetToday(-1, 0));

        var reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        var reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        var reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        var reqDeptLst = getCodeList(codeList, "labDept"); //의뢰부서

        //ajaxComboForm("reqDept", "L05", "null", "CHOICE", "ar0301SearchForm");
        jsonComboForm("reqSe1", "ALL", "ALLNAME", "ar0301SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", "ALLNAME", "ar0301SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", "ALLNAME", "ar0301SearchForm", reqSe3Lst);
        jsonComboForm("reqDept", "CHOICE", null, "ar0301SearchForm", reqDeptLst);
    }

    function initGrid() {
        var columnLayout = [
            {dataField: "reqNo", headerText: "의뢰번호", width: 80},
            {dataField: "reqSe1Nm", headerText: "대분류", width: 80},
            {dataField: "reqSe2Nm", headerText: "중분류", width: 80},
            {dataField: "reqSe3Nm", headerText: "소분류", width: 80},
            {dataField: "reqTitle", headerText: "의뢰제목", style: 'tbLft'},
            {dataField: "reqDt", headerText: "의뢰일자", width: 80},
            {dataField: "sampleArivDt", headerText: "시료도착일", width: 80},
            {dataField: "reqDeptNm", headerText: "의뢰부서", width: "12%", style: "tbLft"},
            {dataField: "reqUserNm", headerText: "의뢰자", width: 80},
            {dataField: "entpNm", headerText: "의뢰업체명", width: "7%", style: "tbLft"},
            {dataField: "skilId", headerText: "기술책임자아이디", visible: false}
        ];

        AUIGrid.create("#gridL_wrap", columnLayout, { //시료 그리드
            selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
            triggerSelectionChangeOnCell: true,
            showRowCheckColumn: false,// 체크박스 표시 설정
            rowNumHeaderText: "번호",
            noDataMessage: "조회 목록이 없습니다.",
            height: gridHeight("gridL_wrap"),
            rowStyleFunction: function (rowIndex, item) {
                if (item.skilId != "${session.userId}") {
                    return "my-row-style";
                }
                return "";
            }
        });

        AUIGrid.bind("#gridL_wrap", "cellDoubleClick", function (event) {

            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            $('#subTab_sub2').removeClass("active").addClass("active");
            $('#subTab_menu2').click();
            fnViewPage("/ar/ar0301I.lims", "subTab_sub2", {reqNo: items.reqNo, skilId: items.skilId});

        });
        fn_Enter_Search("ar0301SearchForm", "ar03MBtn01");

    }

    function initEvent() {
        //조회
        $('#ar03MBtn01').click(function () {
            var str = $('#ar0301SearchForm').serializeFormJSON();
            str.srcMenuCd = '010301';
            fn_search_grid_data("/ar01/selectListReq.lims", "#gridL_wrap", str);
        });
    }
</script>
