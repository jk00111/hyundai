<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    var extraObj;

    $(document).ready(() => {
        alertMode(2);
        smsMode(2);
        initForm();
        initEvent();
        initData();
        initFile();

        var auth = ${auth};
        var viewMode = fnIsEmpty('${viewMode}') ? 'edit' : '${viewMode}';

        $('#subWrap').viewMode({
            mode: viewMode,
            auth: auth
        });
        // 점검구분
        if (viewMode === "edit") {
            chkSet();
        }
    });

    function initForm() {
        fnDatePickerImg("tkawyDt");
        $('#io01InfoForm').find('#tkawyDt').val(fnGetToday(0, 0));
        ajaxComboForm("tkawyInstt", "P08", "null", null, "io01InfoForm");
        ajaxComboForm("brofc", "P05", null, "CHOICE", "io01InfoForm"); //점
        ajaxComboCheckBox("P09001", "P10", "io01InfoForm");
        ajaxComboCheckBox("P09002", "P11", "io01InfoForm");
        ajaxComboCheckBox("P09003", "P12", "io01InfoForm");
        $('#P09001').disabled(true);
        $('#P09002').disabled(true);
        $('#P09003').disabled(true);
    }

    function initFile() {
        var fileOpt = fileUploadOpt("io01InfoForm", "fileId", "fileuploader");
        extraObj = $("#fileuploader").uploadFile(fileOpt);
    }

    function chkSet() {
        if ($('#chckCchYn').prop('checked')) {
            console.log("$('#chckCchYn')", $('#chckCchYn'));
            $('#P09001').checkDisabled(false);
            $('#chckCchYn').val('Y');
        } else {
            $('#P09001').checkDisabled(true);
        }

        if ($('#chckPiuYn').prop('checked')) {
            $('#P09002').checkDisabled(false);
            $('#P09003').checkDisabled(false);
            $('#chckPiuYn').val('Y');
        } else {
            $('#P09002').checkDisabled(true);
            $('#P09003').checkDisabled(true);
        }
    }

    function initEvent() {
        // checkBox
        $('#io01InfoForm').find('input:checkBox').click(function () {
            var id = $(this).attr("id");
            if (id === 'chckCchYn') {
                if ($(this).prop('checked')) {
                    $('#P09001').checkDisabled(false);
                } else {
                    $('#P09001').checkDisabled(true);
                }
            } else if (id === 'chckPiuYn') {
                if ($(this).prop('checked')) {
                    $('#P09002').checkDisabled(false);
                    $('#P09003').checkDisabled(false);
                } else {
                    $('#P09002').checkDisabled(true);
                    $('#P09003').checkDisabled(true);
                }
            }

            if ($(this).prop('checked')) {
                $(this).val('Y');
            } else {
                $(this).val('N');
            }
        });

        //팝업 (알림)
        $('#alertBtn').click(() => {
            alertMode(3);
        });

        //팝업(SMS)
        $('#smsBtn').click(() => {
            smsMode(3);
        });

        //저장
        $('#io01Btn04').click(() => {
            var data = $("#io01InfoForm").serializeFormJSON();
            //첨부파일
            var p09001 = getJsonCheckBox("P09001");
            var p09002 = getJsonCheckBox("P09002");
            var p09003 = getJsonCheckBox("P09003");
            data.checkList = p09001.concat(p09002, p09003);

            if (formValidationCheck("io01InfoForm")) {
                return;
            }
            if (!confirm('저장하시겠습니까.')) {
                return;
            }
            extraObj.callBack = () => {
                io01Save(data);
            }
            extraObj.startUpload();

        });

        //수정
        $('#io01Btn06').click(() => {
            $('#subWrap').viewMode({
                mode: 'edit'
            });
            //점검구분
            chkSet();
        });

        //목록
        $('#io01Btn05').click(() => {
            fnViewPage('io/io0101M.hdwp', 'contents', null);
        });

        //삭제
        $('#io01Btn07').click(() => {
            if (!confirm("삭제하시겠습니까?")) {
                return;
            }
            var data = $("#io01InfoForm").serializeFormJSON();
            var saveType = fnAjaxAction2("io/deleteTkawy.hdwp", JSON.stringify(data), 'POST');
            if (saveType > 0) {
                alert('삭제가 완료되었습니다.');
            }
            fnViewPage('io/io0101M.hdwp', 'contents', null);
        });
        //팝업창 출력
        $('#btnPop').click(() => {
            var tkawyIdx = '${tkawyVO.tkawyIdx}';
            gfncShowWindowPrint("io/io0101p.hdwp?" + "tkawyIdx=" + tkawyIdx, "popPrint");
        });
    }

    function io01Save(data) {
        data.tkawyFileId = $("#io01InfoForm").find('#fileId').val();
        //알람정보
        data.cm07VO = alertInfoSaveData();
        //SMS정보
        data.cm06VO = smsInfoSaveData();
        if (data.cm06VO.saveType === "noVali") {//smsMsg입력되지 않음...
            return;
        }

        var tkawy = fnAjaxAction2("io/saveTkawy.hdwp", JSON.stringify(data), 'POST');
        if (!!tkawy) {
            if (confirm("저장되었습니다. 분석의뢰 화면으로 이동하시겠습니까?")) {
                fnViewPage('ra/ra0201I.hdwp', 'contents', null);
                return;
            }
            fnViewPage('io/io0101M.hdwp', 'contents', null);
        }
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
            var checked = $(this).prop('checked');
            if (checked) {
                var txVal = (etc == '999') ? $("#" + div).find("input:text").val() : '';
                var obj = {chckBoxSe: chkSe, comCode: id, etcNm: txVal};
                array.push(obj);
            }
        });
        return array;
    }

    /**
     * type 1: 권한으로 미조회
     2: 최초로드
     3: 펼침
     */
    function alertMode(type) {
        switch (type) {
            case 1:
                $('#alertArtice').hide();
                break;
            case 2:
                commonDiv(1, 'io01InfoForm');
                break;
            case 3:
                alertDivSetting(true);
                break;
            default:
                break;
        }
    }

    /**
     * type 1: 권한으로 미조회
     2: 최초로드
     3: 펼침
     */
    function smsMode(type) {
        switch (type) {
            case 1:
                $('#smsArtice').hide();
                break;
            case 2:
                commonDiv(3, 'io01InfoForm');
                break;
            case 3:
                smsDivSetting(true);
                break;
            default:
                break;
        }
    }

    /**
     * 상세보기 처리
     */
    function initData() {
        const tkawyIdx = '${tkawyVO.tkawyIdx}';
        if (fnIsEmpty(tkawyIdx)) {
            return;
        }
        var data = fnAjaxAction("io/selectkawy.hdwp", {tkawyIdx});
        //파일
        data.fileId = data.tkawyFileId;
        //지도점검, 수거유형, 분석항목
        var checkList = data.checkList;
        delete data.checkList;
        fn_form_bind("io01InfoForm", data);
        console.log("checkList", checkList);
        $.each(checkList, function (idx) {
            var etc = checkList[idx].comCode.substr(3, 6);
            const io01InfoForm = $('#io01InfoForm');
            io01InfoForm.find("input:checkBox[id='" + checkList[idx].comCode + "']").prop('checked', true);
            //chckBoxSe
            if (etc === 999 || etc === '999') {
                io01InfoForm.find("input[type=text][chkSe='" + checkList[idx].chckBoxSe + "']").val(checkList[idx].etcNm);
            }
        });
    }
