$.fn.viewMode = function (modeOpt) {
    var obj = this;
    var modeOption = null;
    //alert:alertForm, sms:smsForm, apper:alertForm 폼이름은 같은걸로 상정한다.
    modeOption = $.extend({
        mode: 'view', // 보기모드 view:상세보기, edit:저장
        auth: false, //수정 버튼 권한
        fileObj: null,
        fileObj2: null,
        editObj: null,
        alertAt: false,
        smsAt: false,
        apprAt: false,
        callBack: null
    }, modeOpt);

    //공통div 존재 여부 확인
    if ($(this).find('#alertForm').length > 0) {
        modeOption.alertAt = true;
    }
    if ($(this).find('#smsForm').length > 0) {
        modeOption.smsAt = true;
    }
    if ($(this).find('#apprForm').length > 0) {
        modeOption.apprAt = true;
    }
    //보기모드인 경우
    if (modeOption.mode == 'view') {
        detailViewMode($(this), modeOption);
    } else if (modeOption.mode == 'edit') {
        detailEditMode($(this), modeOption);
        if (typeof editResize === 'function') editResize();
    } else if (modeOption.mode == 'view2') {
        detailViewMode2($(this), modeOption);
    }

    this.getMode = function () {
        return modeOption.mode;
    }

    return this;

}

function editResize() {
    if (typeof $.fn.matchHeight._update() === 'undefined') {
        $('.subLeft').matchHeight({
            target: $('.subRightCon')
        });
    } else {
        $.fn.matchHeight._update();
    }
}

function detailEditMode(wrapObj, modeOption) {
    wrapObj.disabled(false);
    wrapObj.find('.ui-datepicker-trigger').show();
    wrapObj.find('.ajax-file-upload-progress').show();
    wrapObj.find('.ajax-upload-dragdrop').show();
    var fileBtnArray = wrapObj.find('.ajax-file-upload-red');
    fileBtnArray.each(function () {
        if ($(this).text() == '삭제') {
            $(this).css("display", "inline-block");
        }
    });
    //공통 팝업
    if (modeOption.alertAt) { //parent().parent().find('.mainConMorePage button')
        wrapObj.find('#alertForm').parent().parent().show();
        if (modeOption.mode == 'edit') {
            if (typeof alertReset === 'function') alertReset();
        }
    }
    if (modeOption.smsAt) {
        wrapObj.find('#smsForm').parent().parent().show();
        if (modeOption.mode == 'edit')
            if (typeof smsReset === 'function') smsReset();
    }
    if (modeOption.apprAt) {
        wrapObj.find('#apprForm').parent().parent().show();
    }

    //에디터
    if (typeof (modeOption.callBack) == 'function') {
        modeOption.callBack();
    }

    //버튼
    var btnArray = wrapObj.find('button');
    //alert(wrapObj.find('button').parent().html());
    btnArray.each(function () {
        if ($(this).text() != '수정') {
            $(this).show();
        } else {
            $(this).hide();
        }
    });

}

function detailViewMode(wrapObj, modeOption) {
    wrapObj.disabled(true);
    wrapObj.find('.ui-datepicker-trigger').hide();
    wrapObj.find('.ajax-file-upload-progress').hide();
    wrapObj.find('.ajax-upload-dragdrop').hide();      // 파일추가 버튼
    wrapObj.find('.ajax-file-upload-red').hide();  // 삭제등 버튼
    if (!modeOption.auth) { // 권한 여부 작성자, 연구소
        if (modeOption.alertAt) { //parent().parent().find('.mainConMorePage button')
            wrapObj.find('#alertForm').parent().parent().hide();
        }
        if (modeOption.smsAt) {
            wrapObj.find('#smsForm').parent().parent().hide();
        }
        if (modeOption.apprAt) {
            wrapObj.find('#apprForm').parent().parent().hide();
        }
    } else {
        if (modeOption.alertAt) { //parent().parent().find('.mainConMorePage button')
            wrapObj.find('#alertForm').parent().parent().show();
        }
        if (modeOption.smsAt) {
            wrapObj.find('#smsForm').parent().parent().show();
        }
        if (modeOption.apprAt) {
            wrapObj.find('#apprForm').parent().parent().show();
        }
    }

    var btnArray = wrapObj.find('button');
    //alert(wrapObj.find('button').parent().html());
    btnArray.each(function () {
        if ($(this).text() != '수정' && $(this).text() != '목록' && $(this).text() != '출력') {
            $(this).hide();
        }

        if (modeOption.auth && $(this).text() == '수정') {
            $(this).show();
        } else if ($(this).text() == '수정') {
            $(this).hide();
        }

    });
}

