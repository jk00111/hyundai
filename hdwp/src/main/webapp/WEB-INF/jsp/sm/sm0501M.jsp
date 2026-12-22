<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    .gd_w45p {
        width: 45%;
        float: left;
    }

    .gd_w45p:last-child {
        float: right;
    }

    .gd_w45p table {
        width: 100%;
    }

    .w10p {
        width: 10%;
        float: left;
        text-align: center;
        margin-top: 140px;
    }
</style>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>"/>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>"/>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>

<script type="text/javascript">
    var FileObj;
    //그리드 생성 후 해당 ID 보관 변수
    var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P05"});
    var brandTeamSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P06"});
    var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P07"});
    const saniGradeList = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P30"});

    $(document).ready(function () {
        var myGridID02;
        var myGridID03;
        var myGridID04;
        var myGridID05;
        var myGridID = initGrid();
        $("#detailDiv").hide();
        $("#detailHighLisk").hide();
        $("#detailHighLisk2").hide();
        initEvent(myGridID, myGridID02, myGridID03, myGridID04, myGridID05);

        //보기 권한 셋팅
        var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0101Mform');
        var startBrofc = "${session.brofc}";

        //조회조건
        jsonComboForm("brofcSearch", startBrofc, "NON", "brandMstSeachForm", returnValue.nbrofcLst);//점
        jsonComboForm("brandTeamSearch", "ALL", null, "brandMstSeachForm", brandTeamSeLst); //브랜드팀
        jsonComboForm("delYn1", "ALL", null, "brandMstSeachForm", [{code: "N", codeName: "사용"}, {
            code: "Y",
            codeName: "미사용"
        }]);

        jsonComboForm("brofc", "CHOICE", null, "detailForm", brofcLst); //점
        jsonComboForm("brandTeamSe", "CHOICE", null, "detailForm", brandTeamSeLst); //브랜드팀
        jsonComboForm("banKnd", "CHOICE", null, "detailForm", banKndLst); //영업점
        jsonComboForm("saniGrade", "CHOICE", null, "detailForm", saniGradeList); //영업점

        fnDatePickerImg("inDt");
        fnDatePickerImg("outDt");
        fnDatePickerImg("saniGradeDt");

        $('#sm05Btn01').click();

        // 점 담당일 경우 교육수료여부, 교육수료증만 수정가능
        const roleNo = Number('${session.roleNo}');
        if (roleNo == 17
            || roleNo === 21
            || roleNo === 27
            || roleNo === 23
            || roleNo === 8
            || roleNo === 9) {
            document.getElementById('sm05Btn02').style.display = 'none';
            document.getElementById('sm05Btn03').style.display = 'none';
            document.getElementById('sm05Btn05').style.display = 'none';
            document.getElementById('sm05Btn08').style.display = 'none';

            $('#brofcSearch').prop('disabled', true);``
            $('#brofc').prop('disabled', true);
            $('#brandTeamSe').prop('disabled', true);
            $('#banKnd').prop('disabled', true);
            $('#inDt').prop('disabled', true);
            $('#outDt').prop('disabled', true);
            $('#inDt').datepicker('option', 'disabled', true);
            $('#outDt').datepicker('option', 'disabled', true);
            $('#drtoprYn1').prop('disabled', true);
            $('#drtoprYn2').prop('disabled', true);
            $('#highRiskYn3').prop('disabled', true);
            $('#highRiskYn4').prop('disabled', true);
            $('#delYn3').prop('disabled', true);
            $('#delYn4').prop('disabled', true);
        }
    });

    function initFile() {
        var FileOptions = fileUploadOpt("detailForm", "fileId", "fileuploader");
        FileObj = $("#fileuploader").uploadFile(FileOptions);
    }

    //그리드 초기세팅
    function initGrid() {
        //칼럼 레이아웃 작성
        var columnLayout = [{
            dataField: "brandMstCd",
            headerText: "브랜드마스터코드",
            width: 110
        }, {
            dataField: "brofc",
            headerText: "점명",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(brofcLst, value);
            }
        }, {
            dataField: "brandTeamSe",
            headerText: "브랜드팀구분",
            width: 80,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(brandTeamSeLst, value);
            }
        }, {
            dataField: "brandCd",
            headerText: "브랜드코드",
            visible: false
        }, {
            dataField: "brandNm",
            headerText: "브랜드"
        }, {
            dataField: "banKnd",
            headerText: "영업의종류",
            style: "tbLft",
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return gridComboLabel(banKndLst, value);
            }
        }, {
            dataField: "inDt",
            headerText: "입점일자",
            width: 80
        }, {
            dataField: "outDt",
            headerText: "퇴점일자",
            width: 80
        }, {
            dataField: "drtoprYn",
            headerText: "직영여부",
            width: 60,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return (value === "Y") ? "직영" : "비직영";
            }
        }, {
            dataField: "highRiskYn",
            headerText: "고위험군",
            width: 60,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return (value === "Y") ? "고위험" : "일반";
            }
        }, {
            dataField: "delYn",
            headerText: "사용여부",
            width: 60,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return (fnIsEmpty(value) || value === "N") ? "사용" : "미사용";
            }
        }, {
            dataField: "eduYn",
            headerText: "위생교육",
            width: 60,
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                return (value === "Y") ? "수료" : "미수료";
            }
        }, {
            dataField: "saniGradeDt",
            headerText: "음식점위생등급제지정일",
        }, {
            dataField: "saniGradeNm",
            headerText: "음식점위생등급",
        }, {
            dataField: "saniGrade",
            headerText: "saniGrade",
            visible: false,
        }, {
            dataField: "saniGradeExpDt",
            headerText: "saniGradeExp",
            visible: false,
        }, {
            dataField: "fileId",
            headerText: "첨부파일ID",
            visible: false
        },];

        // 실제로 #grid_wrap 에 그리드 생성
        var myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "singleRow",
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호",
            height: gridHeight("grid_wrap")
        });

        AUIGrid.bind(myGridID, "selectionChange", (event) => {
            $("#detailHighLisk").hide();
            var selectedItems = event.selectedItems; // 선택 아이템들
            if (selectedItems.length < 1) {
                return;
            }
            var rowInfo = selectedItems[0]; // 행 정보
            fn_form_bind("detailForm", rowInfo.item);
            if (!!FileObj) {
                FileObj.reset();
            }
            initFile();//첨부파일
            document.querySelector("#inDtTitle").classList.remove("ensTh");
            document.querySelector("#inDt").classList.remove("inputCheck");
            $("#detailDiv").show();
            if (rowInfo.item.highRiskYn === "Y") {
                openHighRisk(rowInfo.item.brandMstCd);
            } else {
                $("#detailHighLisk").hide();
            }
        });
        return myGridID;
    }

    //고위험군 목록 그리드
    function initGrid02() {
        //이미 생성되어 있는 경우
        if (AUIGrid.isCreated("#grid_wrap02")) {
            AUIGrid.destroy("#grid_wrap02");
            myGridID02 = null;
        }
        var prop = {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "singleRow",
            // 체크박스 표시 설정
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        }
        var prop2 = {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "none",
            // 체크박스 표시 설정
            showRowCheckColumn: false,
            softRemoveRowMode: false,
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        }
        var columnLayout02 = [{
            dataField: "hrnkPrdlstNm",
            headerText: "메뉴",
            width: 140,
            style: "tbLft"
        }, {
            dataField: "prdlstCd",
            headerText: "유형코드",
            width: 140,
            visible: false
        }, {
            dataField: "korNm",
            headerText: "유형명",
            style: "tbLft"
        }];
        var myGridID02;
        if ('${session.roleNo}' == 17
            || '${session.roleNo}' == 21
            || '${session.roleNo}' == 27
            || '${session.roleNo}' == 23
            || '${session.roleNo}' == 8
            || '${session.roleNo}' == 9) {
            myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, prop2);
        } else {
            myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, prop);
        }
        return myGridID02;
    }

    //선택 목록 그리드
    function initGrid03() {
        //이미 생성되어 있는 경우
        if (AUIGrid.isCreated("#grid_wrap03")) {
            AUIGrid.destroy("#grid_wrap03");
            myGridID03 = null;
        }
        var prop = {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "singleRow",
            showStateColumn: true,
            // 체크박스 표시 설정
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            // 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
            // 즉, 바로 삭제함.
            //softRemovePolicy : "exceptNew",
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        }
        var prop2 = {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "none",
            showStateColumn: true,
            // 체크박스 표시 설정
            showRowCheckColumn: false,
            softRemoveRowMode: false,
            // 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
            // 즉, 바로 삭제함.
            //softRemovePolicy : "exceptNew",
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        }
        var columnLayout03 = [{
            dataField: "brandMstCd",
            headerText: "브랜드마스터코드",
            width: 110,
            visible: false
        }, {
            dataField: "hrnkPrdlstNm",
            headerText: "메뉴",
            width: 140,
            style: "tbLft"
        }, {
            dataField: "prdlstCd",
            headerText: "유형코드",
            width: 140,
            visible: false
        }, {
            dataField: "korNm",
            headerText: "유형명",
            style: "tbLft"
        }];
        var myGridID03;
        if ('${session.roleNo}' == 17
            || '${session.roleNo}' == 21
            || '${session.roleNo}' == 27
            || '${session.roleNo}' == 23
            || '${session.roleNo}' == 8
            || '${session.roleNo}' == 9) {
            myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, prop2);
        } else {
            myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, prop);
        }
        return myGridID03;
    }

    //상단 고위험군 조회 조건 그리드 추가(21.01.22)
    function initGrid04() {
        //이미 생성되어 있는 경우
        if (AUIGrid.isCreated("#grid_wrap04")) {
            AUIGrid.destroy("#grid_wrap04");
            myGridID04 = null;
        }
        var columnLayout04 = [{
            dataField: "prdlstCd",
            headerText: "유형코드",
            width: 140,
            visible: false
        }, {
            dataField: "korNm",
            headerText: "유형명",
            style: "tbLft"
        }];
        var myGridID04 = AUIGrid.create("#grid_wrap04", columnLayout04, {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "singleRow",
            // 체크박스 표시 설정
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        });
        return myGridID04;
    }

    function initGrid05() {
        //이미 생성되어 있는 경우
        if (AUIGrid.isCreated("#grid_wrap05")) {
            AUIGrid.destroy("#grid_wrap05");
            myGridID05 = null;
        }
        var columnLayout05 = [{
            dataField: "prdlstCd",
            headerText: "유형코드",
            width: 140,
            visible: false
        }, {
            dataField: "korNm",
            headerText: "유형명",
            style: "tbLft"
        }];
        var myGridID05 = AUIGrid.create("#grid_wrap05", columnLayout05, {
            // 선택모드 (기본값은 singleCell 임)
            selectionMode: "singleRow",
            showStateColumn: true,
            // 체크박스 표시 설정
            showRowCheckColumn: true,
            softRemoveRowMode: false,
            // 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
            // 즉, 바로 삭제함.
            //softRemovePolicy : "exceptNew",
            noDataMessage: "조회 목록이 없습니다.",
            rowNumHeaderText: "번호"
        });
        return myGridID05;
    }

    //이벤트 추가
    function initEvent(myGridID, myGridID02, myGridID03, myGridID04, myGridID05) {
        //조회
        $('#sm05Btn01').click(function () {
            searchGrid(myGridID);
        });

        //신규
        // document.querySelector("#sm05Btn02").addEventListener("click", () => {
        //
        // });
        $('#sm05Btn02').click(function () {
            $("#detailDiv").show();
            // alert("신규 버튼 클릭");
            document.querySelector("#detailForm").reset();
            // $('#detailForm')[0].reset();
            // document.querySelector("#brandMstCd").value = '';
            // document.querySelector("#brandCd").value = '';
            document.querySelector("#banKndChange").value = false;
            document.querySelector("#drtoprYn2").checked = true;
            document.querySelector("#highRiskYn4").checked = true;
            document.querySelector("#delYn3").checked = true;
            document.querySelector("#eduYn4").checked = true;
            document.querySelector("#inDtTitle").classList.add("ensTh");
            document.querySelector("#inDt").classList.add("inputCheck");
            initFile();
        });

        //브랜드관리 팝업
        $('#sm05Btn03').click(function () {
            gfncShowWindow("sm/sm0502P.hdwp", "브랜드관리", 500, 580, null, "detailForm");
        });

        //영업점 변경여부
        $('#sm05Btn03').change(function () {
            $('#detailForm').find('#banKndChange').val(true);
        });

        // 저장
        $('#sm05Btn04').click(function () {
            FileObj.callBack = function () {
                fnSm05save(myGridID);
            }
            FileObj.startUpload();
        });

        //엑셀다운로드
        $('#sm05Btn05').click(function () {
            AUIGrid.setProperty("#grid_wrap", "exportURL", "export.hdwp");
            AUIGrid.exportToXlsx("#grid_wrap", false, {});
        });

        //선택목록 추가
        $('#sm05Btn06').click(function () {
            var checks = AUIGrid.getCheckedRowItems("#grid_wrap02");
            var gridDt = AUIGrid.getGridData("#grid_wrap03");
            for (var i = 0; i < gridDt.length; i++) {
                for (var j = 0; j < checks.length; j++) {
                    if (checks[j].item.prdlstCd === gridDt[i].prdlstCd) {
                        alert("이미 선택된 데이터가 포함되어 있습니다.");
                        return false;
                    }
                }
            }
            var data = [];
            var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
            if (selectedItems <= 0) {
                alert('브랜드마스터 목록을 선택하세요.');
                return;
            }
            for (i in checks) {
                var temp = checks[i].item;
                temp.brandMstCd = selectedItems[0].item.brandMstCd;
                data.push(temp);
            }
            AUIGrid.addRow("#grid_wrap03", data, 'last');
            AUIGrid.removeCheckedRows("#grid_wrap02");
        });

        //고위험군 목록에서 선택항목 삭제
        $('#sm05Btn07').click(function () {
            var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");
            var data = [];
            for (i in checks) {
                var temp = checks[i].item;
                data.push(temp);
            }
            AUIGrid.removeCheckedRows("#grid_wrap03", checks);
            AUIGrid.addRow("#grid_wrap02", data, 'last');
        });

        //선택 목록 저장
        $('#sm05Btn08').click(function () {
            var result = "";
            var gridDt = AUIGrid.getGridData("#grid_wrap03");
            var brandMstCd = {
                brandMstCd: gridDt[0].brandMstCd
            };
            fnAjaxAction2("sm/delHighRisk.hdwp", JSON.stringify(brandMstCd), 'POST');
            for (let i in gridDt) {
                var data = {
                    brandMstCd: gridDt[i].brandMstCd,
                    prdlstCd: gridDt[i].prdlstCd,
                    korNm: gridDt[i].korNm
                };
                result = fnAjaxAction2("sm/saveHighRisk.hdwp", JSON.stringify(data), 'POST');
            }

            if (result !== '0' || result !== 0) {
                alert('저장되었습니다.');
            }
            $('#sm05Btn01').click();
        });

        //선택목록 추가
        $('#sm05Btn09').click(function () {
            var checks = AUIGrid.getCheckedRowItems("#grid_wrap04");
            var gridDt = AUIGrid.getGridData("#grid_wrap05");
            for (var i = 0; i < gridDt.length; i++) {
                for (var j = 0; j < checks.length; j++) {
                    if (checks[j].item.prdlstCd === gridDt[i].prdlstCd) {
                        alert("이미 선택된 데이터가 포함되어 있습니다.");
                        return false;
                    }
                }
            }
            var data = [];
            for (i in checks) {
                var temp = checks[i].item;
                data.push(temp);
            }
            AUIGrid.addRow("#grid_wrap05", data, 'last');
            AUIGrid.removeCheckedRows("#grid_wrap04");
        });

        //고위험군 목록에서 선택항목 삭제
        $('#sm05Btn10').click(function () {
            var checks = AUIGrid.getCheckedRowItems("#grid_wrap05");
            var data = [];
            for (i in checks) {
                var temp = checks[i].item;
                data.push(temp);
            }
            AUIGrid.removeCheckedRows("#grid_wrap05", checks);
            AUIGrid.addRow("#grid_wrap04", data, 'last');
        });
    }

    function fnSm05save(myGridID) {
        let brandMstCd;
        if (formValidationCheck("detailForm")) {
            return;
        }
        let data = $("#detailForm").serializeFormJSON();
        const {saniGrade, saniGradeDt} = data;
        if ('${session.roleNo}' == 17 ||
            '${session.roleNo}' == 21 ||
            '${session.roleNo}' == 27 ||
            '${session.roleNo}' == 23 ||
            '${session.roleNo}' == 8 ||
            '${session.roleNo}' == 9) {
            brandMstCd = fnAjaxAction("sm/saveBrandMstBrofc.hdwp", data);
        } else { // 연구원일때
            brandMstCd = fnAjaxAction("sm/saveBrandMst.hdwp", data);
        }

        if (!!brandMstCd.exception) {
            alert("저장 중 오류가 발생했습니다. 다시 시도해 주세요.");
            searchGrid(myGridID);
            return;
        }
        alert("저장되었습니다");
        $('#detailForm').find('#brandMstCd').val(brandMstCd);
        document.querySelector("#sm05Btn02").click();
        searchGrid(myGridID);
    }

    //Ajax 요청을 합니다.
    function searchGrid(grid) {
        //고위험군 조건 추가
        var data = $('#brandMstSeachForm').serializeFormJSON();

        // 권한으로 인한 점명 disabled 처리시, 조회누를때 전체 조회되는것 방지
        if (!data.brofc) {
            data.brofc = "${session.brofc}";
        }

        var highRiskCd = [];
        var gridDt = AUIGrid.getGridData("#grid_wrap05");

        if ($("#detailHighLisk2").css("display") !== "none") {
            for (i in gridDt) {
                highRiskCd.push(gridDt[i].prdlstCd);
            }
            data.highRiskCd = highRiskCd;
        }
        fn_search_grid_data("sm/selectBrandMstList.hdwp", "#grid_wrap", data);
    }

    function openHighRisk(value) {
        $("#detailHighLisk").show();
        myGridID02 = initGrid02();
        myGridID03 = initGrid03();
        //고위험군 목록 가져오기
        fn_search_grid_data("sm/selectHighRiskList.hdwp", myGridID02, {brandMstCd: value});
        //선택목록 가져오기
        fn_search_grid_data("sm/selectedHighRiskList.hdwp", myGridID03, {brandMstCd: value});
    }

    function openHighRisk2() {
        $("#detailHighLisk2").show();
        myGridID04 = initGrid04();
        myGridID05 = initGrid05();
        //고위험군 목록 가져오기
        fn_search_grid_data("sm/selectHighRiskList2.hdwp", myGridID04, null);
        //선택목록 가져오기
        fn_search_grid_data("sm/selectedHighRiskList.hdwp", myGridID05, {brandMstCd: null});
    }

    function closeHighRisk() {
        $("#detailHighLisk").hide();
    }

    function closeHighRisk2() {
        $("#detailHighLisk2").hide();
    }
