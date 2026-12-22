//document.write("<script src='js/cmm/hdwp.pop.js'></script>");


/**
 * @설명 : contextpath 를 구한다.
 */
function fn_getConTextPath(){
	var hostIndex = location.href.indexOf(location.host) + location.host.length;
	return location.href.substring(hostIndex, location.href.indexOf('/', hostIndex+1));
}

/**************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************
 * fnIsEmpty : 입력값이 Null이거나 빈값인지 체크한다. fnGetRowCount : 현재 그리드의 Row Count를 읽어온다. fnIsNumeric : 입력된 값이 Numeric 여부를 체크한다. fnDateFormatCheck : 날짜형식을 체크한다. fnStartLoading : 화면 로딩 이미지를 보여준다. fnStopLoading : 화면 로딩 이미지를 사라지게한다. fnSessionCheck : 서버에서 받은 값으로 세션을 체크한다. fnViewPage : 페이지를 가져온다. fnAjaxAction : ajax로 데이터처리한다. ajaxCombo : 공통 콤보를 읽어온다. ajaxComboForm : 폼에서 공통 콤보를 읽어온다.
 *
 *
 *
 *************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************/
var rdmsUrl = 'http://211.232.4.102:8090/RDMS_ViewerRun/RDMS_ViewerRun.application';
var com_auth_select = true;
var com_auth_save = true;

$(function() {
	$(document).ajaxStart(fnBasicStartLoading()).ajaxStop(fnBasicEndLoading());
});

/**
 * @설명 : 입력값이 Null이거나 빈값인지 체크한다.
 */
function fnIsEmpty(inVal) {
	if (new String(inVal).valueOf() == "undefined")
		return true;
	if (inVal == null)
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
	var msg = '';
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
	$('#' + id).block({
		message : msg,
		showOverlay : true,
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
	});
}
/**
 * @설명 : 화면 로딩 이미지를 사라지게한다
 */
function fnStopLoading(id) {
	$('#' + id).unblock();
}
/**
 * @설명 : 서버에서 받은 값으로 세션을 체크한다
 */
function fnSessionCheck(data) {
	if (data == 'noSession') {
		location.href = "login.hdwp";
	}
}

/**
 * @설명 : ajax로 데이터처리
 * @파라미터 : url - 주소 , data - 데이터
 */
function fnAjaxFileAction(url, form, func) {
	$("#" + form).ajaxSubmit({
		url : url,
		type : "post",
		dataType : 'json',
		// data : $('#' + form).serialize(),
		success : function(json) {
			fnSessionCheck(json);
			func(json);
		},
		error : function() {
			$.showAlert('[003]서버에 접속할 수 없습니다.');
		}
	});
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
}
/**
 * @설명 : 달력표현(이미지포함)
 * @파라미터 : id = input box id
 */
function fnDatePickerImg(id) {
	var rootPath = (fn_getConTextPath() == '/ra')?"":fn_getConTextPath();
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
		buttonImage : rootPath+"/img/caleIcn.png"
	});
}

/**
 * @설명 : 달력표현(이미지포함) 팝업
 * @파라미터 : id = input box id, pop = string
 */
/*function fnDatePickerImgPop(id,pop) {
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
		buttonImage : "../images/common/calendar_img.gif"
	});
}*/

/**
 * @설명 : ajax로 콤보 데이터처리
 * @파라미터 : obj - 콤보id , thisCode - 그룹코드 , type - ALL / CHOICE / 실제 데이터값 , name - ALLNAME - 데이터가 all일 경우
 */
