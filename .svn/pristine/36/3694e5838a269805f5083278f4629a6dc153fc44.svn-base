<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    $(document).ready(() => {
        fnDatePickerImg("chngDate1");
        fnDatePickerImg("chngDate2");
        $('#chngDate1').val(fnGetToday(12, 0));
        $('#chngDate2').val(fnGetToday(0, 0));

        //콤보 상태 L33
        var stateLst = fnAjaxAction("/cm01/selectCodeCombo.lims", {code: 'L33'});
        jsonComboForm("state", "NON", '', "rs0301MsearchForm", stateLst);
        //기술책임자
        var skilIdLst = fnAjaxAction("rs/selectRs0102Plist.lims", {rsfcSe: "L30002"});
        jsonComboForm("skil", "${session.userId}", "ALLNAME", "rs0301MsearchForm", skilIdLst);

        initGrid(stateLst);
        initBtnEvent();

        //기본조회
        $('#rs0301Mbtn01').click();
    });

    function searchGridRs0301M() {
        fn_search_grid("rs/selectRsStrinDiarCnfmList.lims", "rs0301MsearchForm", "#grid_rs0301M");
    }

    function initGrid(stateLst) {
        var columnLayout = [{
            dataField: "strinDiarIdx",
            headerText: "배지분석일지IDX",
            visible: false,
        }, {
            dataField: "strinMstCd",
            headerText: "표준균주코드",
            visible: false
        }, {
            dataField: "pcouCd",
            headerText: "분양코드",
            visible: false
        }, {
            dataField: "stdCd",
            headerText: "표준용코드",
            visible: false
        }, {
            dataField: "workCd",
            headerText: "작업용코드",
            visible: false
        }, {
            dataField: "diarType",
            headerText: "DIAR_TYPE",
            visible: false
        }, {
            dataField: "strinNm",
            headerText: "표준균주명",
            style: "tbLft",
            width: "20%"
        }, {
            dataField: "strinAbrv",
            headerText: "표준균주약어",
            style: "tbLft",
            width: "10%"
        }, {
            dataField: "strinNngNo",
            headerText: "관리번호",
            style: "tbLft",
            width: "25%"
        }, {
            dataField: "cultCnterSe",
            headerText: "분양기관코드",
            visible: false
        }, {
            dataField: "cultCnterNm",
            headerText: "분양기관",
            width: "10%",
            style: "tbLft"
        }, {
            dataField: "cultDt",
            headerText: "분양일자",
            width: "10%"
        }, {
            dataField: "rstVal",
            headerText: "결과&nbsp;/&nbsp;기준",
            width: "10%"
        }, {
            dataField: "chngId",
            headerText: "작성자아이디",
            visible: false
        }, {
            dataField: "chngNm",
            headerText: "작성자",
            width: "8%"
        }, {
            dataField: "chngDate",
            headerText: "요청일",
            width: "10%"
        }, {
            dataField: "skilId",
            headerText: "기술책임자아이디",
            visible: false
        }, {
            dataField: "skil2Id",
            headerText: "기술책임자2아이디",
            visible: false
        }, {
            dataField: "skilNm",
            headerText: "기술책임자",
            width: "8%"
        }, {
            dataField: "substId",
            headerText: "substId",
            visible: false
        }, {
            dataField: "subst2Id",
            headerText: "subst2Id",
            visible: false
        }, {
            dataField: "substNm",
            headerText: "대결자",
            width: "8%",
            visible: false,
        }, {
            dataField: "subst2Nm",
            headerText: "대결자2",
            width: "8%",
            visible: false,
        }, {
            dataField: "skilCnfmDate",
            headerText: "기책확인일",
            width: "10%"
        }, {
            dataField: "state",
            headerText: "진행상태",
            width: "8%",
            labelFunction: (rowIndex, columnIndex, value, headerText, item) => {
                return gridComboLabel(stateLst, value);
            }
        }];

        var auiGridProps = {
            selectionMode: "multipleCells",
            showRowCheckColumn: true,
            enableSorting: true,
            showRowNumColumn: true,
            rowNumHeaderText: "번호",
            noDataMessage: "결재 목록이 없습니다.",
            height: gridHeight("grid_rs0301M")
        };
        // 실제로 #grid_wrap 에 그리드 생성
        AUIGrid.create("#grid_rs0301M", columnLayout, auiGridProps);

        AUIGrid.bind("#grid_rs0301M", "cellDoubleClick", (event) => {
            if (event.item == null || event.item.length <= 0) {
                alert("선택된 데이터가 없습니다.");
                return;
            }
            //분석일지 팝업
            new LayerPop('subWrap',
                'rs/rs0103P.lims?strinDiarIdx='
                + event.item.strinDiarIdx
                + '&strinMstCd='
                + event.item.strinMstCd
                + '&pcouCd='
                + event.item.pcouCd
                + '&stdCd='
                + event.item.stdCd
                + '&workCd='
                + event.item.workCd
                + '&diarType='
                + event.item.diarType).open();
        });
    }

    function initBtnEvent() {
        // 조회
        $('#rs0301Mbtn01').click(() => {
            searchGridRs0301M();
        });

        // 승인
        $('#rs0301Mbtn02').click(() => {
            const checkedRowItems = AUIGrid.getCheckedRowItems("#grid_rs0301M");
            if (checkedRowItems.length < 1) {
                alert("선택된 분석일지가 없습니다.\n체크박스를 체크해 주세요");
                return;
            }
            let uptDiarDtlList = [];
            checkedRowItems.forEach((row) => {
                const {skilId, skil2Id, substId, subst2Id, strinDiarIdx} = row.item;
                const userId = '${session.userId}';
                if (!skil2Id) {
                    if (skilId === userId) {
                        uptDiarDtlList.push({skilId: userId, strinDiarIdx});
                    }
                    if (substId === userId) {
                        uptDiarDtlList.push({substId: userId, strinDiarIdx});
                    }
                }
                if (skil2Id) {
                    if (skilId === userId) {
                        uptDiarDtlList.push({skilId: userId, strinDiarIdx});
                    }
                    if (substId === userId) {
                        uptDiarDtlList.push({substId: userId, strinDiarIdx});
                    }
                    if (skil2Id === userId) {
                        uptDiarDtlList.push({skil2Id: userId, strinDiarIdx});
                    }
                    if (subst2Id === userId) {
                        uptDiarDtlList.push({subst2Id: userId, strinDiarIdx});
                    }
                }
            });
            const param = {uptDiarDtlList};
            // 저장
            if (!confirm(checkedRowItems.length + "건의 분석일지를 승인하시겠습니까?")) {
                return;
            }
            const saveType = fnAjaxAction2("rs/updateRs0301SkillId.lims", JSON.stringify(param), 'POST');

            if (saveType > 0) {
                alert(checkedRowItems.length + "건의 승인이 완료되었습니다.");
                searchGridRs0301M();
            }
        });
    }