</script>

<article class="subConStit">
    <h6>브랜드마스터 조회</h6>

    <div class="tbBtnBox">
        <button id="sm05Btn01" class="tbBtn">조회</button>
        <button id="sm05Btn02" class="tbBtn">신규</button>
        <button id="sm05Btn05" class="tbBtn">엑셀</button>
    </div>
</article>

<div>
    <form id="brandMstSeachForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th>점명</th>
                <td>
                    <select id="brofcSearch" name="brofc"></select>
                </td>
                <th>구분</th>
                <td>
                    <select id="brandTeamSearch" name="brandTeamSe" class="wd100"></select>
                </td>
            </tr>
            <tr>
                <th>브랜드명</th>
                <td>
                    <input type="text" id="brandNm" name="brandNm"/>
                </td>
                <th>사용여부</th>
                <td>
                    <select id="delYn1" name="delYn" class="wd100"></select>
                </td>
            </tr>
            <tr>
                <th>고위험군구분</th>
                <td>
                    <input type="radio" id="highRiskYn1" name="highRiskYnS" value="A" checked
                           onclick="closeHighRisk2();">전체
                    <input type="radio" id="highRiskYn2" name="highRiskYnS" value="Y" onclick="openHighRisk2();">고위험
                    <input type="radio" id="highRiskYn3" name="highRiskYnS" value="N" onclick="closeHighRisk2();">일반
                </td>
                <th>교육수료여부</th>
                <td>
                    <input type="radio" id="eduYn" name="eduYnS" value="" checked>전체
                    <input type="radio" id="eduYn1" name="eduYnS" value="Y">수료
                    <input type="radio" id="eduYn2" name="eduYnS" value="N">미수료
                </td>
            </tr>
        </table>
    </form>


    <div id="detailHighLisk2" style="height:200px">
        <div class="gd_w45p">
            <div id="grid_wrap04" class="gridResize sub_blue_01 w100p" style="height:200px"></div>
        </div>

        <div class="w10p"
             style="width: 40px !important; display:block; position:absolute; left:0; margin-left:800px; margin-top:60px; right:0; margin-right:auto; ">
            <div id="tbBtnBox" style="width: 40px !important">
                <div>
                    <div id="sm05Btn09" class="raBtn">></div>
                </div>
                <br>
                <div>
                    <div id="sm05Btn10" class="raBtn"><</div>
                </div>
            </div>
        </div>

        <div class="gd_w45p">
            <div id="grid_wrap05" class="gridResize sub_blue_01 w100p" style="height:200px"></div>
        </div>

    </div>

