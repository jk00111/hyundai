/**
 * @설명 : contextpath 를 구한다.
 */
function fn_getConTextPath(){
	var hostIndex = location.href.indexOf(location.host) + location.host.length;
	return location.href.substring(hostIndex, location.href.indexOf('/', hostIndex+1));
}

/**************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************
 * fn_RDMS_Viewer : rdms 뷰어호출 (로컬에서 뷰어창 호출안됨.)
 * fnIsEmpty : 입력값이 Null이거나 빈값인지 체크한다.
 * fnIsNumeric : 입력된 값이 Numeric 여부를 체크한다.
 * fnDateFormatCheck : 날짜형식을 체크한다.
 * fnStartLoading : 화면 로딩 이미지를 보여준다.
 * fnStopLoading : 화면 로딩 이미지를 사라지게한다.
 * fnSessionCheck : 서버에서 받은 값으로 세션을 체크한다.
 * fnViewPage : 페이지를 가져온다.
 * fnAjaxAction : ajax로 데이터처리한다.
 * ajaxCombo : 공통 콤보를 읽어온다.
 * ajaxComboForm : 폼에서 공통 콤보를 읽어온다.
 * fn_tab : 탭 생성
 * getCodeList : 일괄조회된 코드목록을 상위코드에 해당하는 목록으로 리턴
 * trim : string trim
 * lpad : string lpad
 * rpad : string rpad
 *************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************/

/**
 * @설명 : rdms 뷰어 호출
 */
function fn_RDMS_Viewer(data) {
  $.ajax({
    url : "rdmsViewer.lims",
    type : "post",
    async : false,
    data : data,
    dataType : "json",
    success : function(data) {
      if (data[1] == 0) {
        alert('데이터가 존재하지 않습니다.');
      } else {
        document.getElementById("vParam").value = data[1];
        var frm = document.getElementById("frmBinder");
        frm.target = "ifrmexcel";// 새창X
        frm.action = 'http://' + data[0] + '/RDMS_ViewerRun/RDMS_ViewerRun.application';
        //frm.method = "post";
        frm.submit();
      }
    },
    error : function() {
      alert("[004]RDMS 뷰어 오류가 발생했습니다.");
    }
  });
}

/**
 * @설명 : 입력값이 Null이거나 빈값인지 체크한다.
 */
function fnIsEmpty(inVal) {
	if (new String(inVal).valueOf() == "undefined")
		return true;
	if (inVal == null)
		return true;
	if (inVal == 'null')
		return true;

	var v_ChkStr = new String(inVal);

	if (v_ChkStr == null)
		return true;
	if (v_ChkStr.toString().length == 0)
		return true;
	return false;
}

/**
 * @설명 : 입력된 값이 Numeric 여부를 체크한다.
 */
function fnIsNumeric(value) {
	var strValidChars = "0123456789.-";
	var strChar;
	var blnResult = true;

	if (value.length == 0)
		return false;

	for (var i = 0; i < value.length && blnResult == true; i++) {
		strChar = value.charAt(i);
		if (strValidChars.indexOf(strChar) == -1) {
			blnResult = false;
		}
	}
	return blnResult;
}

/**
 * @설명 : 날짜형식을 체크한다.
 */
function fnDateFormatCheck(dateValue) {
	var tmp = gfncReplaceAll(dateValue, "/", "");
	if (tmp.length != 8) {
		return false;
	}
	var pattern = /\d{4}\/\d{2}\/\d{2}/;
	return pattern.test(dateValue);
}
/**
 * @설명 : 화면 기본 로딩 이미지를 보여준다.
 */
function fnBasicStartLoading() {
	//var msg = '<img src="images/ajax-loader.gif"/>';
	var msg = '로딩중';
	fnStartLoading('mainBody', msg);
}
/**
 * @설명 : 화면 기본 로딩 이미지를 사라지게 한다.
 */
function fnBasicEndLoading() {
	fnStopLoading('mainBody');
}
/**
 * @설명 : 화면 로딩 이미지를 보여준다.
 */
