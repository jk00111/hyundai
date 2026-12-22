<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    //칼럼 레이아웃 작성
    $(document).ready(() => {
        fnDatePickerImg("datepicker1");
        fnDatePickerImg("datepicker2");
        fnDatePickerImg("datepicker3");
        fnDatePickerImg("datepicker4");
        $('#datepicker1').val(fnGetToday(1, 0));
        $('#datepicker2').val(fnGetToday(0, 0));
        $('#datepicker3').val(fnGetToday(0, 0));

        initGrid();
        initGrid02();
        btnEvent();
        initFile();
        setYear();
        $('#im03BtnSearch').click();
    });

    function setYear() {
        var d = new Date();
        var year = d.getFullYear() + 1;
        var month = (d.getMonth() + 1).toString();
        var date = d.getDate().toString();
        if (month.length == 1) {
            month = '0' + month;
        }
        if (date.length == 1) {
            date = '0' + date;
        }
        var nextYear = year + '-' + month + '-' + date;
        $('#datepicker4').val(nextYear);
    };

    // 그리드 초기세팅
    function initGrid() {
        gridId = "#grid_wrap";
        gData = AUIGrid.getGridData(gridId);
        var columnLayout = [
            {dataField: "intmMngNo", headerText: "장비관리번호", width: 100},
            {dataField: "intmNm", headerText: "장비명", width: 200},
            {dataField: "intmBuyDt", headerText: "장비구입일자", width: 100},
            {
                dataField: "seInstYn", headerText: "구분_시험검사장비", visible: false,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value == "Y") {
                        return "YES";
                    } else if (value == "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {
                dataField: "seKolasYn", headerText: "구분_KOLAS장비", visible: false,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value == "Y") {
                        return "YES";
                    } else if (value == "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {
                dataField: "seEtcYn", headerText: "구분_기타", visible: false,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value == "Y") {
                        return "YES";
                    } else if (value == "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {dataField: "intmIdx", headerText: "intmIdx", visible: false},
            {dataField: "prvdEntpNm", headerText: "공급업체명", width: 140},
            {dataField: "prvdEntpTel", headerText: "기기일련번호", width: 140},
            {
                dataField: "limitDt", headerText: "교정임박",

                styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {

                    if (value == "Y") {

                        return "my-cell-style1";
                    }
                    return;
                }
            },
            {dataField: "buyPrice", headerText: "구입가격", dataType: "numeric"},
            {dataField: "realm", headerText: "분야용도"},
            {dataField: "mngChrgId", headerText: "관리담당자"},
            {
                dataField: "pofrYn", headerText: "교정대상", width: 140,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value == "Y") {
                        return "YES";
                    } else if (value == "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {
                dataField: "useYn", headerText: "사용여부", width: 140, visible: false,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value === "Y") {
                        return "YES";
                    } else if (value === "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {
                dataField: "testUseYn", headerText: "실험결과사용여부", width: 140, visible: false,
                labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                    if (value == "Y") {
                        return "YES";
                    } else if (value == "N") {
                        return "NO";
                    }
                    return value;
                }
            },
            {dataField: "chngId", headerText: "등록자"},
            {
                dataField: "chngDate", headerText: "등록일",
                visible: false
            }
        ];

        // 실제로 #grid_wrap 에 그리드 생성
        myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
            selectionMode: "multipleCells",
            height: gridHeight("grid_wrap"),
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호"
        });
        AUIGrid.bind("#grid_wrap", "selectionChange", function (event) {
            var selectedItems = event.selectedItems;
            var rowInfo = selectedItems[0];
            fn_form_bind("saveForm", rowInfo.item);

            var intmIdx = saveForm.intmIdx.value;
            fn_search_grid_data("im/pofrSelect.lims", "#grid_wrap02", {intmIdx: intmIdx});
            $('#saveForm')[0].reset();
            saveForm.intmIdx.value = intmIdx;

            FileObj.reset();
        });

        //엔터조회 이벤트
        fn_Enter_Search("SearchForm", "im03BtnSearch");


    }

    function initGrid02() {
        var columnLayout = [{
            dataField: "datepicker3",
            headerText: "교정일자",
            width: 140
        }, {
            dataField: "datepicker4",
            headerText: "차기교정일자",
            width: 140
        }, {
            dataField: "pofrInst",
            headerText: "교정기관"
        }, {
            dataField: "pofrYn",
            headerText: "교정여부",
            width: 100,
        }, {
            dataField: "chngId",
            headerText: "등록자",
            width: 140
        }, {
            dataField: "chngDate",
            headerText: "등록일",
            width: 140,
            visible: false
        }, {
            dataField: "fileId",
            headerText: "파일id",
            width: 140,
            visible: false,
        }];

        // 실제로 #grid_wrap 에 그리드 생성
        myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
            selectionMode: "multipleCells",
            height: gridHeight("grid_wrap02"),
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호"
        });
        AUIGrid.bind("#grid_wrap02", "selectionChange", function (event) {
            var selectedItems = event.selectedItems;
            var rowInfo = selectedItems[0];
            fn_form_bind("saveForm", rowInfo.item);

            FileObj.reset();
            initFile();
        });
    }

    function btnEvent() {
        //검색
        $('#im03BtnSearch').click(function () {
            fn_search_grid("im/intmSelect.lims", "SearchForm", "#grid_wrap");

        });

        //추가
        $('#im03BtnNew').click(function () {
            //$('#saveForm')[0].reset();
            $('#datepicker3').val(fnGetToday(0, 0));
            //AUIGrid.setGridData("#grid_wrap02",[]);
            setYear();

            saveForm.pofrSeq.value = '';
            saveForm.pofrInst.value = '';
            saveForm.fileId.value = '';
            FileObj.reset();
            $('#fileManageDiv').find("#fileCount").text('0');
        });

        //저장
        $('#im03BtnSave').click(function () {
            if (saveForm.intmIdx.value == "") {
                alert("장비를 선택해주세요.");
                return;
            }
            if (formValidationCheck("saveForm")) {
                return;
            } else {
                var data = $("#saveForm").serializeFormJSON();
                FileObj.startUpload();
                var saveType = fnAjaxAction("im/pofrSave.lims", data);
                if (saveType > 0) {
                    alert('저장이 완료되었습니다.');
                }
                var intmIdx = saveForm.intmIdx.value;
                fn_search_grid_data("im/pofrSelect.lims", "#grid_wrap02", {intmIdx: intmIdx});
                $('#saveForm')[0].reset();
                saveForm.intmIdx.value = intmIdx;
                $('#datepicker3').val(fnGetToday(0, 0));
                setYear();
                FileObj.reset();
                $('#im03BtnNew').click();
            }
        });
        //삭제
        $('#im03BtnDelete').click(function () {
            if (saveForm.repaSeq.value == "") {
                alert("삭제하실 수선 목록을 선택해주세요.");
                return;
            }
            if (!confirm("삭제하시겠습니까?"))
                return;
            var data = $("#saveForm").serializeFormJSON();
            var saveType = fnAjaxAction("im/repaDelete.lims", data);
            if (saveType > 0) {
                alert('삭제가 완료되었습니다.');
            }
            var intmIdx = saveForm.intmIdx.value;
            fn_search_grid_data("im/repaSelect.lims", "#grid_wrap02", {intmIdx: intmIdx});
            $('#saveForm')[0].reset();
            saveForm.intmIdx.value = intmIdx;
            $('#datepicker3').val(fnGetToday(0, 0));
        });
    }

    function initFile() {
        var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
        FileOptions.autoSubmit = false;
        FileObj = $("#fileuploader").uploadFile(FileOptions);
    }