</div>

<!-- jsp 섹션 나눠서 페이지 높이 분할하여 그리드 나누도록 할 것 -->
<div id="grid_wrap" class="sub_blue_01 w100p mgT5 gridResize"></div>

<div id="detailDiv">
    <article class="subConStit">
        <h6>상세 정보</h6>
        <div class="tbBtnBox">
            <button type="submit" id="sm05Btn04" class="tbBtn">저장</button>
        </div>
    </article>

    <form id="detailForm">
        <input type="hidden" id="brandMstCd" name="brandMstCd"/>
        <input type="hidden" id="banKndChange" name="banKndChange" value="false"/>
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th class="ensTh wd10p">점명</th>
                <td>
                    <select id="brofc" name="brofc" class="inputCheck"></select>
                </td>
                <th class="ensTh">구분</th>
                <td>
                    <select id="brandTeamSe" name="brandTeamSe" class="inputCheck"></select>
                </td>
                <th class="wd10p">브랜드</th>
                <td>
                    <input type="text" id="brandNm" name="brandNm" class="inputCheck" readonly="readonly"/>
                    <input type="hidden" id="brandCd" name="brandCd" readonly="readonly"/>
                    <button type="button" id="sm05Btn03" class="tbBtn">브랜드관리</button>
                </td>
            </tr>

            <tr>
                <th class="wd10p ensTh">영업의종류</th>
                <td>
                    <select id="banKnd" name="banKnd" class="inputCheck"></select>
                </td>
                <th id="inDtTitle">입점일자</th>
                <td>
                    <div class="dateBox dateBox1">
                        <input type="text" id="inDt" name="inDt" class="wd120" readonly>
                    </div>
                </td>
                <th class="wd10p">퇴점일자</th>
                <td>
                    <div class="dateBox dateBox1">
                        <input type="text" id="outDt" name="outDt" class="wd120">
                    </div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">그린푸드 직영</th>
                <td>
                    <label>
                        <input type="radio" id="drtoprYn1" name="drtoprYn" value="Y">직영
                    </label>
                    <label>
                        <input type="radio" id="drtoprYn2" name="drtoprYn" value="N" checked>비직영
                    </label>
                </td>
                <th>고위험군구분</th>
                <td>
                    <label>
                        <input type="radio" id="highRiskYn3" name="highRiskYn" value="Y"
                               onclick="openHighRisk(brandMstCd.value);">고위험
                    </label>
                    <label>
                        <input type="radio" id="highRiskYn4" name="highRiskYn" value="N" onclick="closeHighRisk();"
                               checked>일반
                    </label>
                </td>
                <th class="wd10p">사용여부</th>
                <td>
                    <label>
                        <input type="radio" id="delYn3" name="delYn" value="N" checked>사용
                    </label>
                    <label>
                        <input type="radio" id="delYn4" name="delYn" value="Y">미사용
                    </label>
                </td>
            </tr>
            <tr>
                <th class="wd10p">법적 위생 교육 수료여부</th>
                <td>
                    <label>
                        <input type="radio" id="eduYn3" name="eduYn" value="Y">수료
                    </label>
                    <label>
                        <input type="radio" id="eduYn4" name="eduYn" value="N" checked>미수료
                    </label>
                </td>
                <th class="wd10p">음식점 위생 등급제 지정일</th>
                <td>
                    <div class="dateBox dateBox1">
                        <div class="dateBox dateBox1">
                            <input type="text" id="saniGradeDt" name="saniGradeDt" class="wd120">
                        </div>
                    </div>
                </td>
                <th class="wd10p">음식점 위생 등급</th>
                <td>
                    <select id="saniGrade" name="saniGrade"></select>
                </td>
            </tr>

            <tr>
                <th class="wd10p">법적 위생 교육 수료증</th>
                <td colspan="5">
                    <input type="hidden" id="fileId" name="fileId"/>
                    <input type="hidden" id="fileSe" name="fileSe" value="SM05"/>
                    <div id="fileManageDiv">
                        <div id="fileuploader">파일추가</div>
                        <div id="fileuploaderOutput"></div>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</div>

<div id="detailHighLisk">
    <div class="gd_w45p">
        <article class="subConStit">
            <h6>고위험군 목록</h6>
        </article>
        <div id="grid_wrap02" class="gridResize sub_blue_01 w100p"></div>
    </div>

    <div class="w10p"
         style="width: 40px !important; display:block; position:absolute; left:0; margin-left:800px; right:0; margin-right:auto; ">
        <div class="tbBtnBox" style="width: 40px !important">
            <div>
                <div id="sm05Btn06" class="raBtn">></div>
            </div>
            <br>
            <div>
                <div id="sm05Btn07" class="raBtn"><</div>
            </div>
        </div>
    </div>

    <div class="gd_w45p">
        <article class="subConStit">
            <h6>선택 목록</h6>
            <div class="tbBtnBox">
                <button id="sm05Btn08" class="tbBtn">저장</button>
            </div>
        </article>
        <div id="grid_wrap03" class="gridResize sub_blue_01 w100p"></div>
    </div>
</div>