function fnStartLoading(id, msg) {
	var height;
	if ($('#'+ id).height() == 0 ){
		height = 293;
	} else {
		height = $('#'+ id).height() - 20;
	}
	/*$('#' + id).block({
		message : msg,
		showOverlay : false,
		css : {
			border : 'none',
			//cursor : 'wait',
			cursor : 'point',
			backgroundColor : 'transparent'
		},
		overlayCSS : {
			opacity : 0.5,
			//cursor : 'wait',
			border : '2px solid #ad77db',
			cursor : 'point',
			backgroundColor : '#fff',
			top : '20px',
			height : height
		}
	});*/
}
/**
 * @설명 : 화면 로딩 이미지를 사라지게한다
 */
function fnStopLoading(id) {
	//$('#' + id).unblock();
}
/**
 * @설명 : 서버에서 받은 값으로 세션을 체크한다
 */
function fnSessionCheck(data) {
	if (data == 'noSession') {
		location.href = "login.lims";
	}
}

/**
 * @설명 : 달력표현
 * @파라미터 : id = input box id
 */
function fnDatePicker(id) {
	$("#" + id).datepicker({
		dateFormat : 'yy-mm-dd',
		monthNamesShort : [ '1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월' ],
		dayNames : [ '일', '월', '화', '수', '목', '금', '토' ],
		dayNamesShort : [ '일', '월', '화', '수', '목', '금', '토' ],
		dayNamesMin : [ '일', '월', '화', '수', '목', '금', '토' ],
		changeYear : true,
		changeMonth : true

	});
	$("#" + id).prop("readOnly", true);
}
/**
 * @설명 : 달력표현(이미지포함)
 * @파라미터 : id = input box id
 */
function fnDatePickerImg(id, date, dafalutDate) {
	if(dafalutDate && fnIsEmpty(date)){
		$("#" + id).val(fnGetToday(0,0));
	}else if(dafalutDate){
		$("#" + id).val(date);
	}else if(!fnIsEmpty(date)){
		$("#" + id).val(date);
	}
	$("#" + id).datepicker({
		dateFormat : 'yy-mm-dd',
		monthNames : [ '1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월' ],
		monthNamesShort : [ '1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월' ],
		dayNames : [ '일', '월', '화', '수', '목', '금', '토' ],
		dayNamesShort : [ '일', '월', '화', '수', '목', '금', '토' ],
		dayNamesMin : [ '일', '월', '화', '수', '목', '금', '토' ],
		changeYear : true,
		changeMonth : true,
		showOn : 'button',
		buttonImageOnly : true,
		//selectOtherMonths : true,
		buttonImage : fn_getConTextPath()+"/img/caleIcn.png",
	});
	$("#" + id).prop("readOnly", true);

}

/**
 * @설명 : ajax로 콤보 데이터처리
 * @파라미터 : obj - 콤보id , thisCode - 그룹코드 , type - ALL / CHOICE / 실제 데이터값 , name - ALLNAME - 데이터가 all일 경우
 */
function ajaxCombo(obj, thisCode, type, name) {

	if (obj == 'deptCd' || obj == 'occurrenceDeptCd') {
		url += '/cm01/selectCodeDept.lims';
	}else if(obj == 'upperMenuCd'){
		url += '/cm01/selectupMenuCd.lims';
	}else {
		url += '/cm01/selectCodeCombo.lims';
	}

	$.ajax({
		url : url,
		type : 'POST',
		async : false,
		dataType : 'json',
		data : "code=" + thisCode,
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxCombo');
		},
		success : function(json) {
			$("#" + obj).empty();
			if (type != "NON") {
				if (type == "ALL" && name != "ALLNAME") {
					$("#" + obj).append("<option value=''>전체</option>");
				} else if ((type == null || type == '' || type == "CHOICE") && name != "ALLNAME") {
					$("#" + obj).append("<option value=''>선택</option>");
				} else if (type != null && type != '' && name != "ALLNAME") {
					$("#" + obj).append("<option value=''>선택</option>");
				}

				if (name == "ALLNAME") {
					if (type == "ALL") {
						$("#" + obj).append("<option selected value='ALL'>전체</option>");
					} else if (type == "CHOICE") {
						$("#" + obj).append("<option value=''>선택</option>");
					} else {
						$("#" + obj).append("<option value='ALL'>전체</option>");
					}
				}
			}

			$(json).each(function(index, entry) {
				if (type == entry["code"] || type == entry["code_Name"]) {
					$("#" + obj).append("<option selected value='" + entry["code"] + "'>" + entry["code_Name"] + "</option>");
				} else {
					$("#" + obj).append("<option value='" + entry["code"] + "'>" + entry["code_Name"] + "</option>");
				}
			});
			$("#" + obj).trigger('change');// 강제로 이벤트 시키기
		}
	});
}