function ajaxCombo(obj, thisCode, type, name) {

	if (obj == 'deptCd' || obj == 'occurrenceDeptCd') {
		url += '/cm01/selectCodeDept.hdwp';
	}else if(obj == 'upperMenuCd'){
		url += '/cm01/selectupMenuCd.hdwp';
	}else {
		url += '/cm01/selectCodeCombo.hdwp';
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
		url += '/cm01/selectParentDept.hdwp';
	}else if(obj == 'deptCd'){
		url += '/cm01/selectDept.hdwp';
	}else if(obj == 'upperMenuCd'){
		url += '/cm01/selectUpMenuList.hdwp';
	}else if(obj == 'brandCd'){
		url += '/cm01/selectbrand.hdwp';
	}else if(obj == 'sysim'){
		url += '/cm01/selectSysim.hdwp';
	}else {
		url += '/cm01/selectCodeCombo.hdwp';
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

	if(obj == 'useAt' || obj == 'delYn'){
		json = [
		           {code:"Y",codeName:"사용"}
		         , {code:"N",codeName:"미사용"}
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
function ajaxComboCheckBox(obj, data, form, etcNmStr) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeCombo.hdwp',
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
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;

			var innerText = "";

			if(entry["codeName"] == '이물' || entry["codeName"] == '기타') innerText = "<span>"+entry["codeName"]+"</span";
			else innerText = entry["codeName"];

			cbm.append("<input class='Able' type='checkbox' id='" + entry["code"] + "' name='" + obj + "' chkSe='" + chkSe + "'  />" + innerText);
			if(entry["codeName"] == '이물'){
				cbm.append("&nbsp; <input class='Able' type='text' id='forText' name='forText' chkSe='" + chkSe + "' />&nbsp;<button type='button' id='cp01Btn07' class='tbBtn'>찾기</button>");
			}
			if(entry["codeName"] == '기타'){
				var etcNm = "";
				if(etcNmStr != undefined){
					etcNm = etcNmStr;
				}else{
					etcNm = "etcNm";
				}
				cbm.append("&nbsp; <input class='Able' type='text' id='"+etcNm+"' name='"+etcNm+"' chkSe='" + chkSe + "' />");
			}
		});
	}
}

/**
 * @설명 : 컴플레인 현황 검색 조건 체크박스
 */
function ajaxComboCheckBoxSearch(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeCombo.hdwp',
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
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;

			var innerText = "";

			if(entry["codeName"] == '이물' || entry["codeName"] == '기타') innerText = "<span>"+entry["codeName"]+"</span";
			else innerText = entry["codeName"];

			if(idx == 0) cbm.append("<input class='Able' type='checkbox' style='display:none;' name='claimDiv'  value='null' checked/>");
			cbm.append("<input class='Able' type='checkbox' id='" + entry["code"] + "' name='claimDiv'  value='"+entry["code"]+"'/>" + innerText);

			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='complainEtcNm' name='complainEtcNm' chkSe='" + chkSe + "' />");
			}

			if(entry["codeName"] == '이물'){
				cbm.append("&nbsp; <input class='Able' type='text' id='badmatNm' name='badmatNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}

//컴플레인 팝업
function ajaxComboCheckBoxPop(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeComboPop.hdwp',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {complainIdx:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBox');
		},
		success : function(data) {
			json = data;
		}
	});
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append(entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}

//컴플레인 팝업2
function ajaxComboCheckBoxPop2(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeComboPop2.hdwp',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:"P16",complainIdx:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBoxPop2');
		},
		success : function(data) {
			json = data;
		}
	});
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append(entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}

//대외기관 팝업- 지도점검
function ajaxComboCheckBoxPopTk(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeComboPopTk.hdwp',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:"P10",tkawyIdx:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBoxPopTk');
		},
		success : function(data) {
			json = data;
		}
	});
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append(entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}

//대외기관 팝업- 수거유형
function ajaxComboCheckBoxPopTk2(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeComboPopTk2.hdwp',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:"P11",tkawyIdx:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBoxPopTk2');
		},
		success : function(data) {
			json = data;
		}
	});
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append(entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
			}
		});
	}
}


