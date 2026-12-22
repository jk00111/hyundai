<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE HTML>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
    <title>수검자 관리</title>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>"/>

    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>"/>
    <script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            //점명 콤보
            var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P05"});
            jsonComboForm("brofc", "${sc01VO.brofc}", null, "sc0102Pform", brofcLst);

            initGridSc0102P();
            initGridBtnEvent();

            setEventOnUserSelectDiv();

            if (!fnIsEmpty("${sc01VO.brofc}"))
                searchGridSc0102P();
        });

        function initGridSc0102P() {
            //칼럼 레이아웃 작성
            var columnLayout = [{
                dataField: "userId",
                headerText: "사용자아이디",
                width: "25%",
                style: "tbLft"
            }, {
                dataField: "userNm",
                headerText: "사용자명"
            }];
            var auiGridProps = {
                // singleRow 선택모드
                selectionMode: "singleRow",
                showRowCheckColumn: true,
                noDataMessage: "조회 목록이 없습니다.",
                rowNumHeaderText: "번호",
                softRemoveRowMode: false,
            }
            // 실제로 #grid_brand_pop 에 그리드 생성
            AUIGrid.create("#grid_sc0102P", columnLayout, auiGridProps);
            AUIGrid.create("#grid02_sc0102P", columnLayout, auiGridProps);
        }

        //조회
        function searchGridSc0102P() {
            fn_search_grid("selectChekUserList.hdwp", "sc0102Pform", "#grid_sc0102P");
        }

        function initGridBtnEvent() {
            const GRID = {
                USER: "#grid_sc0102P",
                SELECTED_USER: "#grid02_sc0102P",
            };

            //조회
            $('#sc0102Pbtn01').click(function () {
                searchGridSc0102P();
            });
            //선택
            $('#sc0102Pbtn02').click(() => {
                const checkedItems = AUIGrid.getGridData(GRID.SELECTED_USER);
                let checkedUserId = [];
                let checkedUserNm = [];
                checkedItems.forEach((element) => {
                    checkedUserId.push(element.userId);
                    checkedUserNm.push(element.userNm);
                })

                const returnValue = {userId: checkedUserId.join(','), userNm: checkedUserNm.join(', ')};
                window.opener.getUserReturnValue(returnValue);
                window.close();
                /*
                var checkedItems = AUIGrid.getCheckedRowItems("#grid_sc0102P");
                if (!checkedItems) {
                    alert('선택된 행이 없습니다.');
                } else {
                    var checkedUserId = [];
                    var checkedUserNm = [];
                    checkedItems.forEach(function (element) {
                        checkedUserId.push(element.item.userId);
                        checkedUserNm.push(element.item.userNm);
                    })

                    var returnValue = {userId: checkedUserId.join(','), userNm: checkedUserNm.join(', ')};
                    window.opener.getUserReturnValue(returnValue);
                    window.close();
// 			var returnValue = {userId:selectedItems[0].item.userId,userNm:selectedItems[0].item.userNm};
                }
                */
            });
            //엔터조회 이벤트
            fn_Enter_Search("sc0102Pform", "sc0102Pbtn01");
        }

        // 수검자 선택 관련 이벤트 설정
        function setEventOnUserSelectDiv() {
            const GRID = {
                USER: "#grid_sc0102P",
                SELECTED_USER: "#grid02_sc0102P",
            };
            // > 버튼 클릭 -> 수검자 추가
            document.querySelector("#select1").addEventListener("click", () => {
                const checkedRows = AUIGrid.getCheckedRowItems(GRID.USER);
                if (checkedRows.length < 1) {
                    alert("추가할 수검자를 체크해 주세요.");
                    return;
                }
                checkedRows.forEach((row) => {
                    const {item} = row;
                    addUserToGrid2(item);
                })
            });

            // 수검자 그리드 셀 더블 클릭 -> 수검자 추가
            AUIGrid.bind(GRID.USER, "cellDoubleClick", (event) => {
                const {item} = event;
                const {userId, userNm} = item;
                const selectedUser = {userId, userNm};
                addUserToGrid2(selectedUser);
            });

            // < 버튼 클릭 -> 선택된 수검자 삭제
            document.querySelector("#select1back").addEventListener("click", () => {
                const checkedRows = AUIGrid.getCheckedRowItems(GRID.SELECTED_USER);
                if (checkedRows.length < 1) {
                    alert("삭제할 수검자를 체크해 주세요.");
                    return;
                }
                AUIGrid.removeCheckedRows(GRID.SELECTED_USER);
            });
        }

        function addUserToGrid2(selectedUser) {
            const GRID = {
                USER: "#grid_sc0102P",
                SELECTED_USER: "#grid02_sc0102P",
            };

            if (hasSelectedUser(selectedUser)) {
                alert("이미 선택된 수검자입니다.");
                return;
            }

            AUIGrid.addRow(GRID.SELECTED_USER, [selectedUser], "last");
        }

        function hasSelectedUser(selectedUser) {
            const GRID = {
                USER: "#grid_sc0102P",
                SELECTED_USER: "#grid02_sc0102P",
            };
            const {userId} = selectedUser;
            const existedUsers = AUIGrid.getRowsByValue(GRID.SELECTED_USER, "userId", [userId]);
            return existedUsers.length > 0;
        }
    </script>
</head>

<body>
<div class="subPopInner subPopInner01">
    <article class="subConStit">
        <h6>수검자 선택</h6>
        <div class="tbBtnBox">
            <button id="sc0102Pbtn01" class="tbBtn">조회</button>
            <button id="sc0102Pbtn02" class="tbBtn">입력</button>
        </div>
    </article>

    <form id="sc0102Pform" name="sc0102Pform" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th><label for="brofc">점 명</label></th>
                <td>
                    <select id="brofc" name="brofc" class="wd130"></select>
                </td>
                <th><label for="userNm">수검자 명</label></th>
                <td>
                    <input type="text" id="userNm" name="userNm"/>
                </td>
            </tr>
        </table>
    </form>

    <div style="float:left;width:45%">
        <article class="subConStit">
            <h6>수검자 목록</h6>
        </article>
        <div id="grid_sc0102P" class="w100p"></div>
    </div>

    <div style="float:left; width:5%; margin-left:5px; margin-right:5px; margin-top: 150px;">
        <div id="tbBtnBox">
            <div>
                <div id="select1" class="raBtn" style="margin-left: 10px;">></div>
            </div>
            <br>
            <div>
                <div id="select1back" class="raBtn" style="margin-left: 10px;"><</div>
            </div>
        </div>
    </div>

    <div style="float:left;width:45%">
        <article class="subConStit">
            <h6>선택된 수검자 목록</h6>
        </article>
        <div id="grid02_sc0102P" class="w100p"></div>
    </div>
</div>
</body>