/**
 * @설명 : ajax로 콤보 데이터처리
 * @파라미터 : obj  - 콤보id ,
 *             data - 검색조건,
 *             type - ALL / CHOICE / 실제 데이터값 ,
 *             name - ALLNAME - 데이터가 all일 경우 , form - 폼id
 */
function ajaxComboForm(obj, data, type, name, form) {
	var url = fn_getConTextPath();
	if (obj == 'pDeptCd') {
		url += '/cm01/selectParentDept.lims';
	}else if(obj == 'deptCd'){
		url += '/cm01/selectDept.lims';
	}else if(obj == 'upperMenuCd'){
		url += '/cm01/selectUpMenuList.lims';
	}else if(obj == 'brandCd'){
		url += '/cm01/selectbrand.lims';
	}else if(obj == 'reqDept'){
		url += '/cm01/selectListLabDept.lims';
	}else {
		url += '/cm01/selectCodeCombo.lims';
	}

	$.ajax({
		url : url,
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboForm');
		},
		success : function(json) {
			jsonComboForm(obj, type, name, form, json);
		}
	});
}

/**
 * @설명 : json Data로 콤보 데이터처리
 * @파라미터 : obj  - 콤보id ,
 *             data - 검색조건,
 *             type - ALL / CHOICE / 실제 데이터값 ,
 *             name - ALLNAME - 데이터가 all일 경우 , form - 폼id
 *             json - json Data {"key":"value"}
 */
function jsonComboForm(obj, type, name, form, json) {

	if(obj == 'useAt' || obj == 'delYn' || obj == 'auditYn'){
		json = [
		           {code:"Y",codeName:"사용"}
		         , {code:"N",codeName:"사용안함"}
		       ];
	}

	var select = $("#" + form).find("#" + obj);
	select.empty();
	if (type != "NON" && name != "NON") {
		if (type == "ALL" && name != "ALLNAME") {
			select.append("<option value=''>전체</option>");
		} else if ((type == null || type == '' || type == "CHOICE") && name != "ALLNAME") {
			select.append("<option value=''>선택</option>");
		} else if (type != null && type != '' && type == "ROOT") {
			select.append("<option value=''>최상위</option>");
		} else if (type != null && type != '' && name != "ALLNAME") {
			select.append("<option value=''>선택</option>");
		}

		if (name == "ALLNAME") {
			if (type == "ALL") {
				select.append("<option selected value=''>전체</option>");
			} else if (type == "CHOICE") {
				select.append("<option value=''>선택</option>");
			} else {
				select.append("<option value=''>전체</option>");
			}
		}
	}
	$(json).each(function(index, entry) {
		if (type == entry["code"] || type == entry["codeName"]) {
			select.append("<option selected value='" + entry["code"] + "'>" + entry["codeName"] + "</option>");
		} else {
			select.append("<option value='" + entry["code"] + "'>" + entry["codeName"] + "</option>");
		}
	});
	select.trigger('change');// 강제로 이벤트 시키기
}

/**
 * @설명 : json Data로 콤보 데이터로 체크박스
 * @파라미터 : obj  - 콤보id div ,
 *             data - 검색조건
 */
function ajaxComboCheckBox(obj, data, form) {
	var json = [];
	$.ajax({
		url : 'cm01/selectCodeCombo.lims',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBox');
		},
		success : function(data) {
			json = data;
		}
	});

	jsonComboBox(obj, form, json, 'checkBox');

}