//대외기관 팝업- 분석항목
function ajaxComboCheckBoxPopTk3(obj, data, form) {
	var json = [];
	$.ajax({
		url : '/cm01/selectCodeComboPopTk3.hdwp',
		type : 'POST',
		async : false,
		dataType : 'json',
		data : {code:"P12",tkawyIdx:data},
		timeout : 5000,
		error : function() {
			alert('공통Script 조회시 오류가 발생하였습니다.\n위치 : ajaxComboCheckBoxPopTk3');
		},
		success : function(data) {
			json = data;
		}
	});
	//<input type="checkbox" id="cch01" name="cch"><span>법적서류</span>
	var cbm = $("#" + form).find("#" + obj);
	cbm.empty();
	if(json.length > 0){
		$(json).each(function(idx, entry) {
			var preCode = entry["code"].substr(0, 3);
			var chkSe = obj;
			cbm.append(entry["codeName"]);
			if(entry["codeName"] == '기타'){
				cbm.append("&nbsp; <input class='Able' type='text' id='etcNm' name='etcNm' chkSe='" + chkSe + "' />");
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

		if (date.length == 1) {
			date = '0' + date;
		}
	} else {
		date = d.getDate().toString();
		if (date.length == 1) {
			date = '0' + date;
		}
	}
	if (month.length == 1) {
		month = '0' + month;
	}
	return year + '-' + month + '-' + date;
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
	//$("#"+formName).attr("action", "popMain.hdwp").submit();
	//var _win = window.open(url, windowName, option);
	//	return _win;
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
function gfncShowWindowPrint(url, windowName) {
	var iwidth = "673";
	var iheight= "700";
	//var option = "toolbar=no, location=no, menubar=no, scrollbars=yes, status=no, resizable=no";
	var option = "scrollbars=yes, resizable=no";


	//alert($("#"+formName).find('#popParam').val());

	var itop = ($(window).height() - iheight) / 2;
	var ileft = ($(window).width() - iwidth) / 2;
	option += ", width=" + iwidth + ", height=" + iheight + ", top=" + itop + ", left=" + ileft;
	//alert(option);
	var winOpen = window.open(url, windowName, option);
	//$("#"+formName).attr("target", windowName);
	//$("#"+formName).attr("action", "popMain.hdwp").submit();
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
function fn_Enter_Search(formId, selectBtnId) {
	$("form[name="+formId+"] input, form[name="+formId+"] select, form[name="+formId+"] radio").keypress(
		function(e) {
			if ((e.which && e.which == 13)
					|| (e.keyCode && e.keyCode == 13)) {
				$('#'+selectBtnId).click();
			}
	});
}
/**
 * @설명 : 성적서 미리보기
 */
function fn_RDView(file, param, print, publish, width, height) {
	var obj = new Object();
	obj.file = file;
	obj.param = param;
	obj.print = print;
	var data = '?gridData=' + file + '|' + param + '|' + print + '|' + publish;
	var pop = window.open("rdView.lims" + data, null, "width=" + width + "px, height=" + height + "px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
	//pop.dialogArguments = obj;
	pop.focus();
}
/**
 * @설명 : 바코드출력
 */
function fn_RDViewLabel(file, param, print, publish, width, height) {

	var obj = new Object();
	obj.file = file;
	obj.param = param;
	obj.print = print;
	var data = '?gridData=' + file + '|' + param + '|' + print + '|' + publish;
	var pop = window.open("rdViewLabel.lims" + data, null, "width=" + width + "px, height=" + height + "px, toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=no");
	//pop.dialogArguments = obj;
	pop.focus();
}
/**
 * @설명 : 시약 바코드출력
 */
function fn_RDViewMtlrLabel(file, param, print, publish, width, height) {

	var obj = new Object();
	obj.file = file;
	obj.param = param;
	obj.print = print;
	var data = '?gridData=' + file + '|' + param + '|' + print + '|' + publish;
	var pop = window.open("rdViewMtlrLabel.lims" + data, null, "width=" + width + "px, height=" + height + "px, toolbar=no, location=no, menubar=no, scrollbars=no, status=no, resizable=no");
	//pop.dialogArguments = obj;
	pop.focus();
}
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
 * @설명 : 결과확인/승인/성적서발행 그룹해더 설정
 */
function fn_Result_setGroupHeaders2(grid) {
	$('#' + grid).jqGrid('setGroupHeaders', {
		useColSpanStyle : true,
		groupHeaders : [ {
			startColumnName : 'std_lval',
			numberOfColumns : 5,
			titleText : '수치형기준'
		}, {
			startColumnName : 'std_fit_val',
			numberOfColumns : 2,
			titleText : '선택형기준'
		}, {
			startColumnName : 'result_val',
			numberOfColumns : 3,
			titleText : '결과'
		} ]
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
	var formInput = $("input[class*=inputCheck][type=text], input[class*=inputCheck][type=password], select[class*=inputCheck], textarea[class*=inputCheck]", "#"+form);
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
 * 화면 세부 권한체크
 * 선행조건 해당 이벤트 span 이나 button class에
 * 'auth_select' or 'auth_save'를 추가한다.
 * @param
 *
 * @return
 */
function fn_auth_check(){
	//var formInput = $("span[class*=auth_save]", "#authGroupForm");
	var menu_cd = $("#menuCd").val();
	if(fnIsEmpty(menu_cd)){
		alert("ERROR]MENU_CD IS NULL");
		return;
	}
	var data = "menuCd="+ menuCd;
	var auth_save = 0;
	var auth_select = 0;

	$.ajax({
		url : "menuAuthCheck.lims",
		type : "post",
		async : false,
		data : data,
		dataType : "json",
		success : function(data) {
			if(data.length > 0){
				for(var i=0; i < data.length; i++){
					if(data[i].auth_save > 0){
						auth_save ++;
					}
					if(data[i].auth_select > 0){
						auth_select ++;
					}
				}
			}
			if(!(auth_save > 0)){
				var objCheck = $("span[class*=auth_save], button[class*=auth_save]");
				for(var i =0; i < objCheck.length; i++){
					//alert($(objCheck[i]).text());
					//$(objCheck[i]).attr("onclick", '').unbind('click');
					$(objCheck[i]).attr("onclick", '').click(event_msg);
					com_auth_select = false;
				}
			}
			if(!(auth_select > 0)){
				var objCheck = $("span[class*=auth_select], button[class*=auth_select], select[class*=auth_select]");
				for(var i =0; i < objCheck.length; i++){
					$(objCheck[i]).attr("onclick", '').click(event_msg);
					com_auth_save = false;
				}
			}

		},
		error : function() {
		}
	});
}
/**
 * 보여줄 메세지
 *
 * @param
 *
 * @return
 */
function event_msg(){
	alert('권한이 없어 사용할 수 없습니다.\n관리자에게 문의바랍니다.'); return false;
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
			$.showAlert('[002]서버에 접속할 수 없습니다.');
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
/**
 * @설명 : ajax로 데이터처리 - 시험의뢰로 들어왔을때
 * @파라미터 : url - 주소 , data - 데이터
 */
function fnAjaxActionRa(url, data, type) {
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
			ret = json;
		},
		error : function(xhr, stat, err) {
	    	 alert("error");
	    	 console.log(err);
	    }
	});
	return ret;
}

/**
 * @설명 : ajax로 파일처리
 * @파라미터 : url - 주소 , data - 파일데이터
 */
function fnFileAjaxAction(url, data) {
	var ret = null;
	$.ajax({
		url : url,
		dataType : 'json',
		type : "POST",
		async : false,
		data : data,
		contentType : false,
		processData : false,
		cache : false,
		success : function(json) {
			ret = json;
		},
		error : function(xhr, stat, err) {
	    	 alert("error");
	    	 console.log(err);
	    }
	});
	return ret;
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnViewPage(url, div, data) {

	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : false,
		data : data,
		success : function(html) {
			fnSessionCheck(html);
			fnUseLogSave(url);
			$('#' + div).empty();
			$('#' + div).html(html);
		},
		complete: function(){
			leftRightResize();
		},
		error : function() {
			alert('[001]페이지를 찾을 수 없습니다.');
			$('#' + div).empty();
		}
	});
}
/**
 * @설명 : 사용자 로그 저장
 * @파라미터 : url - 주소
 */
function fnUseLogSave(url) {
	var urls = ["cm/cm11.hdwp", "cm/cm07.hdwp", "cm/cm06.hdwp"];
	if($.inArray(url, urls)== -1) {
		//db저장
		fnAjaxAction("/sm/useLogSave.hdwp", {menuUrl:url});
	}
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnPopViewPage(url, div, data) {

	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : false,
		contentType:"application/json; charset=UTF-8",
		data : data,
		success : function(html) {
			$('#' + div).html(html);
		},
		error : function() {
			alert('[001]페이지를 찾을 수 없습니다.');
		}
	});
}

/**
 * form json
 */
$.fn.serializeFormJSON = function () {
    var o = {};
    var a = this.serializeArray();
    $.each(a, function () {
    	if (o[this.name]) {
            if (!o[this.name].push) {
                o[this.name] = [o[this.name]];
            }
            o[this.name].push(this.value || '');
        } else {
            o[this.name] = this.value || '';
        }
    });
    return o;
};

/**
 * cmNum : cmDiv 번호 1: 알람, 2: 결재, 3: sms
 */
function commonDiv(cmNum, parentForm){
	var cmUrl, cmForm, cmDiv, cmKeyId;
	switch(cmNum){
		case 1:
			cmUrl  = 'cm/cm07.hdwp';
			cmForm = 'alertForm';
			cmDiv  = 'alertDiv';
	        cmKeyId = 'alertId';
			break;
		case 2:
			cmUrl  = 'cm/cm11.hdwp';
			cmForm = 'apprForm';
			cmDiv  = 'apprDiv';
	        cmKeyId = 'apprId';
	        break;
		case 3:
			cmUrl  = 'cm/cm06.hdwp';
			cmForm = 'smsForm';
			cmDiv  = 'smsDiv';
	        cmKeyId = 'smsId';
			break;
		case 4:
			cmUrl  = 'cm/cm211.hdwp';
			cmForm = 'apprForm';
			cmDiv  = 'apprDiv';
	        cmKeyId = 'apprId';
			break;
		default: break;
	}

	if($('#'+cmForm).find('#'+cmKeyId).length > 0){
		$('#'+cmForm).find('#'+cmKeyId).val($('#'+parentForm).find('#'+cmKeyId).val());
		/*
		 * 빈값 확인 요함
		 */
		var param = $("#"+cmForm).serializeFormJSON();
		fnViewPage(cmUrl, cmDiv, param);

		/*switch(cmNum) {
			case 1:
				alertDivSetting(false);
				break;
			case 2:
				apprDivSetting(false);
				break;
			case 3:
				smsDivSetting(false);
			break;
			default: break;
		}*/
		$('#'+cmDiv).hide();
	}
}
/**
 * cmNum : cmDiv 번호 1: 알람, 2: 결재, 3: sms
 * mode : editMode
 * type : div 1 : show or hide event true, 1 : show or hide event false
 */
function fnpopSet(cmNum, parentDiv, parentForm, mode, type) {
	for(var i in cmNum) {
		var popKind = "";
		switch (cmNum[i]) {
		case 1:
			popKind = "alert";
			break;
		case 2:
			popKind = "appr";
			break;
		case 3:
			popKind = "sms";
			break;
		case 4:
			popKind = "appr";
			break;
		}
		if(fnIsEmpty($.trim(popKind)))
			return;

		var chckClass = $("#"+parentDiv).find('#'+popKind+'Div').prop("class");
		if(chckClass !== "acoBtn") {
			$("#"+parentDiv).find('#'+popKind+'Div').addClass("acoBtn");
			commonDiv(cmNum[i], parentForm);
			if(mode === "view") {
				$("#"+parentDiv).find('#'+popKind+'Div').find("button").each(function(){
					$(this).hide();
				});
				$("#"+parentDiv).find('#'+popKind+'Div').find("input, select, textarea, checkbox").each(function(){
					$(this).prop("disabled", true);
				});
			}
		}
		if(type === 1) {
			switch (cmNum[i]) {
			case 1:
				alertDivSetting(true);
				break;
			case 2:
				apprDivSetting(true);
				break;
			case 3:
				smsDivSetting(true);
				break;
			case 4:
				apprDivSetting(true);
				break;
			}
		}
	}
}
/**
 * 결재 확인용
 */
function cmnApprLineDtlCheck(parentForm) {
	var sApprId = $('#'+parentForm).find('#apprId').val();
	if(!fnIsEmpty($.trim(sApprId))) {
		var apprState = fnAjaxAction("/cm11/selectApprState.hdwp", {apprId:sApprId});

		if(apprState != null && parseInt(apprState) > 0) {
			alert("결재가 완료되었거나 진행중입니다. 수정하실 수 없습니다.");
			return false;
		}
	}
	return true;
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

function leftRightResize(){
	if(typeof $.fn.matchHeight._update() === 'undefined'){
		$('.subLeft').matchHeight({
			target: $('.subRightCon')
		});
	}else{
		$.fn.matchHeight._update();
	}
}

function ajaxJsonAsyncParam(url, param, successfunction, errorfunction, completefunction) {
	$.ajax({
        url : url,
        method: "post",
        type: "json",
        async: true,
        contentType: "application/json; charset=utf-8",
        data : JSON.stringify(param),
        beforeSend : function(xmlHttpRequest){
            xmlHttpRequest.setRequestHeader("AJAX", "true"); // ajax 호출을  header에 기록
            xmlHttpRequest.setRequestHeader("Async", "true");
        },
        success : function(data,status,request){
        	if(successfunction != undefined && successfunction != null)
        		successfunction(data);
        },
        error : function(request,status,error) {
        	if(request.status == 401) {
        		alert("다시 로그인하여야 합니다.");
        		document.location.href="/logout.ak";
        		return false;
        	} else {
        		if(request.responseText != undefined){
        			var errorlog = JSON.parse(request.responseText);
        			alert("에러가 발생하였습니다. (" + errorlog.error.errorlogId + ")\n");
        		}
        	}
        	if(errorfunction != undefined && errorfunction != null)
        		errorfunction(request,status,error);
//        	console.log("code:"+request.status+"\n"+"message:"+request.responseText+"\n"+"error:"+error);
        },
        complete : function(request,status) {
        	if(completefunction != undefined && completefunction != null)
        		completefunction(request,status);
        }
	});
}