function detailViewMode2(wrapObj, modeOption) {
    wrapObj.disabled(false);
    wrapObj.find('.ui-datepicker-trigger').show();
    wrapObj.find('.ajax-file-upload-progress').show();
    wrapObj.find('.ajax-upload-dragdrop').show();      // 파일추가 버튼
    wrapObj.find('.ajax-file-upload-red').show();  // 삭제등 버튼
    if (!modeOption.auth) { // 권한 여부 작성자, 연구소
        if (modeOption.alertAt) { //parent().parent().find('.mainConMorePage button')
            wrapObj.find('#alertForm').parent().parent().hide();
        }
        if (modeOption.smsAt) {
            wrapObj.find('#smsForm').parent().parent().hide();
        }
        if (modeOption.apprAt) {
            wrapObj.find('#apprForm').parent().parent().hide();
        }
    } else {
        if (modeOption.alertAt) { //parent().parent().find('.mainConMorePage button')
            wrapObj.find('#alertForm').parent().parent().show();
        }
        if (modeOption.smsAt) {
            wrapObj.find('#smsForm').parent().parent().show();
        }
        if (modeOption.apprAt) {
            wrapObj.find('#apprForm').parent().parent().show();
        }
    }

    var btnArray = wrapObj.find('button');
    //alert(wrapObj.find('button').parent().html());
    btnArray.each(function () {
        if ($(this).text() != '수정' && $(this).text() != '목록' && $(this).text() != '출력') {
            $(this).hide();
        }

        if (modeOption.auth && $(this).text() == '수정') {
            $(this).show();
        } else if ($(this).text() == '수정') {
            $(this).hide();
        }

    });
}

/*
 * 읽기모드
 * 호환성 보기 모드일때 readonly는 미작동
 * readonly submit 값 전송 true, disabled submit 값 전송 false
 *
 * textarea 1. 순수 textarea , 2. webEditor -> css : editor
 * 파일업로드 플러그인 파일 등록 버튼도 input
 */
$.fn.disabled = function (disable) {
    var array = $(this).find("input, select, textarea");
    array.each(function () {
        var elementType = $(this).prop('type');
        if (elementType == 'textarea') {
            if ($(this).hasClass("editor") === true) {
                if (disable) {
                    $(this).hide();
                    $(this).parent().append("<div style='word-break:break-all; word-wrap:break-word;'>" + $(this).val() + "</div>");
                } else {
                    $(this).nextAll().remove();
                }
            } else {
                $(this).css('height', 'auto');
                $(this).height(this.scrollHeight);
            }
        }

        if ($(this).hasClass('anAble') == true) {
            $(this).prop("disabled", true);
        } else {
            $(this).prop("disabled", disable);
        }
    });
    return this;
}

/*
 * 읽기모드 (checkBox 값 초기화)
 * 호환성 보기 모드일때 readonly는 미작동
 * readonly submit 값 전송 true, disabled submit 값 전송 false
 */
$.fn.checkDisabled = function (disable) {
    var array = $(this).find("input");
    array.each(function () {
        $(this).prop("disabled", disable);
        if (disable) {
            $(this).val('');
            $(this).prop('checked', false);
        }
    });
    return this;
}

/*
 * 권한처리(버튼)
 * button css : auth
 */
$.fn.authArtice = function (auth) {
    var array = $(this).find("tr[class*=auth], button[class*=auth]");
    if (!auth) {
        array.each(function (idx) {
            $(this).hide();
        });
    }
    return this;
}

/*
 * role별 권한처리
 * button css : auth
 */
$.fn.roleAuth = function (auth, role) {
    var array = $(this).find("article, tr, button");
    array.each(function (idx) {
        if ($(this).hasClass(role) === true) {
            if (auth) {
                $(this).show();
            } else {
                $(this).hide();
            }
        }
    });
    return this;
}

/*
 * 초기화
 */
$.fn.reset = function () {
    //return fnReadOnly( this, true );
    var array = $(this).find("input, select, textarea");
    array.each(function () {
        if ($(this).hasClass("reset") === true) {
            $(this).val('');
        }
    });
    return this;
}

/*
 * 초기화
 * mainFrame.jsp
 * $('.subLeft').matchHeight({
		target: $('.subRightCon')
	});
	선행 실행 후 show
 */
