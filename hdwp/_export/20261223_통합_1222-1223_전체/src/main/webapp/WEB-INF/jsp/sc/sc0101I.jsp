<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>"/>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
    var chekItmScoreLst;
    var FileObj;
    $(document).ready(function () {
        //연구소가 아니면 엑셀 버튼 없음
        if ('${session.labSeYn}' != 'Y') {
            $('#BtnExcel').hide();
        }

        if ($('#chekProgsStepCd').val() == "A" || "${session.labSeYn}" != "Y")
            $('#apprDivT').hide();

        //점명 콤보
        var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P05"});
        jsonComboForm("brofc", "${sc01VO.brofc}", null, "sc0101Iform", brofcLst);
        //점검유형코드
        var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd: '^[H][0-9]{2}'});
        jsonComboForm("chekTyCd", "${sc01VO.chekTyCd}", null, "sc0101Iform", chekTyCdLst);

        //달력
        fnDatePickerImg("chekDt");

        if (fnIsEmpty('${sc01VO.chekDt}'))
            $('#sc0101Iform').find('#chekDt').val(fnGetToday(0, 0));


        //gridSearch - 점검유형 코드 change
        initGridSc0101I();
        initComboChange();
        var modeObj = initEditMode('${sc01VO.saveType}');

        initBtnEventSc0101I(modeObj);
        initFile();//첨부파일

    });

    function initFile() {
        var FileOptions = fileUploadOpt("sc0101Iform", "fileId", "fileuploader");
        //FileOptions.autoSubmit = false;
        FileObj = $("#fileuploader").uploadFile(FileOptions);
    }

    function initEditMode(type) {
        let modeObj;

        if (type == 'newInsert' || type == 'step1') {
            fnpopSet([3], "sc0101IDiv", "sc0101Iform", "edit", 2);

            modeObj = $('#subWrap').viewMode({
                mode: 'edit' 	//edit, view
            });
            //점검일자 풀어줌 - 확정 전(등록중)에는 점검일자 수정 가능
            $('#chekDt').datepicker("option", "disabled", false);
            //점검유형 풀기
            if (type === "newInsert") {
                $('#sc0101Iform').find('#chekTyCd').prop('disabled', false);
                $('#sc0101IBtn08').hide();  //삭제
                $('#sc0101IBtn05').hide();  //확정
            } else
                $('#sc0101IBtn05').show();

            //개선사항 컬럼 숨기기
            AUIGrid.hideColumnByDataField("#grid_sc0101I", 'chekImproDesc');
            //grid edit
            AUIGrid.setProperty("#grid_sc0101I", "editable", true);

            $('#sc0101IBtn06').hide();  //결재
            $('#sc0101IBtn12').hide();  //첨부파일저장
        } else {
            //항목들 조회 - 점검유형 풀기
            searchGridSc0101I('detail');
            var sAuth = false;
            //A일경우 등록자만 수정, 그외는 수검자만 수정
            if ('${sc01VO.chekProgsStepCd}' == 'A') {
                if ('${sc01VO.checkId}' == '${session.userId}')
                    sAuth = true;
            } else if ('${sc01VO.chekProgsStepCd}' == 'C') {
                if (('${sc01VO.limsId}').includes('${session.userId}'))
                    sAuth = true;
            }
            //연구원들..결재하는 것 땜에.. 아니면 등록자만 결재를 진행할 수 있게 해야하는데.....ㅜ
            //확정전 수정못함 - 결재상관없음 '&& ${sc01VO.chekProgsStepCd}' != 'A'
            if ('${session.labSeYn}' == 'Y')
                sAuth = true;

            modeObj = $('#subWrap').viewMode({
                //view2 : 결재완료 후 수정불가한 상태에서 첨부파일 업로드 위함
                mode: 'view2', 	//edit, view
                auth: sAuth
            });

            //점검일자 잠금
            $('#chekDt').datepicker("option", "disabled", true);

            //▼ ▲ 버튼 show
            $('#sc0101IBtn09').show();
            $('#sc0101IBtn10').show();
            $('#sc0101IBtn11').show();  //엑셀
            $('#sc0101IBtn12').show();  //첨부파일저장
        }
        return modeObj;
    }

    function initComboChange() {
        $('#sc0101Iform').find('#chekTyCd').change(function (e) {
            searchGridSc0101I('new');
        });
        $('#sc0101Iform').find('#chekDt').change(function () {
            //fnChangeWeeks();
        });
    }

    function searchGridSc0101I(type) {
        //점검유형코드가 선택되었는지 확인
        var sChekTyCd = $('#sc0101Iform').find('#chekTyCd').val();
        //alert(sChekTyCd)
        if (fnIsEmpty(sChekTyCd)) {
            AUIGrid.setGridData("#grid_sc0101I", []);
            return;
        }
        var gridList = {};
        if (type == 'new')
            gridList = fn_add_list("sc/selectCheckListItems.hdwp", {chekTyCd: sChekTyCd});
        else
            gridList = fn_add_list("sc/selectTbHschk004HList.hdwp", $('#sc0101Iform').serializeFormJSON());

        //각 스코어 콤보 한번에 조회
        if (gridList.length > 0)
            chekItmScoreLst = fnAjaxAction("sc/selectChekItmScoreCombo.hdwp", {
                chekTyCd: gridList[0].chekTyCd,
                chekRegSeq: gridList[0].chekRegSeq
            });

        AUIGrid.setGridData("#grid_sc0101I", gridList);
        //점검등록순번
        $('#sc0101Iform').find('#chekRegSeq').val(AUIGrid.getGridData("#grid_sc0101I").length > 0 ? gridList[0].chekRegSeq : "");
    }

    function fnSettingScore(chekItmScoreLst) {
        //현장평가 기본 셋팅
        var gridData = AUIGrid.getGridData("#grid_sc0101I");
        for (var i in gridData) {
            var keyValue = gridData[i].chekTyCd + gridData[i].chekRegSeq + gridData[i].chekItmJ1LvlCd
                + gridData[i].chekItmJ2LvlCd + gridData[i].chekItmJ3LvlCd + gridData[i].chekItmJ4LvlCd
                + gridData[i].chekItmJ5LvlCd + gridData[i].chekEvalFgCd;
            for (var k in chekItmScoreLst) {
                if (chekItmScoreLst[k].keyValue == keyValue && chekItmScoreLst[k]["chekItmScore"] == 0) {
                    var item = gridData[i];
                    item.chekEvalFgDtlCd = chekItmScoreLst[k]["code"];
                    AUIGrid.updateRow("#grid_sc0101I", item, i);
                    continue;
                }

            }
        }
    }

    //째주
    function getSecofWeek(date) {
        var d = new Date(date.substring(0, 4), date.substring(5, 7), date.substring(8, 10));
        var fd = new Date(date.substring(0, 4), date.substring(5, 7), 1);

        return Math.ceil((parseInt(date.substring(8, 10)) + fd.getDay()) / 7);
    }

    /***************gridCombo*************************************/
    function gridComboChekTotScLst(keyValueList, keyValue) {
        var comboLst = [];
        var cnt = 0;
        for (var i in keyValueList) {
            if (keyValueList[i]["keyValue"] == keyValue) {
                comboLst.push({"code": keyValueList[i].code, "codeName": keyValueList[i].codeName});
                cnt++;
            }
        }
        return comboLst;
    }

    /**************************************************/
    function initGridSc0101I() {
        var columnLayout = [{
            dataField: "chekTyCd",
            headerText: "점검유형코드",
            visible: false
        }, {
            dataField: "chekRegSeq",
            headerText: "점검등록순번",
            visible: false
        }, {
            dataField: "chekItmJ1LvlCd",
            headerText: "점검항목제1레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ2LvlCd",
            headerText: "점검항목제2레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ3LvlCd",
            headerText: "점검항목제3레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ4LvlCd",
            headerText: "점검항목제4레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ5LvlCd",
            headerText: "점검항목제5레벨코드",
            visible: false
        }, {
            dataField: "chekEvalFgCd",
            headerText: "점검평가구분코드",
            visible: false
        }, {
            dataField: "depth",
            headerText: "구분",
            width: "10%",
            style: "tbLft",
            editable: function () {

            }
        }, {
            dataField: "chekItmNm",
            headerText: "항목",
            style: "tbLft",
            editable: false
        }, {
            dataField: "chekItmDmarkVal",
            headerText: "배점",
            width: "5%",
            editable: false
        }, {
            dataField: "chekEvalFgDtlCd",
            headerText: "평가",
            width: "5%",
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                if (Math.abs(item.chekResultScore) > 0) {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            },
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                var retStr = "";
                var keyValue = item.chekTyCd + item.chekRegSeq + item.chekItmJ1LvlCd
                    + item.chekItmJ2LvlCd + item.chekItmJ3LvlCd + item.chekItmJ4LvlCd
                    + item.chekItmJ5LvlCd + item.chekEvalFgCd;
                for (var i in chekItmScoreLst) {
                    if (chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["code"] == value) {
                        retStr = chekItmScoreLst[i]["codeName"];
                        item.chekResultScore = chekItmScoreLst[i]["chekItmScore"];
                        break;
                    } else if (chekItmScoreLst[i]["keyValue"] == keyValue && chekItmScoreLst[i]["chekItmScore"] == '0') {
                        retStr = chekItmScoreLst[i]["codeName"];
                    }
                }
                return retStr == "" ? value : retStr;
            },
            editRenderer: {
                type: "DropDownListRenderer",
                listFunction: function (rowIndex, columnIndex, item, dataField) {
                    var keyValue = item.chekTyCd + item.chekRegSeq + item.chekItmJ1LvlCd
                        + item.chekItmJ2LvlCd + item.chekItmJ3LvlCd + item.chekItmJ4LvlCd
                        + item.chekItmJ5LvlCd + item.chekEvalFgCd;
                    var lst = gridComboChekTotScLst(chekItmScoreLst, keyValue);
                    return lst;
                },
                keyField: "code", 			// key 에 해당되는 필드명
                valueField: "codeName"
            }
        }, {
            dataField: "chekResultScore",
            headerText: "항목총점",
            width: "4%",
            visible: false
        }, {
            dataField: "imgId",
            headerText: "이미지",
            visible: false
        }, {
            dataField: "addImg",
            headerText: "이미지",
            width: "5%",
            editable: false,
            renderer: {
                type: "IconRenderer",
                iconWidth: 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
                iconHeight: 16,
                iconPosition: "right",
                iconTableRef: { // icon 값 참조할 테이블 레퍼런스
                    "default": "../../../images/add_file.png" // default
                },
                onclick: function (rowIndex, columnIndex, value, item) {
                    addImgFile(rowIndex, columnIndex, item);
                }
            }
        }, {
            dataField: "chekPointDesc",
            headerText: "지적사항",
            width: "10%",
            style: "tbLft"
        }, {
            dataField: "chekImproDesc",
            headerText: "개선사항",
            width: "10%",
            style: "tbLft"
        }, {
            dataField: "chekRmkDesc",
            headerText: "행정처분",
            width: "10%",
            editable: false
        }];
        // 푸터 설정
        var footerObject = [{
            labelText: "",
            positionField: "#base"
        }, {
            labelText: "총 점",
            positionField: "chekItmNm"
        }, {
            dataField: "chekItmDmarkVal",
            positionField: "chekItmDmarkVal",
            operation: "SUM",
            formatString: "#,##0"
        }, {
            dataField: "chekResultScore",
            positionField: "chekEvalFgDtlCd",
            operation: "SUM",
            formatString: "#,##0",
            labelFunction: function (value, columnValues, footerValues) {
                var newValue = footerValues[2] - footerValues[3]
                $('#sc0101Iform').find('#chekTotscVal').val(newValue)
                return newValue;
            }
        }];
        var auiGridProps = {
            selectionMode: "multipleCells",
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            showFooter: true,
            height: (gridHeight("grid_sc0101I") - 50),
            fixedColumnCount: 16,
            editableOnFixedCell: true,
            noDataMessage: "표시할 내용이 없습니다."
        }
        AUIGrid.create("#grid_sc0101I", columnLayout, auiGridProps);
        // 푸터 객체 세팅
        AUIGrid.setFooter("#grid_sc0101I", footerObject);
    }

    //img File popup add
    function addImgFile(rowIndex, columnIndex, item) {
        var editMode = AUIGrid.getProperty("#grid_sc0101I", "editable");
        //if(!editMode) {
        //	alert("아래 수정버튼을 클릭 후 진행해주세요.");
        //	return;
        //}
        var sBrandMstCd = $('#sc0101Iform').find('#chekObjCd').val();
        if (fnIsEmpty(sBrandMstCd)) {
            alert("브랜드를 먼저 선택해주세요.");
            return;
        }
        item.chekObjCd = sBrandMstCd;
        item.chekObjSeq = '1';
        item.chekProgsSeq = $('#sc0101Iform').find('#chekProgsSeq').val();//입력, 확정 등등
        item.chekDt = $('#sc0101Iform').find('#chekDt').val();
        //점검일자를 바꾸고 아직 저장하지 않았으면 저장되어 있는 점검일자로 이미지를 관리한다
        if (!fnIsEmpty($('#orgChekDt').val()))
            item.chekDt = $('#orgChekDt').val();
        item.editable = editMode;
        item.rowIndex = rowIndex;

        var option = "toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=no";
        gfncShowWindow("sc/sc0101P.hdwp?" + $.param(item), "이미지첨부관리", 950, 730, option, "sc0101Iform");
    }

    function fnSc0101Isave(type) {
        //validation check
        if (formValidationCheck("sc0101Iform"))
            return;

        //DB다녀오기→CHEK_TY_CD, CHEK_REG_SEQ, CHEK_DT, CHEK_OBJ_CD, CHEK_OBJ_SEQ
        var param = $('#sc0101Iform').serializeFormJSON();
        param.limsNm = $('#sc0101Iform').find('#limsNm').val();
        param.chekTyCd = $('#sc0101Iform').find('#chekTyCd').val();

        //grid 의 수정한 데이터가 있는지 확인
        var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0101I");
        if (editedRowItems.length > 0)
            param.saveSc01VOLst = editedRowItems;

        var sUrl = "";

        if ('${sc01VO.saveType}' == 'newInsert') {
            var sc0101Check = fnAjaxAction2("sc/sc0101ICheckInsert.hdwp", JSON.stringify(param), 'POST');
            if (sc0101Check) {
                alert("동일한 일자의 " + $('#chekTyCd option:selected').text() + "이 등록되어 있습니다.");
                return;
            }
            sUrl = "sc/sc0101IInsert.hdwp";
            param.saveType = 'I';
        } else {
            sUrl = "sc/sc0101IUpdate.hdwp";
            //점검일자를 바꾼 경우 : 같은 일자에 이미 등록된 건이 있는지 확인하고, 변경 전 점검일자를 함께 보낸다
            if (param.chekDt != $('#orgChekDt').val()) {
                var sc0101DtCheck = fnAjaxAction2("sc/sc0101ICheckInsert.hdwp", JSON.stringify(param), 'POST');
                if (sc0101DtCheck) {
                    alert("동일한 일자의 " + $('#chekTyCd option:selected').text() + "이 등록되어 있습니다.");
                    return;
                }
                param.orgChekDt = $('#orgChekDt').val();
                param.saveType = 'U';
            } else if (editedRowItems.length == 0 && ('${sc01VO.limsId}').includes($('#limsId').val())) {
                //수검자가 변경되었는지? → 확정일때는 할 필요없음
                //체크리스트 수정 없이 문자발송만 되도록 요청 2019.01.15 안전실 - 이은이
                /*if(type == 1) {
                    alert("수정된 체크리스트가 없습니다.");
                    return;
                }*/
                param.saveType = 'N';
            } else
                param.saveType = 'U';
        }
        //지적사항, 재확정 등등 수정못함.
        var cps = parseInt($('#sc0101Iform').find('#chekProgsSeq').val());
        if (cps < 2 && '${sc01VO.saveType}' != 'newInsert') {
            //확정이 된 데이터인지 체크
            //점검일자를 바꾼 경우 진행상태는 변경 전 점검일자로 조회한다
            var ccnfmParam = $.extend({}, param);
            if (!fnIsEmpty(param.orgChekDt))
                ccnfmParam.chekDt = param.orgChekDt;
            var sc0101Ccheck = fnAjaxAction2("sc/sc0101ICheckCcnfm.hdwp", JSON.stringify(ccnfmParam), 'POST');
            if (sc0101Ccheck.exception) {
                alert("진행상태를 확인할 수 없습니다.");
                return;
            } else if (sc0101Ccheck.chekProgsSeq != null) {
                cps = sc0101Ccheck.chekProgsSeq;
                if (cps > 1) {
                    alert("이미 확정된 데이터 입니다.\n다시 목록으로 돌아갑니다.");
                    //목록으로
                    $('#sc0101IBtn03').click();
                    return;
                }
            }
        }

        if (type == 2)
            sUrl = "sc/insertTbHschk008DConfirm.hdwp";

        var msg = "저장하시겠습니까?";
        if (type == 2) {
            msg = "확정 후에는 지적 사항을 수정할 수 없습니다.\n확정하시겠습니까?";
            if (param.saveType == 'I' || param.saveType == 'U')
                msg = "변경된 내용 자동 저장 후 확정됩니다.\n" + msg;
        }

        //SMS정보
        param.cm06VO = smsInfoSaveData();
        //sms msg가 입력되지 않음.
        if (param.cm06VO.saveType == "noVali")
            return;
        if (param.cm06VO.saveType != "noData")
            msg = "· SMS 수신 사원들이 선택되었습니다.\n" + msg;

        if (!confirm(msg))
            return;

        param.chekResultRegYn = '1'; 	//점검결과등록여부
        param.chekProgsStatCd = '21'; 	//점검진행상태코드, 수정21 수정불가11
        param.userNm = '${session.userNm}';
        param.chekPerfmCnfmerDeptNm = '${session.deptNm}';
        param.chekPerfmCnfmerPositNm = '${session.roleNm}';

        if (type == 2) {
            param.userId = '${session.userId}';
            param.userNm = '${session.userNm}';
        }

        //alert("확인:::"+JSON.stringify(param));
        var saveType = fnAjaxAction2(sUrl, JSON.stringify(param), 'POST');
        if (Math.abs(saveType) > 0) {
            var rMsg = ' 저장이 완료되었습니다.';
            if (cps < 2)
                rMsg += '\n\n· 해당 체크리스트를 [확정]하셔야 ' + $('#limsNm').val() + '님에게 알림이 설정됩니다.';
            if (type == 2)
                rMsg = '확정되었습니다.';
            alert(rMsg);
            //다시 목록으로..
            $('#sc0101IBtn03').click();
        }
    }

    function fnGridResize(size) {
        if (size < 0) {
            var dHeight = $(window).height() - 400;
            if ($('#grid_sc0101I').height() + (size) < dHeight)
                return;
        }
        $('#grid_sc0101I').height($('#grid_sc0101I').height() + (size));
        AUIGrid.resize("#grid_sc0101I");
        $('.subLeft').height($('.subLeft').height() + (size));
    }

    function initBtnEventSc0101I(modeObj) {
        //브랜드 찾기
        $('#sc0101IBtn04').click(function () {
            var returnVal = gfncShowWindow("cm/cm1201P.hdwp", "브랜드관리", 500, 410, null, "sc0101Iform");
        });

        // 수검자 찾기
        $('#sc0101IBtn07').click(() => {
            gfncShowWindow(
                "sc/sc0102P.hdwp?brofc=" + $('#brofc').val(),
                "수검자찾기",
                1200,
                450,
                null,
                "sc0101Iform");
        });

        //목록
        $('#sc0101IBtn03').click(function () {
            var data = {};
            //점검일자
            data.chekDt1 = $("#sc0101Isearch").find("#sChekDt1").val();
            data.chekDt2 = $("#sc0101Isearch").find("#sChekDt2").val();
            //점명
            data.brofc = $("#sc0101Isearch").find("#sBrofc").val();
            //브랜드명
            data.brandNm = $("#sc0101Isearch").find("#sBrandNm").val();
            //점검유형
            data.chekTyCd = $("#sc0101Isearch").find("#sChekTyCd").val();
            data.saveType = "saveSearchD";
            /* 2017-02-01 위 코드로 수정 → 목록클릭시 조회조건 살려주기
            data.saveType = "saveSearch"; */

            fnViewPage('sc/sc0101M.hdwp', 'sc0101IDiv', data);
        });
        //저장
        $('#sc0101IBtn02').click(function () {
            if (validateImprovements()) {
               alert('개선사항은 10자 이상 입력해야 합니다.');
               return;
            }
            //fnSc0101Isave(1);

            FileObj.callBack = function () {
                fnSc0101Isave(1);
            }
            FileObj.startUpload();
        });
        //수정
        $('#sc0101IBtn01').click(function () {
            //결재 - hide가 아니면 체크
            if (!cmnApprLineDtlCheck("sc0101Iform"))
                return;

            //1이면 확정버튼 활성화 그외는 비활성화, 1이 아닐경우 지적사항, 현장평가 수정불가, 1일경우 개선사항 수정 불가능
            var sChekStepCd = $('#sc0101Iform').find('#chekProgsStepCd').val();
            if (sChekStepCd == 'A') {
                initEditMode('step1');
                //결재버튼 hide
                $('#sc0101IBtn06').hide();
            } else {
                //팝업..
                fnpopSet([2, 3], "sc0101IDiv", "sc0101Iform", "edit", 2);

                AUIGrid.setProperty("#grid_sc0101I", "editableOnFixedCell", false); //editingOnKeyDown 토글

                modeObj = $('#subWrap').viewMode({
                    mode: 'edit' 	//edit, view
                });
                //grid edit
                AUIGrid.setProperty("#grid_sc0101I", "editable", true);
                //확정버튼 hide
                $('#sc0101IBtn05').hide();

                //연구소가 아니면 결재버튼 숨김
                if ('${session.labSeYn}' != 'Y') {
                    $('#sc0101IBtn06').hide();
                    $('#sc0101IBtn07').hide();
                    $('#sc0101IBtn08').hide();  //삭제
                }
            }
            //브랜드 버튼 숨김
            $('#sc0101IBtn04').hide();
        });
        //확정
        $('#sc0101IBtn05').click(function () {
            fnSc0101Isave(2);
        });
        //팝업(결재)
        $('#apprBtn').click(function () {
            fnpopSet([2], "sc0101IDiv", "sc0101Iform", modeObj.getMode(), 1);
        });
        //팝업(SMS)
        $('#smsBtn').click(function () {
            fnpopSet([3], "sc0101IDiv", "sc0101Iform", modeObj.getMode(), 1);
        });
        //결재버튼클릭
        $('#sc0101IBtn06').click(function () {
            //현장평가 감점에 대한 개선사항등록이 완료되었는지 확인
            var gridData = AUIGrid.getGridData("#grid_sc0101I");
            for (var i in gridData) {
                var item = gridData[i];
                if (Math.abs(item.chekResultScore) > 0) {
                    if (fnIsEmpty($.trim(item.chekImproDesc))) {
                        alert("[No." + (parseInt(i) + 1) + "] 개선사항을 등록하세요.");
                        AUIGrid.setSelectionByIndex("#grid_sc0101I", i, 16);
                        AUIGrid.openInputer("#grid_sc0101I");
                        return;
                    }
                }
            }

            //결재진행확인
            var param = $('#sc0101Iform').serializeFormJSON();
            param.chekTyCd = $('#sc0101Iform').find('#chekTyCd').val();
            param.cm11VO = apprLineDtlSaveData();
            if (param.cm11VO.saveType == 'noData' || param.cm11VO.saveType == 'noEdit')
                return;

            //변경된 데이터 확인 - 개선사항
            var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0101I");
            if (editedRowItems.length > 0) {
                //validation check
                if (formValidationCheck("sc0101Iform"))
                    return;

                param.saveSc01VOLst = editedRowItems;
                param.saveType = "update";
            }

            var msg = "·결재라인이 지정되어있습니다.\n 저장하시겠습니까?";
            //SMS정보
            param.cm06VO = smsInfoSaveData();
            //sms msg가 입력되지 않음.
            if (param.cm06VO.saveType == "noVali")
                return;
            if (param.cm06VO.saveType != "noData")
                msg = "·SMS 수신 사원들이 선택되었습니다.\n" + msg;

            if (!confirm(msg))
                return;

            //결제 재목
            param.cm11VO.subject = $('#chekTyCd option:selected').text() + ' ' + $('#chekRegSeq').val() + ' '
                + $('#chekDt').val() + ' ' + $('#brofc option:selected').text() + ' '
                + $('#brandNm').val() + ' ' + $('#chekObjSeq').val();

            param.userId = "${session.userId}";
            param.userNm = "${session.userNm}";

            var saveType = fnAjaxAction2("sc/sc0101IApprSave.hdwp", JSON.stringify(param), 'POST');
            if (Math.abs(saveType) > 0) {
                alert('상신되었습니다.');
                //다시 목록으로..
                $('#sc0101IBtn03').click();
            }
        });
        //삭제
        $('#sc0101IBtn08').click(function () {
            //결재상태확인 - 결재중 또는 결재완료 수정 불가
            if (!cmnApprLineDtlCheck("sc0101Iform"))
                return;

            if (!confirm("삭제하시겠습니까?"))
                return;

            //삭제로..
            var param = $('#sc0101Iform').serializeFormJSON();
            param.chekTyCd = $('#sc0101Iform').find('#chekTyCd').val();

            var returnValue = fnAjaxAction("sc/deleteCheckList.hdwp", param);
            if (returnValue != null && returnValue > 0) {
                alert("삭제되었습니다.");
                $('#sc0101IBtn03').click();
            }
        });
        $('#sc0101IBtn09').click(function () {
            fnGridResize(100);
        });
        $('#sc0101IBtn10').click(function () {
            fnGridResize(-100);
        });
        //EXCEL
        $("#sc0101IBtn11").click(function () {
            AUIGrid.setProperty("#grid_sc0101I", "exportURL", "export.hdwp");
            var exportProps = {
                fileName: "체크리스트", headers: [{
                    text: ""
                }, {
                    text: $('#chekTyCd option:selected').text() + " ( 점명 : " + $('#brofc option:selected').text() + ", 브랜드 : " + $("#brandNm").val() + " )",
                    height: 24,
                    style: {
                        fontSize: 20,
                        textAlign: "center",
                        fontWeight: "bold",
                        underline: true,
                        background: "#DAD9FF"
                    }
                }, {
                    text: "점검자 : " + $("#checkNm").val(), style: {textAlign: "right"}
                }, {
                    text: "점검일 : " + $("#chekDt").val(), style: {textAlign: "right"}
                }, {
                    text: "", height: 5, style: {background: "#555555"} // 빈줄 색깔 경계 만듬
                }]
            };
            AUIGrid.exportToXlsx("#grid_sc0101I", true, exportProps);
        });

        $('#BtnExcel').click(function () {
            AUIGrid.setProperty("#grid_sc0101I", "exportURL", "export.hdwp");
            AUIGrid.exportToXlsx("#grid_sc0101I", false, {});
        });
        $('#sc0101IBtn12').click(function () {
            if (!confirm("저장하시겠습니까?")) {
                return;
            }
            FileObj.callBack = function () {
                sc01Save();
            }
            FileObj.startUpload();
        });

        function validateImprovements() {
            const items = AUIGrid.getGridData('#grid_sc0101I');

            for (let idx in items) {
                const chekImproDesc = items[idx].chekImproDesc;

                if (chekImproDesc == null || chekImproDesc.trim() === '') {
                    continue;
                }

                if (chekImproDesc.length < 10) {
                    AUIGrid.setSelectionByIndex('#grid_sc0101I', idx, 16);
                    return true;
                }
            }

            return false;
        }
    }

    function sc01Save() {
        var param = {};
        param.fileId = $('#sc0101Iform').find('#fileId').val();
        param.chekTyCd = $('#sc0101Iform').find('#chekTyCd').val();
        param.chekRegSeq = $('#sc0101Iform').find('#chekRegSeq').val();
        param.chekDt = $('#sc0101Iform').find('#chekDt').val();
        param.chekObjCd = $('#sc0101Iform').find('#chekObjCd').val();
        param.chekObjSeq = $('#sc0101Iform').find('#chekObjSeq').val();
        var fileSave = fnAjaxAction2("sc/updateFileInfo.hdwp", JSON.stringify(param), 'POST');
        if (Math.abs(fileSave) > 0) {
            var rMsg = '파일저장이 완료되었습니다.';
            alert(rMsg);
        }
    }

    //브랜드 팝업 리턴
    function getReturnValue(returnValue) {
        $('#sc0101Iform').find('#chekObjCd').val(returnValue.brandMstCd);
        $('#sc0101Iform').find('#brandNm').val(returnValue.brandNm);
        $('#sc0101Iform').find('#brofc').val(returnValue.brofc);
    }

    function getUserReturnValue(returnValue) {
        $('#sc0101Iform').find('#limsId').val(returnValue.userId);
        $('#sc0101Iform').find('#limsNm').val(returnValue.userNm);
    }

    function fnRetunValueAddImgCnt(returnValue, rowIndex) {
        var item = {};
        item.addImg = returnValue;
        AUIGrid.updateRow("#grid_sc0101I", item, rowIndex);
    }