</script>
<div id="im01Div">
    <article class="subConStit">

        <h6>장비목록</h6>

        <div class="tbBtnBox">
            <button id="im03BtnSearch" class="tbBtn">조회</button>
        </div>

    </article>
    <form id="SearchForm" name="SearchForm">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="wd12p">장비관리번호</th>
                <td>
                    <input type="text" id="intmMngNo" name="intmMngNo" class="wd100p"/>
                </td>
                <th class="wd12p">장비명</th>
                <td>
                    <input type="text" id="intmNm" name="intmNm" class="wd100p"/>
                </td>
                <th class="wd10p">사용여부</th>
                <td>
                    <input type="radio" id="useA" name="useYn" value="A"> 전체
                    <input type="radio" id="useY" name="useYn" value="Y" checked> 사용
                    <input type="radio" id="useN" name="useYn" value="N"> 폐기
                </td>
            </tr>
            <tr>
                <th>공급업체명</th>
                <td>
                    <input type="text" id="prvdEntpNm" name="prvdEntpNm" class="wd100p"/>
                </td>
                <th>장비구입일자</th>
                <td>
                    <input type="checkbox" id="intmBuyDt" name="intmBuyDtCk"/>
                    <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
                </td>
                <th>교정대상</th>
                <td>
                    <input type="radio" id="pofrA" name="pofrYn" value="A"> 전체
                    <input type="radio" id="pofrY" name="pofrYn" value="Y" checked> Yes
                    <input type="radio" id="pofrN" name="pofrYn" value="N"> No
                </td>
            </tr>
            <tr>
                <th>분야용도</th>
                <td>
                    <input type="text" id="realm" name="realm" class="wd100p"/>
                </td>
                <th>기기일련번호</th>
                <td>
                    <input type="text" id="prvdEntpTel" name="prvdEntpTel" class="wd100p"/>
                </td>
                <th>관리담당자</th>
                <td>
                    <input type="text" id="mngChrgId" name="mngChrgId" class="wd100p"/>
                </td>
            </tr>
        </table>
    </form>

    <div id="grid_wrap" class="gridResize "></div>

    <article class="subConStit">
        <h6>장비 교정 목록</h6>
        <div class="tbBtnBox">
            <button id="im03BtnNew" class="tbBtn">추가</button>
        </div>
    </article>
    <div id="grid_wrap02" class="gridResize "></div>

    <div class="sub_blue_01 " id="detailDiv">

        <article class="subConStit">
            <h6>교정 상세정보</h6>
        </article>

        <form id="saveForm">
            <input type="hidden" id="fileId" name="fileId">
            <input type="hidden" id="fileSe" name="fileSe" value="IM03">
            <input type="hidden" id="intmIdx" name="intmIdx"/>
            <input type="hidden" id="pofrSeq" name="pofrSeq"/>
            <input type="hidden" id="createId" name="createId" value="${session.userId}"/>
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th class="ensTh wd10p">교정기관</th>
                    <td>
                        <input type="text" id="pofrInst" name="pofrInst" class="wd100p inputCheck"/>
                    </td>
                    <th class="wd9p">교정 일자</th>
                    <td>
                        <div class="dateBox dateBox3"><input type="text" id="datepicker3" name="datepicker3"/></div>
                    </td>
                    <th class="wd12p">차기 교정 일자</th>
                    <td>
                        <div class="dateBox dateBox4"><input type="text" id="datepicker4" name="datepicker4"/></div>
                    </td>
                </tr>
                <tr>
                    <th class="wd10p">교정 여부</th>
                    <td>
                        <label>
                            <input type="radio" id="pofrY2" name="pofrYn" value="Y">&nbsp;Yes
                        </label>
                        <label>
                            <input type="radio" id="pofrN2" name="pofrYn" value="N">&nbsp;No
                        </label>
                    </td>
                    <th class="wd10p"><label for="etc">비고</label></th>
                    <td colspan="3">
                        <input id="etc" name="etc" maxlength="333" class="wd100p"></input>
                    </td>
                </tr>
                <tr>
                    <th>첨부파일</th>
                    <td colspan="5">
                        <div id="fileManageDiv">
                            <div id="fileuploader">파일추가</div>
                            <div id="fileuploaderOutput"></div>

                        </div>
                    </td>
                </tr>

            </table>
        </form>
        <article class="subConStit">
            <div class="tbBtnBox">
                <button type="submit" id="im03BtnSave" class="tbBtn">저장</button>
                <button id="im03BtnDelete" class="tbBtn">삭제</button>
            </div>
        </article>
    </div>
</div>
