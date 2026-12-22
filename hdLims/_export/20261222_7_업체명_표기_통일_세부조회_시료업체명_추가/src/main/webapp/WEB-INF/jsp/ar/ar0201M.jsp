<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    .my-row-style {
        background: #66ff66;
        color: #000;
    }

    .aui-grid-row-num-column {
        background: #ffffff;
    }

    .my-row-style-2 {
        background: #ff96ff;
        color: #000;
    }
</style>
<div id="subWrap">
    <article class="subConStit">
        <h6>접수 목록</h6>
        <div class="tbBtnBox">
            <button type="button" id="ar02MBtn01" class="tbBtn">조회</button>
        </div>
    </article>

    <form id="ar0101SearchForm" name="ar0101SearchForm" onsubmit="return false;">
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
    $(document).ready(() => {
        var data = {
            preCode: "labDept",
            list: [{
                preCode: "L01"
            }, {
                preCode: "L02"
            }, {
                preCode: "L03"
            }]
        };

        const codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

        initSearch(codeList);
        initGrid();
        initEvent();

        $('#ar02MBtn01').click();
    });

    function initSearch(codeList) {
        fnDatePickerImg("reqDtStr");
        fnDatePickerImg("reqDtEnd");
        $('#ar0101SearchForm').find('#reqDtStr').val(fnGetToday(2, 0));
        $('#ar0101SearchForm').find('#reqDtEnd').val(fnGetToday(-1, 0));

        const reqSe1Lst = getCodeList(codeList, "L01"); //의뢰구분1_L01
        const reqSe2Lst = getCodeList(codeList, "L02"); //의뢰구분2_L02
        const reqSe3Lst = getCodeList(codeList, "L03"); //의뢰구분3_L03
        const reqDeptLst = getCodeList(codeList, "labDept"); //의뢰부서

        //ajaxComboForm("reqDept", "L05", "null", "CHOICE", "ar0101SearchForm");
        jsonComboForm("reqSe1", "ALL", "ALLNAME", "ar0101SearchForm", reqSe1Lst);
        jsonComboForm("reqSe2", "ALL", "ALLNAME", "ar0101SearchForm", reqSe2Lst);
        jsonComboForm("reqSe3", "ALL", "ALLNAME", "ar0101SearchForm", reqSe3Lst);
        jsonComboForm("reqDept", "CHOICE", null, "ar0101SearchForm", reqDeptLst);
    }

    function initGrid() {
        const columnLayout = [{
            dataField: "reqNo",
            headerText: "의뢰번호",
            width: 80
        }, {
            dataField: "reqSe1Nm",
            headerText: "대분류",
            width: "7%"
        }, {
            dataField: "reqSe2Nm",
            headerText: "중분류",
            width: "7%"
        }, {
            dataField: "reqSe3Nm",
            headerText: "소분류",
            width: "7%"
        }, {
            dataField: "reqTitle",
            headerText: "의뢰제목",
            style: 'tbLft'
        }, {
            dataField: "reqStateNm",
            headerText: "진행상황",
            width: 80
        }, {
            dataField: "reqDt",
            headerText: "의뢰일자",
            width: 80
        }, {
            dataField: "sampleArivDt",
            headerText: "시료도착일",
            width: 80
        }, {
            dataField: "reqDeptNm",
            headerText: "의뢰부서",
            width: "12%",
            style: "tbLft"
        }, {
            dataField: "reqUserNm",
            headerText: "의뢰자",
            width: 80
        }, {
            dataField: "entpNm",
            headerText: "의뢰업체명",
            width: "7%",
            style: "tbLft"
        }, {
            dataField: "cnt",
            headerText: "배정완료",
            visible: false
        }];

        //현재 날짜 가져오기
        function today() {
            var date = new Date();

            var year = date.getFullYear();
            var month = date.getMonth() + 1; // 0부터 시작하므로 1더함 더함
            var day = date.getDate();

            if (("" + month).length === 1) {
                month = "0" + month;
            }
            if (("" + day).length === 1) {
                day = "0" + day;
            }
            return ("" + year + month + day);
        }

        var getDate = today();//오늘 날짜 가져오기

        //날짜에서 - 제거
        function unSet(n) {
            n = String(n);
            return n.replace(/[\-]+/g, '');
        }

        AUIGrid.create("#gridL_wrap", columnLayout, { //시료 그리드
            selectionMode: "multipleCells",// 선택모드 (기본값은 singleCell 임)
            triggerSelectionChangeOnCell: true,
            showRowCheckColumn: false,// 체크박스 표시 설정
            rowNumHeaderText: "번호",
            noDataMessage: "조회 목록이 없습니다.",
            height: gridHeight("gridL_wrap"),
            rowStyleFunction: function (rowIndex, item) {
                var termY = unSet(today()).substr(0, 4) - unSet(item.reqDt).substr(0, 4);//현재 년 - 의뢰일자 년
                var termM = unSet(today()).substr(4, 2) - unSet(item.reqDt).substr(4, 2);//현재 월 - 의뢰일자 월
                var termD = unSet(getDate).substr(6, 2) - unSet(item.reqDt).substr(6, 2);//현재 일 - 의뢰일자 일
                var cnt = item.cnt; //실험배정완료한 부서 카운트용
                if (termM < 0) {
                    termY -= 1;
                    termM = termM + 12;
                }

                var reqY = unSet(item.reqDt).substr(0, 4);//의뢰일자 년도
                var day = unSet(item.reqDt).substr(4, 2);
                if (termD < 0) {
                    switch (day) {
                        case "01":
                            termD = termD + 31;
                            break;
                        case "02"://윤년 계산
                            if (reqY % 4 == 0 && reqY % 100 != 0 || reqY % 400 == 0) {
                                termD = termD + 29;
                            } else {
                                termD = termD + 28;
                            }
                            break;
                        case "03":
                            termD = termD + 31;
                            break;
                        case "04":
                            termD = termD + 30;
                            break;
                        case "05":
                            termD = termD + 31;
                            break;
                        case "06":
                            termD = termD + 30;
                            break;
                        case "07":
                            termD = termD + 31;
                            break;
                        case "08":
                            termD = termD + 31;
                            break;
                        case "09":
                            termD = termD + 30;
                            break;
                        case "10":
                            termD = termD + 31;
                            break;
                        case "11":
                            termD = termD + 30;
                            break;
                        default :
                            termD = termD + 31;
                            break;
                    }
                    termM -= 1;
                }
                //실험배정 한 부서라도 완료시 그리드 행 색깔 변경
                if (cnt > 0) {
                    return "my-row-style-2";
                }
                //의뢰일자 이틀이상 경과시 그리드 행 색깔 변경
                if (termY > 0 || termM > 0 || termD >= 2) {
                    return "my-row-style";
                }
            }
        });

        AUIGrid.bind("#gridL_wrap", "cellDoubleClick", (event) => {
            var items = event.item; // 선택 아이템들
            if (items.length <= 0 || items.length > 1) {
                return;
            }
            $('#subTab_sub2').removeClass("active").addClass("active");
            $('#subTab_menu2').click();
            fnViewPage("/ar/ar0201I.lims", "subTab_sub2", {reqNo: items.reqNo});
        });
        fn_Enter_Search("ar0101SearchForm", "ar02MBtn01");
    }

    function initEvent() {
        //조회
        $('#ar02MBtn01').click(() => {
            var str = $('#ar0101SearchForm').serializeFormJSON();
            str.srcMenuCd = '010200';
            fn_search_grid_data("/ar01/selectListReq.lims", "#gridL_wrap", str);
        });
    }
</script>
