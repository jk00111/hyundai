<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    // 칼럼 레이아웃 작성
    $(document).ready(() => {
        fnDatePickerImg("datepicker1");
        fnDatePickerImg("datepicker2");
        fnDatePickerImg("beginDt");
        fnDatePickerImg("endDt");
        $('#datepicker1').val(fnGetToday(3, 0));
        $('#datepicker2').val(fnGetToday(0, 0));
        $('#beginDt').val(fnGetToday(1, 0));
        $('#endDt').val(fnGetToday(0, 0));
        initGrid();
        initGrid02();
        initGrid03();
        btnEvent();
        initFile();
        $('#mg01BtnSearch').click();

        //진행상태
        var tkawyStateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: "P04"});
        jsonComboForm("tkawyState", "null", null, "searchForm", tkawyStateLst);
    });

    // 그리드 초기세팅
    function initGrid() {
        var columnLayout = [{
            dataField: "subject",
            headerText: "교육명",
            width: 200
        }, {
            dataField: "mngtInstNm",
            headerText: "주관처명",
            width: 140
        }, {
            dataField: "edcPlace",
            headerText: "교육장소",
            width: 140
        }, {
            dataField: "edcObj",
            headerText: "교육목적"
        }, {
            dataField: "inexIe",
            headerText: "구분",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (value === "E") {
                    return "외부";
                }
                if (value === "I") {
                    return "내부";
                }
                return value;
            }
        }, {
            dataField: "beginDt",
            headerText: "시작일"
        }, {
            dataField: "endDt",
            headerText: "종료일"
        }, {
            dataField: "tkawyState",
            headerText: "진행상태",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (value === "P04001") {
                    return "승인";
                }
                if (value === "P04002") {
                    return "반려";
                }
                if (value === "P04003") {
                    return "대결";
                }
                if (value === "P04004") {
                    return "대기";
                }
                return "";
            }
        }, {
            dataField: "chngId",
            headerText: "등록자"
        }, {
            dataField: "chngDate",
            headerText: "등록일",
            visible: false
        }, {
            dataField: "edmnIdx",
            headerText: "교육관리idx",
            visible: false
        }, {
            dataField: "content",
            headerText: "교육내용",
            visible: false
        }, {
            dataField: "aplp",
            headerText: "활용방안",
            visible: false
        }, {
            dataField: "tranYn",
            headerText: "전달유무"
        }, {
            dataField: "fileId",
            headerText: "파일id",
            visible: false
        }, {
            dataField: "apprId",
            headerText: "승인id",
            visible: false
        }];

        // 실제로 #grid_wrap 에 그리드 생성
        myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
            selectionMode: "multipleCells",
            height: gridHeight("grid_wrap"),
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호"
        });
        AUIGrid.bind("#grid_wrap", "selectionChange", (event) => {
            var selectedItems = event.selectedItems;
            var rowInfo = selectedItems[0];
            fn_form_bind("saveForm", rowInfo.item);

            var edmnIdx = saveForm.edmnIdx.value;
            fn_search_grid_data("mg/gmEdmnUserSelect.lims", "#grid_wrap02", {edmnIdx: edmnIdx}); //교육참여인원 목록조회

            var data = $("#saveForm").serializeFormJSON();
            if (!saveForm.apprId.value) {
                //	fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data); //결재포지션 디폴트
                fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data); //결재포지션 디폴트
            } else if (!!saveForm.apprId.value) {
                fn_search_grid_data("/mg/apprGmSelect.lims", "#grid_wrap03", data);	//등록이 아닐경우 결재라인 가져옴
            }

            FileObj.reset();
            initFile();

            btnEdmnSave.style.display = "none";
            btnEdmnModify.style.display = "";
        });
    }

    function initGrid02() {
        var columnLayout = [{
            dataField: "userCd",
            headerText: "사용자코드",
            width: 50,
            visible: false
        }, {
            dataField: "userNm",
            headerText: "참여자"
        }];

        // 실제로 #grid_wrap 에 그리드 생성
        myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
            selectionMode: "multipleCells",
            triggerSelectionChangeOnCell: true,
            softRemoveRowMode: false,
            showRowCheckColumn: true,
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호"
        });
    }

    function initGrid03() {
        var apprName = fnAjaxAction("mg/apprNameList.lims");
        var columnLayout = [{
            dataField: "rsfcNm",
            headerText: "직책",
            width: 180,
            editable: false
        }, {
            dataField: "apprUserId",
            headerText: "승인자명",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (item.prosState === "P04001" || item.prosState === "P04003") {
                    return item.userNm;
                }
                var retStr = "";
                for (var i in apprName) {
                    if (apprName[i]["code"] == value) {
                        retStr = apprName[i]["codeName"];
                        break;
                    }
                }
                return !retStr ? value : retStr;
            },
            editRenderer: {
                type: "DropDownListRenderer",
                showEditorBtnOver: true, // 마우스 오버 시 에디터버턴 보이기
                list: apprName,
                keyField: "code", // key 에 해당되는 필드명
                valueField: "codeName" // value 에 해당되는 필드명
            }
        }, {
            dataField: "substId",
            headerText: "대결자명",
            editable: false,
            visible: false
        }, {
            dataField: "rtnReas",
            headerText: "효과성평가",
            editable: false
        }, {
            dataField: "apprDt",
            headerText: "승인일자",
            editable: false
        }, {
            dataField: "prosState",
            headerText: "진행상태",
            editable: false,
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                if (value === "P04001") {
                    return "승인";
                }
                if (value === "P04002") {
                    return "반려";
                }
                if (value === "P04003") {
                    return "승인";
                }
                if (value === "P04004") {
                    return "대기";
                }
                return value;
            }
        }];

        // 실제로 #grid_wrap 에 그리드 생성
        myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
            selectionMode: "multipleCells",
            editable: true,
            triggerSelectionChangeOnCell: true,
            softRemoveRowMode: false,
            showRowCheckColumn: true,
            noDataMessage: "표시할 내용이 없습니다.",
            rowNumHeaderText: "번호",
            height: 132
        });
    }

    function btnEvent() {
        $('#btnApprReset').click(() => {
            var data = $("#saveForm").serializeFormJSON();
            fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data); //결재포지션 디폴트
        });

        // 승인요청
        $('#btnAppr').click(() => {
            if (!confirm("승인요청 하시겠습니까?")) {
                return;
            }
            if (!saveForm.edmnIdx.value) {
                alert("교육 목록을 선택해주세요.");
                return;
            }
            if (saveForm.tkawyState.value !== "P04005" && saveForm.tkawyState.value !== "P04002") {
                alert("결재가 완료되었거나 진행중입니다.");
                return;
            }
            // 참여인원 필수 확인: 화면 그리드가 아니라 저장된 참여인원 기준으로 확인한다.
            var edmnUserLst = fnAjaxAction2("mg/gmEdmnUserSelect.lims", JSON.stringify({edmnIdx: saveForm.edmnIdx.value}), 'POST');
            if (!edmnUserLst || edmnUserLst.length < 1) {
                alert("참여인원을 1명 이상 등록하고 저장한 후 승인요청 해주세요.");
                return;
            }
            var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");

            var data = {};
            var data = $("#saveForm").serializeFormJSON();

            var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");
            if (checks.length < 1) {
                alert("결재 라인을 선택해주세요.");
                return;
            }
            for (var i = 0, len = checks.length; i < len; i++) {
                rowItem = checks[i];
                if (typeof rowItem.item.apprUserId == 'undefined') {
                    alert('승인자명을 선택해주세요');
                    return;
                }
            }

            if (checks.length > 0) {
                var gridData = [];
            }
            for (i in checks) {
                gridData.push({
                    apprUserId: checks[i].item.apprUserId,
                    rsfcNm: checks[i].item.rsfcNm
                });
            }
            data.gridData = gridData;

            /* var apprId = fnAjaxAction2("mg/gmEdmnApprSave.lims",JSON.stringify(data),'POST');
            data.apprId = apprId;
            var saveType = fnAjaxAction2("mg/gmEdmnApprDtlSave.lims",JSON.stringify(data),'POST');
            var saveType2 = fnAjaxAction2("mg/gmEdmnApprDtlPosSave.lims",JSON.stringify(data),'POST');
            var saveType3 = fnAjaxAction2("mg/gmEdmnApprIdSave.lims",JSON.stringify(data),'POST'); */

            /*2017-1-24 수정*/
            var apprId = fnAjaxAction2("mg/gmEdmnApprSave.lims", JSON.stringify(data), 'POST');

            if (apprId > 0) {
                alert('승인요청 되었습니다');
            }

            $('#mg01BtnSearch').click();
            $('#saveForm')[0].reset();
            $('#beginDt').val(fnGetToday(1, 0));
            $('#endDt').val(fnGetToday(0, 0));
            AUIGrid.setGridData("#grid_wrap02", []);

            btnEdmnSave.style.display = "";
            btnEdmnModify.style.display = "none";
        });

        // 연구원 추가
        $('#btnUserAdd').click(() => {
            var UserAddPop = new LayerPop('subWrap', '/cm/cm1102P.lims');
            UserAddPop.open();
        });

        // 연구원 삭제
        $('#btnUserDel').click(() => {
                var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");
                if (checkedItems.length <= 0) {
                    alert("체크된 항목이 없습니다.");
                    return;
                }
                AUIGrid.removeCheckedRows("#grid_wrap02");
            }
        );

        // 검색
        $('#mg01BtnSearch').click(() => {
            var data = $("#searchForm").serializeFormJSON();
            fn_search_grid_data("/mg/gmEdmnSelect.lims", "#grid_wrap", data); //교육목록조회
            fn_search_grid_data("/mg/posiitonSelectEdu.lims", "#grid_wrap03", data); //결재포지션 조회
        });

        // 추가
        $('#btnNewSave').click(() => {
            var data = $("#searchForm").serializeFormJSON();
            fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data);
            $('#saveForm')[0].reset();
            $('#beginDt').val(fnGetToday(1, 0));
            $('#endDt').val(fnGetToday(0, 0));
            AUIGrid.setGridData("#grid_wrap02", []);

            FileObj.reset();
            btnEdmnSave.style.display = "";
            btnEdmnModify.style.display = "none";
        });

        //삭제
        $('#btnEdmnDel').click(() => {
            if (!confirm("삭제하시겠습니까?")) {
                return;
            }

            // 진행상태 확인
            var strState = $("#tkawyState", "#saveForm").val();
            if (strState === 'P04001' || strState === 'P04003') {
                alert("결재가 교육 정보 입니다. 삭제할 수 없습니다.");
                return;
            }

            // key확인
            var strKey = $("#edmnIdx", "#saveForm").val();
            if (fnIsEmpty(strKey)) {
                alert("삭제할 데이터를 선택해 주세요.");
                return;
            }

            var rVal = fnAjaxAction2("mg/edmnDel.lims", JSON.stringify({edmnIdx: strKey}), 'POST');
            //fnAjaxAction("mg/edmnDel.lims", {edmnIdx:strKey})

            if (rVal > 0) {
                alert("삭제되었습니다.");
            }

            // reset..저장꺼 가져다 씀
            $('#mg01BtnSearch').click();
            $('#saveForm')[0].reset();
            $('#beginDt').val(fnGetToday(1, 0));
            $('#endDt').val(fnGetToday(0, 0));
            AUIGrid.setGridData("#grid_wrap02", []);

            btnEdmnSave.style.display = "";
            btnEdmnModify.style.display = "none";

            FileObj.reset();
        });

        // 저장
        $('#btnEdmnSave').click(() => {
            if (!confirm("저장하시겠습니까?")) {
                return;
            }
            if (formValidationCheck("saveForm")) {
                return;
            }
            var data = $("#saveForm").serializeFormJSON();
            FileObj.startUpload();
            var edmnIdx = fnAjaxAction2("mg/edmnSave.lims", JSON.stringify(data), 'POST');

            saveForm.edmnIdx.value = edmnIdx;
            var data = {};
            var data = $("#saveForm").serializeFormJSON();
            var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap02");
            var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap02");
            var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap02");

            if (addedRowItems03.length > 0) {
                data.addGridData03 = addedRowItems03;
            }
            if (editedRowItems03.length > 0) {
                data.updateGridData03 = editedRowItems03;
            }
            if (removedRowItems03.length > 0) {
                data.delGridData03 = removedRowItems03;
            }
            saveForm.edmnIdx.value = edmnIdx;
            var saveType = fnAjaxAction2("mg/edmnUserSave.lims", JSON.stringify(data), 'POST');
            //alert(JSON.stringify(data.edmnIdx));
            if (edmnIdx !== 0 || saveType !== 0) {
                alert('저장이 완료되었습니다.');
            }
            $('#mg01BtnSearch').click();
            $('#saveForm')[0].reset();
            $('#beginDt').val(fnGetToday(1, 0));
            $('#endDt').val(fnGetToday(0, 0));
            AUIGrid.setGridData("#grid_wrap02", []);

            btnEdmnSave.style.display = "";
            btnEdmnModify.style.display = "none";
            FileObj.reset();
        });

        // 수정
        $('#btnEdmnModify').click(() => {
            if (!confirm("저장하시겠습니까?")) {
                return;
            }
            if (saveForm.tkawyState.value !== "P04005" && saveForm.tkawyState.value !== "P04002") {
                alert("결재가 완료되었거나 진행중입니다.");
                return;
            }
            if (formValidationCheck("saveForm")) {
                return;
            }
            var data = $("#saveForm").serializeFormJSON();
            FileObj.startUpload();
            var saveType2 = fnAjaxAction2("mg/edmnModify.lims", JSON.stringify(data), 'POST');

            var data = {};
            var data = $("#saveForm").serializeFormJSON();
            var addedRowItems03 = AUIGrid.getAddedRowItems("#grid_wrap02");
            var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap02");
            var removedRowItems03 = AUIGrid.getRemovedItems("#grid_wrap02");

            if (addedRowItems03.length > 0) {
                data.addGridData03 = addedRowItems03;
            }
            if (editedRowItems03.length > 0) {
                data.updateGridData03 = editedRowItems03;
            }
            if (removedRowItems03.length > 0) {
                data.delGridData03 = removedRowItems03;
            }
            var saveType = fnAjaxAction2("mg/edmnUserSave.lims", JSON.stringify(data), 'POST');

            if (saveType !== 0 || saveType2 !== 0) {
                alert('저장이 완료되었습니다.');
            }
            $('#mg01BtnSearch').click();
            $('#saveForm')[0].reset();
            $('#beginDt').val(fnGetToday(1, 0));
            $('#endDt').val(fnGetToday(0, 0));
            AUIGrid.setGridData("#grid_wrap02", []);

            btnEdmnSave.style.display = "";
            btnEdmnModify.style.display = "none";
            FileObj.reset();
        });
    }

    function initFile() {
        var FileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
        FileOptions.autoSubmit = false;
        FileObj = $("#fileuploader").uploadFile(FileOptions);
    }

    function getReturnValueLab(data) {
        AUIGrid.addRow("#grid_wrap02", data, 'last');
    }
