<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="popup2 popContent2">
    <div id="popContent2">
        <article class="subConStit">
            <h6>기술 책임자 조회</h6>
            <div class="tbBtnBox">
                <button type="button" id="rs0104P-search" class="tbBtn">조회</button>
                <button type="button" id="rs0104P-select" class="tbBtn">입력</button>
                <input type="reset" id="rs0104P-close" value="취소">
            </div>
        </article>

        <form id="rs0104P-searchForm" name="rs0104P-searchForm" onsubmit="return false;">
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th><label for="rs0104P-userId">아이디</label></th>
                    <td>
                        <input type="text" id="rs0104P-userId" name="userId">
                    </td>
                    <th><label for="rs0104P-userNm">성명</label></th>
                    <td>
                        <input type="text" id="rs0104P-userNm" name="userNm"/>
                    </td>
                </tr>
            </table>
        </form>

        <div style="float:left;width:45%">
            <article class="subConStit">
                <h6>기술책임자 목록</h6>
            </article>
            <div id="grid01-rs0104P" class="w100p"></div>
        </div>

        <!-- 화살표 버튼 -->
        <div style="float:left; width:5%; margin-left:5px; margin-right:5px; margin-top: 150px;">
            <div id="tbBtnBox">
                <div>
                    <div id="rs0104P-plus" class="raBtn" style="margin-left: 10px;">&gt;</div>
                </div>
                <br>
                <div>
                    <div id="rs0104P-minus" class="raBtn" style="margin-left: 10px;">&lt;</div>
                </div>
            </div>
        </div>


        <div style="float:left;width:45%">
            <article class="subConStit">
                <h6>선택된 기술 책임자</h6>
            </article>
            <div id="grid02-rs0104P" class="w100p"></div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(document).ready(() => {
        createRs0104PSearchGrid();
        createRs0104PSelectGrid();
        setEventOnRs0104PButtons();

        document.getElementById("rs0104P-search").click();
    });

    function setEventOnRs0104PButtons() {
        const GRID = {
            SEARCH: "#grid01-rs0104P",
            SELECTED: "#grid02-rs0104P",
        };

        // 입력 버튼 클릭
        document.getElementById("rs0104P-select").addEventListener("click", () => {
            const selectedUserList = AUIGrid.getGridData(GRID.SELECTED);
            if (selectedUserList.length < 1) {
                alert("선택된 기술 책임자가 없습니다.");
                return;
            }
            const selectedUserNmArray = [];
            selectedUserList.forEach((selectedUser) => {
                const {userNm} = selectedUser;
                selectedUserNmArray.push(userNm);
            });
            const popUpSkilNmList = selectedUserNmArray.join(", ");
            const popUpSkilId = selectedUserList[0].userId;
            let popUpSkil2Id = null;
            if (selectedUserList.length > 1) {
                popUpSkil2Id = selectedUserList[1].userId;
            }
            const returnParam = {popUpSkilNmList, popUpSkilId, popUpSkil2Id};
            if (typeof getSearchSkilIdListPopUpReturn === 'function') {
                getSearchSkilIdListPopUpReturn(returnParam);
                $("#rs0104P-close").click();
            }
        });

        // 조회 버튼 클릭
        document.getElementById("rs0104P-search").addEventListener("click", () => {
            AUIGrid.setGridData(GRID.SEARCH, []);
            getRs0104PSearchGridData().then((data) => {
                AUIGrid.setGridData(GRID.SEARCH, data);
            });
        })

        $("#rs0104P-close").click(() => {
            $("#popDialog").dialog("close");
        });

        // > 버튼 클릭
        document.getElementById("rs0104P-plus").addEventListener("click", () => {
            const checkedRows = AUIGrid.getCheckedRowItems(GRID.SEARCH);
            if (checkedRows.length < 1) {
                alert("추가할 기술 책임자를 체크해주세요.");
                return;
            }
            if (checkedRows.length > 2) {
                alert("기술 책임자를 2명만 선택할 수 있습니다.");
                return;
            }
            const selectedUsers = AUIGrid.getGridData(GRID.SELECTED);
            if (selectedUsers.length >= 2) {
                alert("기술 책임자를 2명만 선택할 수 있습니다.");
                return;
            }
            const checkedUserIds = [];
            checkedRows.forEach(({item}) => {
                const {userId} = item;
                checkedUserIds.push(userId);
            });
            const selectedUserIdList = AUIGrid.getRowsByValue(GRID.SELECTED, "userId", checkedUserIds);
            if (selectedUserIdList.length > 0) {
                alert("이미 선택된 기술 책임자입니다.");
                return;
            }
            checkedRows.forEach(({item}) => {
                addUserToSelectGrid(item);
            })
        });

        // < 버튼 클릭
        document.getElementById("rs0104P-minus").addEventListener("click", () => {
            const checkedRows = AUIGrid.getCheckedRowItems(GRID.SELECTED);
            if (checkedRows.length < 1) {
                alert("삭제할 기술 책임자를 체크해 주세요.");
                return;
            }
            AUIGrid.removeCheckedRows(GRID.SELECTED);
        });
    }

    function createRs0104PSearchGrid() {
        const GRID = {
            SEARCH: "#grid01-rs0104P",
            SELECTED: "#grid02-rs0104P",
        };

        const column = [{
            dataField: "userCd",
            headerText: "userCd",
            visible: false,
        }, {
            dataField: "rsfcSe",
            headerText: "rsfcSe",
            visible: false,
        }, {
            dataField: "rsfcNm",
            headerText: "rsfcNm",
            visible: false,
        }, {
            dataField: "userId",
            headerText: "아이디",
            visible: true,
        }, {
            dataField: "userNm",
            headerText: "성명",
            visible: true,
        }];

        const property = {
            selectionMode: "singleRow",
            showRowCheckColumn: true,
            showAutoNoDataMessage: true,
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호",
            softRemoveRowMode: false,
        };

        AUIGrid.create(GRID.SEARCH, column, property);

        AUIGrid.bind(GRID.SEARCH, "cellDoubleClick", (event) => {
            const {item: user} = event;
            const selectedUsers = AUIGrid.getGridData(GRID.SELECTED);
            const selectedUserIdList = AUIGrid.getRowsByValue(GRID.SELECTED, "userId", user.userId);
            if (selectedUserIdList.length > 0) {
                alert("이미 선택된 기술 책임자입니다.");
                return;
            }
            if (selectedUsers.length >= 2) {
                alert("기술 책임자를 2명만 선택할 수 있습니다.");
                return;
            }
            addUserToSelectGrid(user);
        });
    }

    function createRs0104PSelectGrid() {
        const GRID = {
            SEARCH: "#grid01-rs0104P",
            SELECTED: "#grid02-rs0104P",
        };

        const column = [{
            dataField: "userCd",
            headerText: "userCd",
            visible: false,
        }, {
            dataField: "rsfcSe",
            headerText: "rsfcSe",
            visible: false,
        }, {
            dataField: "rsfcNm",
            headerText: "rsfcNm",
            visible: false,
        }, {
            dataField: "userId",
            headerText: "아이디",
            visible: true,
        }, {
            dataField: "userNm",
            headerText: "성명",
            visible: true,
        }];

        const property = {
            selectionMode: "singleRow",
            showRowCheckColumn: true,
            showAutoNoDataMessage: true,
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호",
            softRemoveRowMode: false,
        };

        AUIGrid.create(GRID.SELECTED, column, property);
        AUIGrid.bind(GRID.SELECTED, "cellDoubleClick", (event) => {
            const {rowIndex} = event;
            AUIGrid.removeRow(GRID.SELECTED, rowIndex);
        });
    }

    async function getRs0104PSearchGridData() {
        const url = "/rs/selectRs0104P.lims";
        const param = $("#rs0104P-searchForm").serializeFormJSON();
        return fnAjaxAction2(url, JSON.stringify(param), "POST");
    }

    function addUserToSelectGrid(user) {
        const GRID = {
            SEARCH: "#grid01-rs0104P",
            SELECTED: "#grid02-rs0104P",
        };
        AUIGrid.addRow(GRID.SELECTED, [user], "last");
    }

    function hasDuplicateUserOnSelectedGrid(userIdToAdd) {
        const GRID = {
            SEARCH: "#grid01-rs0104P",
            SELECTED: "#grid02-rs0104P",
        };
        const duplicateUsers = AUIGrid.getRowsByValue(GRID.SELECTED, "userId", [userIdToAdd]);
        return duplicateUsers.length > 0;
    }
</script>