</script>

<div id="subWrap">
    <article class="subConStit">
        <h6>수검내용 상세</h6>
        <div id="viewPop" class="tbBtnBox">
            <button id="btnPop" class="tbBtn">출력</button>
        </div>
    </article>

    <form id="io01InfoForm">
        <input type="hidden" id="tkawyState" name="tkawyState" value="P10001"/>
        <input type="hidden" id="tkawyIdx" name="tkawyIdx" value="${tkawyIdx}"/>
        <input type="hidden" id="alertId" name="alertId" value="${tkawyVO.alertId}"/>
        <input type="hidden" id="smsId" name="smsId" value="${tkawyVO.smsId}"/>
        <table class="tb02 mgT20 mgB20">
            <tr>
                <th class="ensTh wd10p">
                    <label for="tkawyDt">수검일</label>
                </th>
                <td>
                    <div class="dateBox dateBox1">
                        <input type="text" id="tkawyDt" name="tkawyDt" class="inputCheck wd120"/>
                    </div>
                </td>
                <th class="ensTh wd10p">
                    <label for="brofc">해당점</label>
                </th>
                <td>
                    <select id="brofc" name="brofc" class="inputCheck wd200"></select>
                </td>
                <th class="wd10p">
                    <label for="tkawyObj">점검목적</label>
                </th>
                <td>
                    <input type="text" id="tkawyObj" name="tkawyObj" class="wd200"/>
                </td>
            </tr>
            <tr>
                <th class="ensTh wd10p">
                    <label for="tkawyInstt">소속</label>
                </th>
                <td>
                    <select id="tkawyInstt" name="tkawyInstt" class="inputCheck wd150"></select>
                    <input type="text" id="tkawyInsttTx" name="tkawyInsttTx" class="wd200"/>
                </td>
                <th class="wd10p">
                    <label for="chckOrganization">점검기관</label>
                </th>
                <td>
                    <input type="text" id="chckOrganization" name="chckOrganization" class="wd200"/>
                </td>
                <th class="wd10p">
                    <label for="tkawyNm">점검자</label>
                </th>
                <td>
                    <input type="text" id="tkawyNm" name="tkawyNm" class="wd200"/>
                </td>
            </tr>
            <tr>
                <th class="wd10p">
                    <label for="chckTarget">수거/점검 대상</label>
                </th>
                <td>
                    <input type="text" id="chckTarget" name="chckTarget" class="wd200">
                </td>
                <th class="wd10p">
                    <label for="chckResultLabSide">당소 결과</label>
                </th>
                <td>
                    <input type="text" id="chckResultLabSide" name="chckResultLabSide" class="wd200">
                </td>
                <th class="wd10p">
                    <label for="chckResultTargetSide">대관 결과</label>
                </th>
                <td colspan="3">
                    <input type="text" id="chckResultTargetSide" name="chckResultTargetSide" class="wd200">
                </td>
            </tr>
            <tr>
                <th class="wd10p">점검구분</th>
                <td colspan="5">
                    <label>
                        <input type="checkbox" id="chckCchYn" name="chckCchYn"><span>지도</span>
                    </label>
                    <label>
                        <input type="checkbox" id="chckPiuYn" name="chckPiuYn"><span>수거</span>
                    </label>
                </td>
            </tr>
            <tr>
                <th class="wd10p">지도점검</th>
                <td colspan="5"> <!-- chck -->
                    <div id="P09001"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">수거유형</th>
                <td colspan="5">
                    <div id="P09002"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">분석항목</th>
                <td colspan="5">
                    <div id="P09003"></div>
                </td>
            </tr>
            <tr>
                <th class="wd10p">
                    <label for="chckContent">점검내용</label>
                </th>
                <td colspan="7" class="hei150">
                    <textarea name="chckContent" id="chckContent" style="height:100%; "></textarea>
                </td>
            </tr>
            <tr>
                <th class="wd10p">수거증첨부</th>
                <td colspan="5">
                    <div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
                        <div id="fileuploader">파일추가</div>
                        <div id="fileuploaderOutput"></div>
                        <input type="hidden" id="fileId" name="fileId">
                        <input type="hidden" id="fileSe" name="fileSe" value="IO01">
                    </div>
                </td>
            </tr>
        </table>
    </form>

    <article id="alertArtice">
        <!-- 알림페이지 펼침 -->
        <div class="w100p" style="margin-top: 15px;">
            <div id="alertBtn" class="alertBtn">알림</div>
            <form id="alertForm" onsubmit="return false;">
                <input type="hidden" id="alertSe" name="alertSe" value="IO01"/>
                <input type="hidden" id="alertCl" name="alertCl" value="B"/>
                <input type="hidden" id="alertId" name="alertId" value=""/>
                <input type="hidden" id="linkUrl" name="linkUrl" value=""/>
            </form>
        </div>
        <div id="alertDiv" class="acoBtn"></div>
    </article>

    <article id="smsArtice">
        <div class="w100p" style="margin-top: 10px;">
            <div id="smsBtn" class="alertBtn">문자발송</div>
            <form id="smsForm" onsubmit="return false;">
                <input type="hidden" id="smsSe" name="smsSe" value="IO01"/>
                <input type="hidden" id="smsId" name="smsId"/>
            </form>
        </div>
        <div id="smsDiv" class="acoBtn"></div>
    </article>

    <article id="authArtice" class="subConStit">
        <div class="tbBtnBox">
            <button type="button" id="io01Btn04" class="tbBtn">저장</button>
            <button type="button" id="io01Btn06" class="tbBtn">수정</button>
            <button type="button" id="io01Btn07" class="tbBtn">삭제</button>
            <button type="button" id="io01Btn05" class="tbBtn">목록</button>
        </div>
    </article>
</div>