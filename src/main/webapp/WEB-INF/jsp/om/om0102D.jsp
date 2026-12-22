<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript">
    $(document).ready(function () {
        initOm0102DGrid();
    });

    function saveOm0102D() {
        //수정된 gridList
        var editItems = AUIGrid.getEditedRowItems("#grid_om0102D");
        if (editItems.length < 1) {
            alert("수정된 입고/사용이력이 없습니다.");
            return;
        }
        if (!confirm("입고/사용이력을 수정하시겠습니까?")) {
            return;
        }

        var mUserId = '${session.userId}';
        var mUserNm = '${session.userNm}';

        var data = {};
        data.userId = mUserId;
        data.saveMtlrIvtr = editItems;
        data.content = editItems[0].content;
        data.mtlrCd = editItems[0].mtlrCd;
        console.log("saveOm0102D", data);
        var saveType = fnAjaxAction2("om/updateOm0102Dlst.lims", JSON.stringify(data), 'POST');
        if (saveType > 0) {
            fn_search_grid_data("om/selectOm0102DList.lims", "#grid_om0102D", {mtlrCd: editItems[0].mtlrCd});
            AUIGrid.resize("#grid_om0102D");
        }
    }

    function searchOm0102D(items) {
        fn_search_grid_data("om/selectOm0102DList.lims", "#grid_om0102D", {mtlrCd: items.mtlrCd});
        AUIGrid.resize("#grid_om0102D");
    }

    function resetOm0102D() {
        AUIGrid.setGridData("#grid_om0102D", []);
    }

    function initOm0102DGrid() {
        var columnLayout = [{
            dataField: "mtlrseqCd",
            headerText: "단품일련코드",
            width: "12%",
            editable: false
        }, {
            dataField: "ordrIdx",
            headerText: "발주Idx",
            visible: false
        }, {
            dataField: "ordrNo",
            headerText: "차수",
            visible: false
        }, {
            dataField: "mtlrCd",
            headerText: "실험단품코드",
            visible: false
        }, {
            dataField: "ivtrDio",
            headerText: "구분",
            width: "4%",
            editable: false
        }, {
            dataField: "unit",
            headerText: "단위",
            width: "7%",
            style: "tbLft",
            editable: false
        }, {
            dataField: "inUserId",
            headerText: "입고자아이디",
            visible: false
        }, {
            dataField: "inUserNm",
            headerText: "입고자",
            width: "10%",
            editable: false
        }, {
            dataField: "title",
            headerText: "구매차수",
            width: "13%",
            style: "tbLft"
        }, {
            dataField: "inDt",
            headerText: "입고일",
            width: "12%",
            dataType: "date",
            defaultFormat: "yyyy-mm-dd",
            editable: false
        }, {
            dataField: "shlifeDt",
            headerText: "유통기한",
            width: "12%",
            dataType: "date",
            defaultFormat: "yyyy-mm-dd",
            editRenderer: calendarRenderer
        }, {
            dataField: "outUserId",
            headerText: "사용자아이디",
            visible: false
        }, {
            dataField: "outUserNm",
            headerText: "사용자",
            width: "9%",
            editable: false
        }, {
            dataField: "outDt",
            headerText: "사용일",
            width: "12%",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "dspsDt",
            headerText: "폐기일자",
            width: "12%",
            dataType: "date",
            editRenderer: calendarRenderer
        }, {
            dataField: "content",
            headerText: "함량(%)",
            width: "7%"
        }, {
            dataField: "etc",
            headerText: "비고",
            style: "tbLft"
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            editable: true,
            showStateColumn: true,
            noDataMessage: "사용 이력이 없습니다."
        };
        AUIGrid.create("#grid_om0102D", columnLayout, auiGridProps);

        // 사용일을 입력·변경하면 사용자를 로그인 사용자로, 사용일을 비우면 사용자도 비운다.
        AUIGrid.bind("#grid_om0102D", "cellEditEnd", function (event) {
            if (event.dataField != 'outDt' || event.value === event.oldValue) {
                return;
            }
            if (fnIsEmpty($.trim(event.value))) {
                event.item.outUserId = "";
                event.item.outUserNm = "";
            } else {
                event.item.outUserId = "${session.userId}";
                event.item.outUserNm = "${session.userNm}";
            }
            AUIGrid.updateRow("#grid_om0102D", event.item, event.rowIndex);
        });
    }
</script>

<div id="subWrap">
    <form id="om0102DsearchForm" name="om0102DsearchForm" onsubmit="return false;"></form>
    <div id="grid_om0102D" class="gridResize"></div>
</div>