function jsonComboBox(obj, form, json, inputType) {
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append("<input class='anAble' type='"+inputType+"' id='" + entry["code"] + "' name='" + obj + "' chkSe='" + chkSe + "'  />" + entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='anAble' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}

/**
 * @설명 : 오늘날짜(달력)
 */
// mode = 0 , dayMode = 0 OR 14
function fnGetToday(mode, dayMode) {
	var d = new Date();
	var year = d.getFullYear();
	var month;
	if (mode == 0) {
		month = (d.getMonth() + 1).toString();
	} else {
		month = d.getMonth() + 1 - mode;

		if(month > 12){
			month = month - 12;
			year = (year + 1).toString();
		}

		if (month <= 0) {
			month = 12 + month;
			year = (year - 1).toString();
		}

		month = month.toString();
	}
	// day 계산
	var date = d.getDate();

	if (dayMode != '0'){
		var day_last = new Date();
		var day = new Date();

		day_last.setDate(day.getDate() + dayMode);

		month = (day_last.getMonth()+1).toString();
		date = (day_last.getDate()).toString();
	} else {
		date = d.getDate().toString();
	}
	if (date.length == 1) {
		date = '0' + date;
	}
	if (month.length == 1) {
		month = '0' + month;
	}
	return year + '-' + month + '-' + date;
}

/**
 * @설명 : 날짜 계산(일)
 */
// mode = 0 , dayMode = 0 OR 14
function fnDayAdd(asDate, num) {
	var myDate = new Date(asDate);
	myDate.setDate(myDate.getDate() + (num));

	var year = myDate.getFullYear();
	var month = (myDate.getMonth() + 1).toString();
	var date = myDate.getDate().toString();

	if (month.length == 1) {
		month = '0' + month;
	}
	if (date.length == 1) {
		date = '0' + date;
	}

	return year + '-' + month + '-' + date;
}

/**
 * @설명 : 요일 계산 211122
 */
function fnGetDayLabel(data) {

    var week = new Array('(일)', '(월)', '(화)', '(수)', '(목)', '(금)', '(토)');

    var today = new Date(data).getDay();
    var todayLabel = week[today];

    return todayLabel;
}


/**
 * @설명 : 배열 중복제거
 */
function removeArrayDuplicate(array) {
	var a = {};
	for (var i = 0; i < array.length; i++) {
		if (typeof a[array[i]] == "undefined")
			a[array[i]] = 1;
	}
	array.length = 0;
	for ( var i in a)
		array[array.length] = i;
	return array;
}

/**
 * window open
 *
 * @param url:
 *            url path
 * @param windowName
 *            windows Name
 * @param iwidth
 *            window width
 * @param iheight
 *            height
 * @param option
 *            option
 * @returns
 */
function gfncShowWindow(url, windowName, iwidth, iheight, option , formName) {

	if (option == null || option == "") {
		option = "toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=yes";
	}

	//alert($("#"+formName).find('#popParam').val());

	var itop = ($(window).height() - iheight) / 2;
	var ileft = ($(window).width() - iwidth) / 2;
	option += ", width=" + iwidth + ", height=" + iheight + ", top=" + itop + ", left=" + ileft;

	var winOpen = window.open(url, windowName, option);
	//$("#"+formName).attr("target", windowName);
	//$("#"+formName).attr("action", "popMain.lims").submit();
	//var _win = window.open(url, windowName, option);
	//	return _win;
}

/**
 * windows ModalDialog Open
 *
 * @param strPageURL
 * @param vntInParams
 * @param iwidth
 * @param iheight
 * @returns
 */
function fnShowModalWindow(url, obj, iwidth, iheight) {
	var result;

	result = window.showModalDialog(url, obj, "dialogWidth=" + iwidth + "px;dialogHeight=" + iheight + "px;Status=no;Center=yes;border=thin;Resizable=no;Statusbar=no;Scroll=no;");
	return result;
}

/**
 * @설명 : 소수점 자리수 자르기
 */
function truncateDecimals(num, digits) {
	digits = Number(digits);
	if (digits == 0) {
		digits = -1;
	}
	var numS = num.toString();
	var decPos = numS.indexOf('.');
	var substrLength = decPos == -1 ? numS.length : 1 + decPos + digits;
	var trimmedResult = numS.substr(0, substrLength);
	var finalResult = isNaN(trimmedResult) ? 0 : trimmedResult;
	return finalResult;
}
/**
 * @설명 : 사용자 조회 팝업
 */
function popUserInfo() {
	var obj = new Object();
	obj.msg1 = 'userChoice.lims';
	return fnShowModalWindow("popMain.lims", obj, 720, 410);
}


/**
 * text 박스 초기화 시키기 ex) TextClear("textId");
 *
 * @param title
 *            다이얼로그의 팝업 title
 * @param memo
 *            dialog의 내부 내용
 * @param div_name
 *            div의 name
 * @return
 */
function fn_TextClear(textId) {
	if ($("#" + textId) != null) {
		$("#" + textId).val('');
	}
}
/**
 * @설명 : 첨부파일 file_name label 초기화 시키기 ex) fn_LabelClear("labelId");
 *
 */
function fn_LabelClear(labelId) {
	if ($('#' + labelId) != null)
		$('#' + labelId).text('첨부파일이 없습니다.');
}

/**
 * @설명 : 엔터 조회
 */
function fn_Enter_Search(form, grid) {
	$('form[name=' + form + '] input , form[name=' + form + '] select').keypress(function(e) {
		if ((e.which && e.which == 13) || (e.keyCode && e.keyCode == 13)) {
			$('#'+form).find('#btn_Select').click();
			//$('#' + grid).trigger('reloadGrid');
		}
	});
}

/**
 * @설명 : 금액 , 표현
 */
function commaNum(num) {
	var len, point, str;
	num = num + "";
	point = num.length % 3;
	len = num.length;
	str = num.substring(0, point);
	while (point < len) {
		if (str != "")
			str += ",";
		str += num.substring(point, point + 3);
		point += 3;
	}
	return str;
}

/**
 * form 벨리데이션 체크 ex) formValidationCheck("formName");
 *
 * @param formName
 *            form 객체명
 * @return bool
 */
function formValidationCheck(form){

	//input check
	var formInput = $("input[class*=inputCheck][type=text], select[class*=inputCheck], textarea[class*=inputCheck]", "#"+form);
	for(var i =0; i < formInput.length; i++){
		var elum = $(formInput[i]);
		if(fnIsEmpty(elum.val())){
			//DIV
			var tagName = elum.parent().prop('tagName');
			var nodeNm = '';
			if(tagName == 'DIV'){
				nodeNm = elum.parent('div').parent('td').prev('th').text();
			}else{
				nodeNm = elum.parent('td').prev('th').text();
			}
			alert(nodeNm + ": 필수 입력 입니다.");
			$("#"+elum.attr("id"), "#"+form).focus();
			return true;
		}

	}
	//radio check
	var formInput = $("input[class*=inputCheck][type=radio]", "#"+form);

	for(var i =0; i < formInput.length; i++){
		var rdoid = $(formInput[i]).attr("id");
		if(fnIsEmpty($(':radio[id='+rdoid+']:checked').val())){
			var nodeNm = $(formInput[i]).parent('td').prev('th').text();
			alert(nodeNm + ": 필수 입력 입니다.");
			$("#"+$(formInput[i]).attr("id"), "#"+form).focus();
			return true;
		}
	}

	return false;
}

/**
 * form 벨리데이션 체크 ex) formValidationCheck("formName", editorObj);
 * textarea가 스마트에디터인 경우에만 사용
 * @param formName form 객체명
 * @param formName 에디터 obj
 * @return bool
 */
function formValidEditCheck(form, oEditors){

	//input check
	var formInput = $("input[class*=inputCheck][type=text], select[class*=inputCheck], textarea[class*=inputCheck]", "#"+form);
	var formCheck = false;
	for(var i =0; i < formInput.length; i++){
		var inputType = $(formInput[i]).prop('type');

		//editor textarea
		if($(formInput[i]).hasClass("editor") === true){

			var domId = $(formInput[i]).attr("id");
			oEditors.getById[domId].exec("UPDATE_CONTENTS_FIELD", []);
			var editerVal  = document.getElementById(domId).value;
			var editerNull = "<p>&nbsp;</p>";
			if(editerVal == editerNull || editerVal == '' || editerVal == null){
				var nodeNm = $(formInput[i]).parent('td').prev('th').text();
				alert(nodeNm + ": 필수 입력 입니다.");
				oEditors.getById[domId].exec("FOCUS");
				return true;
			}

		}else{
			if(fnIsEmpty($(formInput[i]).val())){
				var nodeNm = $(formInput[i]).parent('td').prev('th').text();
				alert(nodeNm + ": 필수 입력 입니다.");
				$("#"+$(formInput[i]).attr("id"), "#"+form).focus();
				return true;
			}
		}

	}

	return formCheck;
}

/**
 * 벨리데이션 체크 length ex) fn_lengthCheck("dept_cd","7");
 *
 * @param obj, len
 *             객체명
 * @return bool
 */
function fn_lengthCheck(obj, len){
	if($("#"+obj).val().length == len){
		return true;
	}else{
		var nodeNm = $("#"+obj).parent('td').prev('th').text();
		alert(nodeNm + ": " + len+"자리로 입력해주세요.");
		return false;
	}
}

/**
 * @설명 : ajax로 데이터처리
 * @파라미터 : url - 주소 , data - 데이터
 */
function fnAjaxAction(url, data) {
	var ret = null;
	$.ajax({
		url : url,
		dataType : 'json',
		type : 'POST',
		async : false,
		data : data,
		success : function(json) {
			fnSessionCheck(json);
			ret = json;
		},
		error : function() {
			alert('error');
		}
	});
	return ret;
}

/**
 * @설명 : ajax로 데이터처리
 * @파라미터 : url - 주소 , data - 데이터
 */
function fnAjaxAction2(url, data, type) {
	var ret = null;
	$.ajax({
		url : url,
		dataType : 'json',
		type : type,
		async : false,
		processData : true,
		data : data,
		contentType : "application/json; charset=UTF-8",
		success : function(json) {
			fnSessionCheck(json);
			ret = json;
		},
		error : function(xhr, stat, err) {
	    	 alert("error");
	    	 console.log(err);
	    }
	});
	return ret;
}

function fnAuditTrail(chngCud, chngCls, chngCn, etc, chngTx, keyValues) {
	var ret = null;
	$.ajax({
		url : "/sm/auditTrail.lims",
		dataType : 'json',
		type : 'POST',
		async : false,
		data : {chngCud:chngCud,chngCls:chngCls,chngCn:chngCn,etc:etc,chngTx:chngTx,keyValues:keyValues},
		success : function(json) {
			fnSessionCheck(json);
			ret = json;
		},
		error : function() {
			alert('error');
		}
	});
	return ret;
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnViewPage(url, div, data) {
	var ret;
	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : true,
		data : data,
		beforeSend:function(){
			$.blockUI({
				message:'<img src="'+fn_getConTextPath()+"/img/ajaxIng.gif"+'">',
				fadeIn:0,
				timeout:700,
				css : {
					backgroundColor:'rgba(0, 0, 0, 0, 0)',
					color: '#00000',
					border:'0px solid #a00'
				}
			});
		},
		success : function(html) {
			fnSessionCheck(html);
			ret = html;
		},
		complete:function(){
			$('#' + div).empty();
			$('#' + div).html(ret);
			$.unblockUI({});
			mtcHeight();

		},
		error : function() {
			alert('[001]페이지를 찾을 수 없습니다.');
			$('#' + div).empty();
		}
	});
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnPopViewPage(url, data) {
	var ret = null;
	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : false,
		contentType:"application/json; charset=UTF-8",
		data : data,
		success : function(html) {
			ret = html;
		},
		error : function() {
			alert('[001]페이지를 찾을 수 없습니다.');
		}
	});
	ret = '<div>'+ret+'</div>';
	return ret;
}