</script>

<div id="subWrap">
    <div id="rs0301Mdiv">
        <article class="subConStit">
            <h6>분석일지결재목록</h6>
            <div class="tbBtnBox">
                <button type="button" id="rs0301Mbtn01" class="tbBtn">조회</button>
                <button type="button" id="rs0301Mbtn02" class="tbBtn">승인</button>
            </div>
        </article>
        <form id="rs0301MsearchForm" name="rs0301MsearchForm" onsubmit="return false;">
            <table class="tb02 mgT5 mgB5">
                <tr>
                    <th>승인요청일</th>
                    <td colspan="3">
                        <div class="dateBox"><input type="text" id="chngDate1" name="chngDate1"/></div>
                        <span class="mgL5 mgR5"> ~ </span>
                        <div class="dateBox"><input type="text" id="chngDate2" name="chngDate2"/></div>
                    </td>
                    <th>진행상태</th>
                    <td>
                        <select id="state" name="state" class="wd100p"></select>
                    </td>
                </tr>
                <tr>
                    <th>표준균주명</th>
                    <td>
                        <input type="text" id="strinNm" name="strinNm" class="wd100p">
                    </td>
                    <th>관리번호</th>
                    <td>
                        <input type="text" id="strinNngNo" name="strinNngNo" class="wd100p">
                    </td>
                    <th>기술책임자</th>
                    <td>
                        <input type="hidden" id="userId" name="userId" value="${session.userId}">
                        <select id="skil" name="skil" class="wd100p" disabled="disabled"></select>
                    </td>
                </tr>
            </table>
            <!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
            <div id="grid_rs0301M" class="mgT5 w100p gridResize"></div>
        </form>
    </div>
    <div id="popDiv"></div>
</div>