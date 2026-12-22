$(document).ready(function() {

	var Slider=$(".visualSlider").bxSlider({
	      mode: 'fade',            // 페이드로 슬라이드 된다.
	      speed:1000,              // 이동 속도를 설정합니다.
	      pause: 5000,       // 슬라이드를 얼마나 멈추고, 이동할지 설정
	      moveSlides:1,         // 슬라이드 이동시 갯수 설정.
	      auto:true,             // 자동으로 흐를지 설정합니다.
	      autoHover:false,    // 마우스 오버시 정시킬지 설정합니다.
	      controls:false,        // 이전 다음 버튼 노출 여부 설정합니다
	      pager: false,     //현재 위치를 나타내는 볼릿버튼 유무여부
	});

	// 엔터키 눌렀을 경우
	$("form[name=loginForm01] input").keypress(
		function(e) {
			if ((e.which && e.which == 13)
					|| (e.keyCode && e.keyCode == 13)) {
				loginChk();
			}
	});

	// 엔터키 눌렀을 경우
	$("form[name=loginForm02] input").keypress(
		function(e) {
			if ((e.which && e.which == 13)
					|| (e.keyCode && e.keyCode == 13)) {
				loginChk2();
				return false;
			}
	});

	/* 개발용 임시 로그인  */
	/*$(".loginLogo").click(function() {
		imsiLogin("interface", "0000");
	});*/

	$("#tab_menu2").click(function(){
		//alert(9999);
		//gfncShowWindow("/loginInfoPop.hdwp?userId="+json.userId, "이용약관확인", 810, 600, "scrollbars=yes", null);
	});

});

function fn_saveValidation() {
	if ($('#userId').val() == "" || $('#userId').val() == null) {
		alert("사용자ID를 입력하십시오.");
		$('#userId').focus();
		return false;
	}
	if ($('#password').val() == "" || $('#password').val() == null) {
		alert("패스워드를 입력하십시오.");
		$('#password').focus();
		return false;
	}
	return true;
}
function fn_saveValidation2() {
	if ($('#userNm').val() == "" || $('#userNm').val() == null) {
		alert("사용자이름을 입력하십시오.");
		$('#userNm').focus();
		return false;
	}
	if ($('#mobileTel').val() == "" || $('#mobileTel').val() == null) {
		alert("전화번호를 입력하십시오.");
		$('#mobileTel').focus();
		return false;
	}
	return true;
}

//Cookie를 생성하는 Function
function newCookie(name, value, days) {
	var days = 10; // 쿠키저장 일수
	var expires = "";
	if (days) {
		var date = new Date(); //날짜 객체 생성
		date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000)); //10일로 설정된 시간을 밀리세컨드로 변환
		expires = "; expires=" + date.toGMTString(); //쿠키 만료일을 변수 expires에 설정함
	} else
		expires = ""; //days 변수가 초기화 안될 경우 expires를 NULL로 초기화

	document.cookie = name + "=" + value + expires + "; path=/"; //쿠키생성
}

//name의 Cookie값을 검색하여서 값을 가져오는데 없으면  NULL을 반환
function readCookie(name) {
	var nameSG = name + "=";
	var nuller = '';
	if (document.cookie.indexOf(nameSG) == -1){ //Cookie를 검색
		return nuller;
	}
	var ca = document.cookie.split(';');
	for (var i = 0; i < ca.length; i++) {
		var c = ca[i];
		while (c.charAt(0) == ' ')
			c = c.substring(1, c.length);
		if (c.indexOf(nameSG) == 0){
			return c.substring(nameSG.length, c.length);
		}
	}
	return null;
}

//checkbox의 에 따라서 Cookie를 설정(체크이벤트를 잡아서 동작)
function changeCB() {
	if (!$("#idsave").is(":checked")){
		delMem();
	}else{
		toMem();
	}
}

//Cookie에 값을 넣는다.
function toMem() {
	newCookie('theName', $("#userId").val());
}

//Cookie에 값을 ""로 초기화 한다.
function delMem() {
	newCookie('theName', "", 1);
	$("#userId").val('');// add a line for every field
}