</script>
<div id="subWrap">
    <article class="subConStit">
        <h6>교육목록</h6>
        <div class="tbBtnBox">
            <button id="mg01BtnSearch" class="tbBtn">조회</button>
        </div>

    </article>
    <form id="searchForm">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="wd10p">교육명</th>
                <td>
                    <input type="text" id="subject" name="subject" class="wd100p"/>
                </td>
                <th>등록자</th>
                <td>
                    <input type="text" id="chngNm" name="chngNm" class="wd100p"/>
                </td>
                <th class="wd10p">시작일</th>
                <td>
                    <div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
                    <span class="mgL5 mgR5"> ~ </span>
                    <div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
                </td>
            </tr>
            <tr>
                <th>교육장소</th>
                <td>
                    <input type="text" id="ednPlace" name="ednPlace" class="wd100p"/>
                </td>
                <th>주관처 명</th>
                <td>
                    <input type="text" id="mngtInstNm" name="mngtInstNm" class="wd100p"/>
                </td>
                <th>구분</th>
                <td>
                    <label>
                        <input type="radio" id="inexIe" name="inexIe" value="A" checked> 전체
                    </label>
                    <label>
                        <input type="radio" id="inexIe" name="inexIe" value="E"> 외부교육
                    </label>
                    <label>
                        <input type="radio" id="inexIe" name="inexIe" value="I"> 내부교육
                    </label>
                </td>
            <tr>
                <th>교육목적</th>
                <td>
                    <input type="text" id="edcObj" name="edcObj" class="wd100p"/>
                </td>
                <th>진행상태</th>
                <td>
                    <select id="tkawyState" name="tkawyState" class="wd100p"> </select>
                </td>
                <th>구분2</th>
                <td>
                    <label>
                        <input type="radio" id="inexIe2" name="inexIe2" value="A"> 의무교육
                    </label>
                    <label>
                        <input type="radio" id="inexIe2" name="inexIe2" value="B"> 안전교육
                    </label>
                    <label>
                        <input type="radio" id="inexIe2" name="inexIe2" value="C"> 기타
                    </label>
                </td>
            </tr>
        </table>
    </form>

    <div id="grid_wrap" class="gridResize "></div>
    <article class="subConStit">
        <h6>결재 정보</h6>
        <div class="tbBtnBox">
            <button id="btnAppr" class="tbBtn">승인요청</button>
            <button id="btnApprReset" class="tbBtn">결재라인 초기화</button>
        </div>
    </article>
    <div id="grid_wrap03" class="gridResize"></div>

    <div style="float:left;width:78%">
        <article class="subConStit">
            <h6>교육 등록</h6>
            <div class="tbBtnBox">
                <button id="btnNewSave" class="tbBtn">추가</button>
                <button id="btnEdmnSave" class="tbBtn">저장</button>
                <button id="btnEdmnModify" class="tbBtn" style="display:none">저장</button>
                <button id="btnEdmnDel" class="tbBtn">삭제</button>
            </div>
        </article>
        <form id="saveForm">
            <input type="hidden" id="edmnIdx" name="edmnIdx">
            <input type="hidden" id="apprId" name="apprId">
            <input type="text" id="fileId" name="fileId" class="wd0p" style="display:none">
            <input type="hidden" id="fileSe" name="fileSe" value="MG04">
            <input type="hidden" id="createId" name="createId" value="${session.userId}"/>
            <input type="hidden" id="tkawyState" name="tkawyState"/>
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th class="ensTh">교육 명</th>
                    <td>
                        <input type="text" id="subject" name="subject" class="wd100p inputCheck"/>
                    </td>
                    <th>교육기간</th>
                    <td>
                        <div class="dateBox dateBox"><input type="text" id="beginDt" name="beginDt"/></div>
                        <span class="mgL5 mgR5"> ~ </span>
                        <div class="dateBox dateBox"><input type="text" id="endDt" name="endDt"/></div>
                    </td>
                </tr>
                <tr>
                    <th>주관처 명</th>
                    <td>
                        <input type="text" id="mngtInstNm" name="mngtInstNm" class="wd100p"/>
                    </td>
                    <th>교육장소</th>
                    <td>
                        <input type="text" id="edcPlace" name="edcPlace" class="wd100p"/>
                    </td>
                </tr>
                <tr>
                    <th rowspan="3">교육목적</th>
                    <td rowspan="3">
                        <textarea id="edcObj" name="edcObj" style="min-height:70px;"></textarea>
                    </td>
                    <th>구분</th>
                    <td>
                        <label>
                            <input type="radio" id="inexIe" name="inexIe" value="E" checked> 외부교육
                        </label>
                        <label>
                            <input type="radio" id="inexIe" name="inexIe" value="I"> 내부교육
                        </label>
                    </td>
                <tr>
                    <th>구분2</th>
                    <td>
                        <label>
                            <input type="radio" id="inexIe2" name="inexIe2" value="A"> 의무교육
                        </label>
                        <label>
                            <input type="radio" id="inexIe2" name="inexIe2" value="B"> 안전교육
                        </label>
                        <label>
                            <input type="radio" id="inexIe2" name="inexIe2" value="C"> 기타
                        </label>
                    </td>
                </tr>
                <tr>
                    <th>전달유무</th>
                    <td>
                        <label>
                            <input type="radio" id="tranYn" name="tranYn" value="Y" checked> 유
                        </label>
                        <label>
                            <input type="radio" id="tranYn" name="tranYn" value="N"> 무
                        </label>
                    </td>
                </tr>
                <tr>
                    <th class="hei9">교육내용</th>
                    <td colspan="3" class="hei9">
                        <textarea id="content" name="content" style="min-height:70px;"></textarea>
                    </td>
                </tr>
                <tr>
                    <th>활용방안</th>
                    <td colspan="3">
                        <textarea id="aplp" name="aplp" style="min-height:70px;"></textarea>
                    </td>
                </tr>
                <tr>
                    <th>첨부파일</th>
                    <td colspan="3">
                        <div id="fileManageDiv">
                            <div id="fileuploader">파일추가</div>
                            <div id="fileuploaderOutput"></div>
                        </div>
                    </td>
                </tr>
            </table>
        </form>
    </div>

    <div style="float:right; width:20%;min-height:100px;">
        <article class="subConStit">
            <h6>참여인원</h6>
            <div class="tbBtnBox">
                <button id="btnUserAdd" class="tbBtn">추가</button>
                <button id="btnUserDel" class="tbBtn">삭제</button>
            </div>
        </article>
        <div id="grid_wrap02" class="gridResize " style="min-height:380px;"></div>
    </div>
</div>