/**
 * json to Form
 * */
function fn_form_bind(form, json){
	var text;
	if(json._$uid != null){
		delete json._$uid;
	}

	for(var i in json){
		var inputType = $('#'+form).find("input[name='"+i+"'], select[name='"+i+"'], textarea[name='"+i+"']").prop('type');
		if(inputType == "text"|| inputType == "hidden" ){
			$('#'+form).find("input[name='"+i+"']").val(json[i]);
		}else if(inputType == "radio"){
			$('#'+form).find("input:radio[name='"+i+"']").removeAttr('checked');
			$('#'+form).find("input:radio[name='"+i+"']:radio[value='"+json[i]+"']").prop('checked', true);
		}else if(inputType == "checkbox"){
			$('#'+form).find("input:checkBox[name='"+i+"']").val(json[i]);
			if(json[i] == null || json[i] == '' || json[i] =='N' ){
				$('#'+form).find("input:checkBox[name='"+i+"']").prop('checked', false);
			}else{
				$('#'+form).find("input:checkBox[name='"+i+"']").prop('checked', true);
			}
		}else if(inputType == "select-one"){
			$('#'+form).find("select[name='"+i+"']").val(json[i]);
		}else if(inputType == "textarea"){
			$('#'+form).find("textarea[name='"+i+"']").val(json[i]);
		}else{ // label
			if(json[i] != null){
				text = 	$('#'+form).find("label[id='"+i+"']").text();
				if(text != null || text == ''){
					$('#'+form).find('#'+i).text('');
				}
				$('#'+form).find('#'+i).text(json[i]);
			}
		}
	}
}