var _oldshow = $.fn.show;
$.fn.show = function () {
    $(this).trigger('show');
    var obj = _oldshow.apply(this, arguments);
    $.fn.matchHeight._update();
    return obj;
}
var _oldhide = $.fn.hide;
$.fn.hide = function () {
    $(this).trigger('hide');
    var obj = _oldhide.apply(this, arguments);
    $.fn.matchHeight._update();
    return obj;
}

/*
 * 게시판 플러그인
 */
$.fn.bbsPage = function (options) {
    var bbsOpt;
    var itemCurrent = 1;
    var pageNum = 5;
    var bbsLst = null;

    bbsOpt = $.extend({
        url: null, // ajax login
        item: null, // array item id
        itemCurrent: itemCurrent, // 현재페이지
        next: 1, //다음 페이지
        prev: -1, //이전 페이지
        pageNum: pageNum, //페이지 표시수
        maxPage: 0, //마지막 페이지
        bbsList: []
    }, options);
    itemCurrent = bbsOpt.itemCurrent;
    // 게시판 버튼 이벤트
    btnEvent(bbsOpt);

    //ajax List 내용 조회
    bbsOpt.bbsList = bbsAjax(bbsOpt);
    if (bbsOpt.bbsList.length > 0 && typeof bbsOpt.bbsList[0] != 'undefined' && bbsOpt.bbsList[0].maxPage != null) {
        bbsOpt.maxPage = bbsOpt.bbsList[0].maxPage;
    }
    bbsAppend(bbsOpt);
}

// 게시판 버튼 이벤트
function btnEvent(bbsOpt) {
    $("#" + bbsOpt.item).parent().on("click", "div", function (e) {
        if ($(this).hasClass("mainPrevBtn") === true) { //이전 페이지
            if (bbsOpt.itemCurrent > 1) {
                bbsOpt.itemCurrent = Number(bbsOpt.itemCurrent + bbsOpt.prev);
                bbsOpt.bbsList = bbsAjax(bbsOpt);
                bbsOpt.maxPage = (fnIsNumeric(bbsOpt.bbsList[0].maxPage)) ? bbsOpt.bbsList[0].maxPage : 0;
                bbsAppend(bbsOpt);
            } else {
                alert('처음 페이지입니다.');
            }
        } else if ($(this).hasClass("mainNextBtn") === true) { // 다음 페이지
            if (bbsOpt.maxPage > bbsOpt.itemCurrent) {
                bbsOpt.itemCurrent = Number(bbsOpt.itemCurrent + bbsOpt.next);
                bbsOpt.bbsList = bbsAjax(bbsOpt);
                bbsOpt.maxPage = (fnIsNumeric(bbsOpt.bbsList[0].maxPage)) ? bbsOpt.bbsList[0].maxPage : 0;
                bbsAppend(bbsOpt);
            } else {
                alert('마지막 페이지입니다.');
            }
        } else if ($(this).hasClass("selClBtn") === true) { //현재 페이지 알람 전체 삭제
            alertRelease(bbsOpt);
        }
    });

    $("#" + bbsOpt.item).on("click", "a", function (e) {
        mainSubChange(false);
        fnViewPage($(this).attr("url"), 'contents', null);
        fn_leftMenu($(this).attr("menucd"));
        $('#nav01').text($(this).attr("menunm"));
        $('#nav02').text($(this).attr("menunm"));
    });

}

// 게시판 ajax
function bbsAjax(bbsOpt) {
    var ret = null;
    $.ajax({
        url: bbsOpt.url,
        dataType: 'json',
        type: 'POST',
        async: false,
        data: {pageSize: bbsOpt.pageNum, pageIndex: bbsOpt.itemCurrent},
        success: function (json) {
            ret = json;
        },
        error: function () {
            alert('error');
        }
    });
    return ret;
}

// 게시판 append
function bbsAppend(bbsOpt) {
    var bbsHtml = '';
    var bbsLst = bbsOpt.bbsList;
    if (bbsLst != null && bbsLst.length > 0) {
        //기존 내용 삭제
        $('#' + bbsOpt.item).empty();
        $("#" + bbsOpt.item).parent().find('span').text(bbsOpt.itemCurrent + '/' + bbsLst[0].maxPage);

        for (var idx in bbsLst) {
            bbsHtml += "<li><div class='descBall'></div><a href='#' url='" + bbsLst[idx].linkUrl + "' " +
                "menucd='" + bbsLst[idx].menuCd + "'menuNm='" + bbsLst[idx].menuNm + "'><div>";
            bbsHtml += "[" + bbsLst[idx].tagNm + "] ";
            bbsHtml += bbsLst[idx].subject;
            bbsHtml += "</div></a></li>";
        }
        $('#' + bbsOpt.item).append(bbsHtml);
    } else {
        $('#' + bbsOpt.item).append('<span>표시할 내용이 없습니다.</span>');
        $("#" + bbsOpt.item).parent().parent().find('.mainConMorePage span').text(0 + '/' + 0);
    }
}