//window.load 이벤트에 호출하는 function으로 페이지가 로딩 되면서 값을 세팅하는 부분
function remCookie() {
	if (readCookie("theName") == " " || readCookie("theName") == "")
		$("#idsave").attr("checked", false);
	else {
		$("#userId").val(readCookie("theName"));
		$("#idsave").attr("checked", true);
	}
	//document.form.email.value = readCookie("theEmail");
}

//window.load이벤트 호출부
function addLoadEvent(func) {
	var oldonload = window.onload;
	if (typeof window.onload != 'function') {
		window.onload = func;
	} else {
		window.onload = function() {
			if (oldonload) {oldonload();}
			func();
		};
	}
}

addLoadEvent(function() {
	remCookie();
});

function fnCheckPlatform () {
	var rVal = "LOGIN";
	var filter = "win16|win32|win64|mac|macintel";
	if(navigator.platform) {
		if(filter.indexOf(navigator.platform.toLowerCase())<0)
			rVal = "MOBILE_LOGIN";
		else
			rVal = "PC_LOGIN";
	}
	return rVal;
}

function loginChk(){
	if (!fn_saveValidation()) {return;}
	//모바일인지 PC인지 확인
	$("#loginForm01").find("#logMessage").val(fnCheckPlatform());
	$.ajax({url : 'loginCheck.hdwp',dataType : 'json',type : 'POST',async : false,data : $('#loginForm01').serialize(),
		success : function(json) {
			if (json.message == 'LOGIN_NOT_ID') {
				alert("등록된 아이디가 없습니다.");
			} else if (json.message == 'LOGIN_NOT_PW') {
				alert("등록된 패스워드가 틀립니다.");
			} else if (json.message == 'LOGIN_NOT_IP') {
				alert("접근이 불가능한 사용자 입니다.");
			} else if (json.message == 'LOGIN_NOT_FLAG') {
				alert("미사용 사용자 입니다.");
			} else if(fnIsEmpty(json.accTermsDate) || json.message == 'PASSWROD_CHANGE'){
				gfncShowWindow("/accTermsPop.hdwp?userId="+json.userId, "이용약관확인", 810, 600, "scrollbars=yes", null);
			} else if (json.message == 'SAFETY_TIME_CHECK') {
				alert("월~금 9시부터 18시까지 사용가능합니다.");
			} else if (json.message == 'LOGIN_SUCESS') {
				changeCB();
				location.href = "main.hdwp";
			}

		},
		error : function() {
			alert('login error');
		}
	});
}

function loginChk2(){
	if (!fn_saveValidation2()) {return;}
	//모바일인지 PC인지 확인
	$("#loginForm02").find("#logMessage").val("시험의뢰로그인");
	$.ajax({url : 'loginCheck2.hdwp',dataType : 'json',type : 'POST',async : false,data : $('#loginForm02').serialize(),
		success : function(json) {
			if (json.message == 'LOGIN_SUCESS') {
				location.href = "ra0101I.hdwp";
			} else if (json.message == 'LOGIN_NOT_NAME') {
				alert("등록된 이름이 없습니다.");
			} else if (json.message == 'LOGIN_NOT_FLAG') {
				alert("미사용 사용자 입니다.");
			} else {
				alert("등록된 번호가 없습니다.");
			}
		},
		error : function() {
			alert('login error');
		}
	});
}

function imsiLogin(userId, userPw){
	//$("#imsiLogin").click(function(){
		$.ajax({url : 'loginCheck.hdwp?userId='+userId+'&password='+userPw, dataType : 'json', type : 'POST', async : false,
			success : function(json) {
				if (json.message == 'LOGIN_SUCESS') {
					changeCB();
					location.href = "main.hdwp";
				} else if (json.message == 'LOGIN_NOT_ID') {
					alert("등록된 아이디가 없습니다.");
				} else if (json.message == 'LOGIN_NOT_PW') {
					alert("등록된 패스워드가 틀립니다.");
				} else if (json.message == 'LOGIN_NOT_IP') {
					alert("접근이 불가능한 사용자 입니다.");
				} else if (json.message == 'LOGIN_NOT_FLAG') {
					alert("미사용 사용자 입니다.");
				}
			},
			error : function() {
				alert('login error');
			}
		});
	//});
}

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