/**
 * array Object 중복제거
 */
function uniqueArray(arrayObj, uniqueKey){
	var result = [];
	var list = [];
	for(i in arrayObj){
		if($.inArray(arrayObj[i][uniqueKey], list) == -1){
			list.push(arrayObj[i][uniqueKey]);
			result.push(arrayObj[i]);
		}
	}
	return result;
}

/**
 * array Object 검증
 */
function uniqueAdd(arrayObjA, arrayObjB, uniqueKey){
	var result = [];
	var list = [];
	for(i in arrayObjB){
		if($.inArray(arrayObjB[i][uniqueKey], list) == -1){
			list.push(arrayObjB[i][uniqueKey]);
		}
	}

	for(i in arrayObjA){
		if($.inArray(arrayObjA[i][uniqueKey], list) == -1){
			result.push(arrayObjA[i]);
		}
	}

	return result;
}

var compare = function(a, b) {

	var i = 0, j;
	if (typeof a == "object" && a) {

		if (Array.isArray(a)) {

			if (!Array.isArray(b) || a.length != b.length)
				return false;

			for (j = a.length; i < j; i++)
				if (!compare(a[i], b[i]))
					return false;

			return true;

		} else {

			for (j in b)
				if (b.hasOwnProperty(j))
					i++;

			for (j in a)
				if (a.hasOwnProperty(j)) {

					if (!compare(a[j], b[j]))
						return false;

					i--;

				}

			return !i;

		}

	}

	return a === b;

};

