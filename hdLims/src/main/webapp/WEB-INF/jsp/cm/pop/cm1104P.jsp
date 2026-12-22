<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<section class="popupWrap">
    <!-- 팝업 wrap 시작 -->
    <!-- 팝업 시작 -->
    <div class="popup popContent wd60p">
        <!-- 팝업 내부 컨텐츠 시작 -->
        <div id="popContent">
            <article class="subConStit">
                <h6>연구소 사용자 조회</h6>
                <div class="tbBtnBox">
                    <button type="button" id="cm1104PBtn01" class="tbBtn">조회</button>
                </div>
            </article>
            <form id="searchForm" name="searchForm">
                <table class="tb02 mgT10 mgB20">
                    <tr>
                        <th><label for="userNm">사용자명</label></th>
                        <td>
                            <input type="text" id="userNm" name="userNm" class="wd80p onEnterInput"/>
                        </td>
                    </tr>
                </table>
            </form>
            <article class="subConStit">
                <h6>연구소 사용자 목록</h6>
            </article>
            <div id="popGrid_wrap" class="gridResize wd100P"></div>
            <article class="subConStit">
                <h6>업무 대행 대상 선택</h6>
            </article>
            <form id="substForm" name="substForm">
                <table class="tb02 mgT10 mgB20">
                    <tr>
                        <th class="ensTh">
                            <label for="userNmInput">사용자명</label>
                        </th>
                        <td>
                            <input type="text" id="substNm" name="substNm" readonly/>
                            <input type="text" id="substId" name="substId" readonly/>
                        </td>
                        <th class="ensTh"><label for="substEndDt">종료 일자</label>
                        </th>
                        <td>
                            <div class="dateBox dateBox1">
                                <input type="text" id="substEndDt" name="substEndDt" readonly/>
                            </div>
                        </td>
                    </tr>
                </table>
            </form>

            <article class="subConStit">
                <div class="tbBtnBox">
                    <button type="button" id="cm1104PBtn02" class="tbBtn">적용</button>
                    <input type="reset" id="cm1104PBtn03" value="취소">
                </div>
            </article>
        </div>

        <!-- 팝업 내부 컨텐츠 끝 -->
    </div>
    <!-- 팝업 끝 -->

    <script type="text/javascript">
        $(document).ready(function () {
            fnDatePickerImg("substEndDt");
            initGrid();
            initEvent();
        });

        function initGrid() {
            const columnLayout = [{
                dataField: "userCd",
                headerText: "userCd",
                visible: false,
            }, {
                dataField: "userId",
                headerText: "사용자ID",
            }, {
                dataField: "labSeYn",
                headerText: "labSeYn",
                visible: false,
            }, {
                dataField: "labDeptCd",
                headerText: "labDeptCd",
                visible: false,
            }, {
                dataField: "userNm",
                headerText: "사용자명",
            }];

            const properties = {};

            AUIGrid.create("#popGrid_wrap", columnLayout, properties);

            AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function (event) {
                const {userNm, userId} = event.item;
                document.querySelector("#substNm").value = userNm;
                document.querySelector("#substId").value = userId;
            });
        }

        function initEvent() {
            //조회
            document.querySelector("#cm1104PBtn01").addEventListener("click", () => {
                fn_search_grid("/cm/selectListLabUser.lims", "searchForm", "#popGrid_wrap");
            });

            // 적용
            document.querySelector("#cm1104PBtn02").addEventListener("click", () => {
                if (notValidated()) {
                    return;
                }
                saveSubst().then(() => {
                    alert("적용되었습니다.");
                    document.querySelector("#cm1104PBtn03").click();
                    window.location.reload();
                });
            });

            document.querySelector(".onEnterInput").addEventListener("keydown", (event) => {
                const {code} = event;
            });

        }

        function notValidated() {
            const substId = document.querySelector("#substId").value;
            if (!substId) {
                alert("업무대행자를 선택해 주세요.");
                return true;
            }
            const substEndDt = document.querySelector("#substEndDt").value;
            if (!substEndDt) {
                alert("업무 대행 종료 일자를 선택해 주세요.");
                return true;
            }
            return false;
        }

        function getParam() {
            const substId = document.querySelector("#substId").value;
            const substNm = document.querySelector("#substNm").value;
            const substEndDt = document.querySelector("#substEndDt").value;
            const outYn = "Y";
            return JSON.stringify({substId, substNm, substEndDt, outYn});
        }

        async function saveSubst() {
            const param = getParam();
            await fnAjaxAction2("mn/updateSubst.lims", param, 'POST');
        }
    </script>
    <!-- 팝업 wrap 끝 -->
</section>