//알람 해제
function alertRelease(bbsOpt) {
    if (!(bbsOpt.bbsList != null && bbsOpt.bbsList.length > 0)) {
        alert('해제할 알람이 없습니다.')
        return;
    }
    if (!confirm('해당 페이지의 알림을 해제하시겠습니까.')) {
        return;
    }
    var retVal = 0;
    if (bbsOpt.item == "infoAlert") {
        retVal = fnAjaxAction("/alertRelease1.hdwp", {alerCl: "A"});
    } else {
        retVal = fnAjaxAction("/alertRelease1.hdwp", {alerCl: "B"});
    }

    if (retVal == 1) {
        alert(bbsOpt.bbsList.length + ' 건의 알림이 해제되었습니다.');
        bbsOpt.bbsList = bbsAjax(bbsOpt);
        //기존 내용 삭제
        $('#' + bbsOpt.item).empty();
        if (bbsOpt.bbsList != null) {
            bbsOpt.maxPage = (bbsOpt.bbsList.length > 0 && fnIsNumeric(bbsOpt.bbsList[0].maxPage)) ? bbsOpt.bbsList[0].maxPage : 0;
        }
        bbsAppend(bbsOpt);
    }
}

$.download = function (url, data, method) {
    if (url && data) {
        data = typeof data == 'string' ? data : $.param(data);
        var inputs = '';
        $.each(data.split('&'), function () {
            var pair = this.split('=');
            inputs += '<input type="hidden" name="' + pair[0] + '" value="' + pair[1] + '">';
        });

        $('<form action="' + url + '" method="' + (method || 'post') + '">' + inputs + '</form>').appendTo('body').submit().remove();
    }
}

/*보기 권한 추가 2017-02-02*/
function allViewRole(loginLoleNo, loginLabSeYn, formId) {
    //리턴할 값
    var returnValue = {};
    //해당점 콤보
    var brofcLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code: "P05"});
    returnValue.brofcLst = brofcLst;

    var aRoleNo = Number(loginLoleNo);
    //기본권한 -- 본인점만
    var viewRole = 10;

    // 운영 DB와 개발 DB가 다르기 때문에, 쉽게 리팩토링하기도 어렵고, 또한, 이부분은 적어두지 않으면 까먹기 십상이라..
    // 이전소스 -> 현재 소스 / 변경된 부분 .. 중복권한이라고 해서 식품팀 + 유아휴게실 권한(8), 타층 + 유아휴게실(9)을 같이 주고 싶어서 만들었는데 하필이면,
    // 권한 8,9 번이라서 이런 사태가 발생한다. 식품팀 (17) , 유아휴게실 (6) , 타층 (21) , 중복권한 (8,9)
    //  (aRoleNo > 1 && aRoleNo < 11)   =>  (aRoleNo > 1 && aRoleNo < 8)  || aRoleNo == 10
    // 2023.04.06 (담당자: 이인준, 개발자: 황성태)
    if ((aRoleNo > 1 && aRoleNo < 8) || aRoleNo == 10 || loginLabSeYn == 'Y') { //all 조회 -> 유아휴게실이 여기에 걸린다..그래서 전체조회가 됨.
        viewRole = 1;
        brofcLst.unshift({code: "", codeName: "전체"});
    } else if (aRoleNo > 10 && aRoleNo < 16) {    //그린푸드 직영점만 조회
        viewRole = 2;
        brofcLst.unshift({code: "", codeName: "전체"});
    } else
        brofcLst.unshift({code: "NON", codeName: "선택"});

    //formId가 들어왔을경우에만 셋팅
    if (!fnIsEmpty(formId)) {
        //보기 권한 저장
        $('#' + formId).find("#viewRole").val(viewRole);

        //해당점 셀렉트 박스 설정
        if (parseInt(viewRole) < 10) {
            $('#' + formId).find('#brofc').prop('disabled', false);
        } else {
            $('#' + formId).find('#brofc').prop('disabled', true);
        }
    }

    returnValue.nbrofcLst = brofcLst;
    returnValue.viewRole = viewRole;
    return returnValue;
}