// tab 생성
function fn_tab(e, num, urls, etcFunc){
	var num     = num||0;
	var menu    = $(e).children().children();
	var tabList = $(e+'_list').children();
	var select  = $(menu).eq(num);
	var i       = num;

	this.menu    = menu;
	this.urls    = urls;
	this.tabList = tabList;

	select.removeClass("port_back").addClass("port_back");
	tabList.eq(num).show();

	fnViewPage(urls[i], tabList.eq(num).attr('id'), null);

	tabList.eq(num).removeClass("active").addClass("active");

	menu.click(function(){
		if(select !== null){
			select.removeClass("port_back");
			tabList.eq(i).hide();
		}
		select = $(this);
		i = $(this).index();
		select.addClass("port_back");

		tabList.eq(i).show();
		if(tabList.eq(i).hasClass("active") !== true){
			tabList.eq(i).removeClass("active").addClass("active");
			fnViewPage(urls[i], tabList.eq(i).attr('id'), null);
		}else{
			gridResize();
		}

		if(etcFunc != undefined && typeof etcFunc == "function")
			etcFunc();

		mtcHeight();

	});
}

//일괄 조회된 코드 목록을 상위코드에 해당되는 목록으로 리턴
function getCodeList(codeList, preCode){
	var codeLst = [];
	for(i in codeList){
		if(codeList[i]['preCode'] == preCode){
			codeLst.push(codeList[i]);
		}
	}
	return codeLst;
}

// trim
function trim(str){
	if(fnIsEmpty(str)){
		return str;
	}
	return str.replace(/(^\s*)|(\s*$)/g, "");
}

function lpad(s, padLength, padString){

    while(s.length < padLength)
        s = padString + s;
    return s;
}

function rpad(s, padLength, padString){
    while(s.length < padLength)
        s += padString;
    return s;
}

function getToDateTime(){
	var d = new Date();
	var year = d.getFullYear();
	var month = (d.getMonth() + 1).toString();
	var date = d.getDate().toString();
	var hours= d.getHours().toString();
	var minutes = d.getMinutes().toString();
	var seconds = d.getSeconds().toString();
	if (date.length == 1) {
		date = '0' + date;
	}
	if (month.length == 1) {
		month = '0' + month;
	}
	if (hours.length == 1){
		hours = '0' + hours;
	}
	if (minutes.length == 1){
		minutes = '0' + minutes;
	}
	if (seconds.length == 1){
		seconds = '0' + seconds;
	}
	return year+month+date+hours+minutes+seconds;
}


function fn_Enter_Search(formId, selectBtnId) {
	$("form[name="+formId+"] input, form[name="+formId+"] select, form[name="+formId+"] radio").keypress(
		function(e) {
			if ((e.which && e.which == 13)
					|| (e.keyCode && e.keyCode == 13)) {
				$('#'+selectBtnId).click();
			}
	});
}