</script>
<div id="sc0101IDiv">
    <article class="subConStit">
        <h6>체크리스트 상세 (백화점)</h6>
        <div class="tbBtnBox">
            <button type="button" id="sc0101IBtn09" class="oneBtn">
                <span style="font-weight: bold; font-size: 20px">+</span>
            </button>
            <button type="button" id="sc0101IBtn10" class="oneBtn">
                <span style="font-weight: bold; font-size: 25px">-</span>
            </button>
            <button id="BtnExcel" class="tbBtn">엑셀</button>
            <!--  	<button type="button" id="sc0101IBtn11" class="tbBtn">EXCEL</button> -->
        </div>
    </article>
    <div id="subWrap">
        <!-- 조회조건 리턴 할 것-->
        <form id="sc0101Isearch" name="sc0101Isearch">
            <input type="hidden" id="sChekDt1" name="sChekDt1" value="${sc01VO.sChekDt1}"/>
            <input type="hidden" id="sChekDt2" name="sChekDt2" value="${sc01VO.sChekDt2}"/>
            <input type="hidden" id="sBrofc" name="sBrofc" value="${sc01VO.sBrofc}"/>
            <input type="hidden" id="sBrandNm" name="sBrandNm" value="${sc01VO.sBrandNm}"/>
            <input type="hidden" id="sChekTyCd" name="sChekTyCd" value="${sc01VO.sChekTyCd}"/>
        </form>
        <!-- //조회조건 리턴 할 것-->

        <form id="sc0101Iform" name="sc0101Iform" onsubmit="return false;">
            <input type="hidden" id="chekRegSeq" name="chekRegSeq" value="${sc01VO.chekRegSeq}"/>
            <input type="hidden" id="chekObjCd" name="chekObjCd" value="${sc01VO.chekObjCd}"/>
            <!-- 변경 전 점검일자(점검일자 수정 여부 판단용, name 없음 : 폼 전송 대상 아님) -->
            <input type="hidden" id="orgChekDt" value="${sc01VO.chekDt}"/>
            <input type="hidden" id="chekObjSeq" name="chekObjSeq" value="1"/>
            <input type="hidden" id="chekTpFgCd" name="chekTpFgCd" value="1"/> <!-- 점검유형의 하위코드(확인해야함) -->
            <input type="hidden" id="chekTotscVal" name="chekTotscVal" value="${sc01VO.chekTotscVal}"/>
            <input type="hidden" id="chekProgsSeq" name="chekProgsSeq" value="${sc01VO.chekProgsSeq}"/>
            <input type="hidden" id="chekProgsStepCd" name="chekProgsStepCd" value="${sc01VO.chekProgsStepCd}"/>
            <input type="hidden" id="apprId" name="apprId" value="${sc01VO.apprId}"/>
            <input type="hidden" id="smsId" name="smsId" value="${sc01VO.smsId}"/>
            <input type="hidden" id="userId" name="userId" value='${session.userId}'/>
            <input type="hidden" id="labSeYn" name="labSeYn" value='${session.labSeYn}'/>
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th class="ensTh wd10p">점검유형</th>
                    <td>
                        <select id="chekTyCd" name="chekTyCd" class="wd200 anAble inputCheck"></select>
                    </td>
                    <th class="ensTh wd10p">점명</th>
                    <td>
                        <select id="brofc" name="brofc" class="wd120 anAble inputCheck"></select>
                    </td>
                    <th class="ensTh wd10p">브랜드</th>
                    <td>
                        <input type="text" id="brandNm" name="brandNm" readonly="readonly" value="${sc01VO.brandNm}"
                               class="inputCheck">
                        <button type="button" id="sc0101IBtn04" name="sc0101IBtn04" class="tbBtn">찾기</button>
                    </td>
                </tr>
                <tr>
                    <th class="ensTh wd10p">점검일자</th>
                    <td>
                        <div id="dateBox" class="dateBox"><input type="text" id="chekDt" name="chekDt"
                                                                 class="inputCheck wd100p" readonly="readonly"
                                                                 value="${sc01VO.chekDt}"/></div>
                    </td>
                    <th class="ensTh wd10p">점검자</th>
                    <td>
                        <c:if test="${sc01VO.checkId == null or sc01VO.checkId == ''}">
                            <input type="hidden" id="checkId" name="checkId" value="${session.userId}"
                                   class="inputCheck"/>
                            <input type="text" id="checkNm" name="checkNm" value="${session.userNm}" readonly="readonly"
                                   class="inputCheck wd50p"/>
                        </c:if>
                        <c:if test="${sc01VO.checkId != null and sc01VO.checkId != ''}">
                            <input type="hidden" id="checkId" name="checkId" value="${sc01VO.checkId}"
                                   class="inputCheck"/>
                            <input type="text" id="checkNm" name="checkNm" value="${sc01VO.checkNm}" readonly="readonly"
                                   class="inputCheck wd50p"/>
                        </c:if>
                    </td>
                    <th class="wd10p ensTh">수검자</th>
                    <td>
                        <input type="hidden" id="limsId" name="limsId" value="${sc01VO.limsId}"/>
                        <input type="text" id="limsNm" name="limsNm" value="${sc01VO.limsNm}" readonly="readonly"
                               class="anAble inputCheck"/>
                        <button type="button" id="sc0101IBtn07" name="sc0101IBtn07" class="tbBtn">찾기</button>
                    </td>
                </tr>
                <tr>
                    <th class="wd10p">파일첨부</th>
                    <td colspan="5">
                        <input type="hidden" id="fileId" name="fileId" value="${sc01VO.fileId}"/>
                        <input type="hidden" id="fileSe" name="fileSe" value="SC01"/>
                        <div id="fileManageDiv">  <!-- 파일업로드 디자인 작업 필요-->
                            <div id="fileuploader">파일추가</div>
                            <div id="fileuploaderOutput"></div>
                        </div>
                        <button type="button" id="sc0101IBtn12" class="tbBtn" style="float: right;">저장</button>
                    </td>
                </tr>
            </table>
            <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
            <div id="grid_sc0101I" class="mgT5 w100p gridResize"></div>
        </form>

        <!-- SMS페이지 펼침 -->
        <article id="smsArtice">
            <div class="w100p" style="margin-top: 10px;">
                <div id="smsBtn" class="alertBtn">문자발송</div>
                <form id="smsForm" onsubmit="return false;">
                    <input type="hidden" id="smsSe" name="smsSe" value="SC02"/>
                    <input type="hidden" id="smsId" name="smsId"/>
                </form>
            </div>
            <div id="smsDiv"></div>
        </article>

        <!--결재페이지 펼침 -->
        <div id="apprDivT">
            <article id="apprArtice">
                <div class="w100p" style="margin-top: 10px;">
                    <div id="apprBtn" class="alertBtn">결재</div>
                    <form id="apprForm" onsubmit="return false;">
                        <input type="hidden" id="apprSe" name="apprSe" value="SC01"/>
                        <input type="hidden" id="apprId" name="apprId"/>
                    </form>
                </div>
                <div id="apprDiv"></div>
            </article>
        </div>

        <article class="subConStit">
            <div class="tbBtnBox" style="margin-top: 0px;">
                <button type="button" id="sc0101IBtn08" class="tbBtn">삭제</button>
                <button type="button" id="sc0101IBtn01" class="tbBtn">수정</button>
                <button type="button" id="sc0101IBtn02" class="tbBtn">저장</button>
                <button type="button" id="sc0101IBtn06" class="tbBtn">결재</button>
                <button type="button" id="sc0101IBtn05" class="tbBtn">확정</button>
                <button type="button" id="sc0101IBtn03" class="tbBtn">목록</button>
            </div>
        </article>
    </div>
</div>