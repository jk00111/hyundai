var menuList = null;

//전역 그리드 리사이징 time
var delta = 300;
var timer = null;

$(document).ready(function() {
	mainSubChange(true);
	topMenuLod();
	globalEvent();
	initMainGrid();
});

//전체 메뉴 Data get
function getAllMenu(){
	if(menuList == null){
		menuList = fnAjaxAction("/selectAllMenuList.lims", null);
	}
	return menuList;
}

//LEFT 메뉴 데이터 조회
function getLeftMenu(menuCd){
	var rootCd = menuCd.substring(0,2);
	var menuList = getAllMenu();
	var leftMenuList = null;
	var size = menuList.length;
	for(var index = 0; index < size; index++){
		var loopRootCd = menuList[index].menuCd.substring(0,2);
		if(rootCd == loopRootCd){
			leftMenuList = menuList[index].children;
			break;
		}
	}
	return leftMenuList;
}

//상단 메뉴 로드
function topMenuLod(){
	var mnLst = getAllMenu();
	setDropMenu(mnLst);
	setTogleMenu(mnLst);
	//fn_toMenuevent();
	menuEvent();
	//fn_subLeftevent();
}

//드롭메뉴 set
function setDropMenu(mnLst){
	$("#lnb").empty();

	//대메뉴 big class
	var bgLiClass = 'lnbLst';
	var bgAClass  = 'lnbLstA';
	var bgDivClass = 'lnbIco';

	//중메뉴 middle class
	var mdUlClass = 'lnbSub';
	var mdLiClass = 'lnbSubLst';
	var mdAClass  = 'lnbSubLstA';
	var menuHtml  = '';
	var isonNum = null;
	var iconNUm = null;
	var size = mnLst.length;
	//대메뉴
	if(menuList != 'undefined' && size > 0){
		for(var index = 0; index < size; index++){
			var title = mnLst[index].title;

			isonNum = mnLst[index].menuCd.substring(0,2);

			if(isonNum < 10){
				iconNUm = getIsonNum(trim(mnLst[index].menuCd));
				menuHtml += "<li class='"+bgLiClass+"'>";
				menuHtml += "<a class='"+bgAClass+"'>";
				menuHtml += "<div class='lnbIco lnbIco"+iconNUm+"'></div>"+title;
				menuHtml += "</a>";
				//중 메뉴
				if(mnLst[index].children.length > 0 ){
					var lvl1 = mnLst[index].children;
					menuHtml+="<ul class='"+mdUlClass+"'>";
					for(idx in lvl1){
						var obj = lvl1[idx];
						menuHtml += "<li class='"+mdLiClass+"'>";
						menuHtml += "<a id='"+obj.menuCd+"' class='"+mdAClass+"' href='#' value='"+JSON.stringify(obj)+"'>";
						menuHtml += lvl1[idx].title+"</a>";
						menuHtml += "</li>";
					}
					menuHtml += "</ul>";
				}
				menuHtml += "</li>";
			}

		}
		$("#lnb").append(menuHtml);
	}

}

// 토글메뉴 set
function setTogleMenu(mnLst){
	$("#toggleLnb").empty();
	var tgUlClass = "toggleLnbSub";
	var tgLiClass = "toggleLnbSubLst";
	var tgAClass = "toggleLnbSubLstA";

	var isonNum = null;
	var toggleHtml = "";
	var size = mnLst.length;
	if(mnLst != 'undefined' && size > 0){
		//대메뉴
		for(var index = 0; index < size; index++){
			isonNum = mnLst[index].menuCd.substring(0,2);
			//iconNUm = getIsonNum(trim(title));
			if(isonNum < 10){ //실험마스터관리10, 시스템관리11 icon 처리
				toggleHtml += "<ul class='"+tgUlClass+"'>";
				//중메뉴
				if(mnLst[index].children.length > 0 ){
					var lvl1 = mnLst[index].children;
					for(var idx in lvl1){
						var obj = lvl1[idx];
						toggleHtml += "<li class='"+tgLiClass+"'>";
						toggleHtml += "<a class='"+tgAClass+"' href='#' value='"+JSON.stringify(obj)+"'";
						toggleHtml +="custem='"+lvl1[idx].menuCd+"'"
						toggleHtml +=">"
						toggleHtml += lvl1[idx].title
						toggleHtml += "</a>";
						toggleHtml += "</li>";
					}

				}
				toggleHtml += "</ul>";
			}
		}

		$("#toggleLnb").append(toggleHtml);
	}
}

function getIsonNum(menuNm){
	var isonNum = null;

	switch (menuNm) {
	case '010000':
		isonNum = '01';
		break;
	case '020000':
		isonNum = '03';
		break;
	case '030000':
		isonNum = '04';
		break;
	case '040000':
		isonNum = '05';
		break;
	case '050000':
		isonNum = '06';
		break;
	case '060000':
		isonNum = '07';
		break;
	case '070000':
		isonNum = '08';
		break;
	case '080000':
		isonNum = '09';
		break;
	case '090000':
		isonNum = '02';
		break;
	case '10':
		isonNum = substrMenuCd;
		break;
	default:
		break;
	}
	return isonNum;
}

//LEFT 메뉴 set
function setLeftMenu(menuCd){
	var menuList = getLeftMenu(menuCd);
	var subMenuCd = menuCd.substring(0,6);
	//alert(JSON.stringify(menuList));
	$(".subLeftMenu").empty();
	var leftHtml = "<ul>";
	for(idx in menuList){

		var lv1subCd = menuList[idx].menuCd.substring(0, 6);
		var jstr = JSON.stringify(menuList[idx]);

		leftHtml += "<li class='snbLst'>";
		var lv1aClass   = "";
		var lv1DivClass = "snbArrow snbArrow_off";
		var lv2UlClass  = "";
		if(lv1subCd == subMenuCd){
			lv1Class    = "on";
			lv2UlClass  = "on";
		}else{
			lv1Class    = "close";
			lv2UlClass  = "close";
		}
		leftHtml += "<a id='"+menuList[idx].menuCd+"' class='"+lv1Class+" leftSubLstA' href='#'";
		leftHtml += "value='"+jstr+"'"
		leftHtml += ">";
		leftHtml += menuList[idx].menuNm;
		leftHtml += "<div class='"+lv1DivClass+"'></div>";
		leftHtml += "</a>"

			leftHtml += "</li>";
	}
	leftHtml += "</ul>";
	$(".subLeftMenu").append(leftHtml);
}

//메뉴 클릭 이벤트 추가
function menuEvent(){

	//메뉴 버튼 선택(drop, toggle, left)
	$(".lnb, .toggleLnb, .subLeftMenu").on("click", "a", function(){
		if($(this).hasClass("lnbSubLstA") === true //드롭다운 메뉴
				|| $(this).hasClass("toggleLnbSubLstA") === true //토글 메뉴
				|| $(this).hasClass("leftSubLstA") === true ){ //LEFT 메뉴
			mainSubChange(false);
			var jstr = $(this).attr('value');
			var json = JSON.parse(jstr);
			if(json.menuUrl != 'undefined'){
				//content
				fnViewPage(json.menuUrl, 'contents', null);
				////left menu
				setLeftMenu(json.menuCd);
				$('#nav01').text(json.title);
				$('#nav02').text(json.title);

			}

		}
	});

	//설정버튼 선택
	$("#sysMn").on("click",function() { //설정
		sysPageMove();
	});

	//마스터관리버튼 선택
	$("#masterMn").on("click",function() {
		masterPageMove();
	});

	//로그아웃
	$("#logout").click(function() {
		if (!confirm("로그아웃 하시겠습니까?")) {
			return false;
		}
		logout();
	});

	var labPop = new LayerPop('bigPopDiv', '/cm/cm1104P.lims');

	//부재자 설정
	$("#substBtn").on("click",function() {
		labPop.open($.param({openMenu:'main'}));
	});

	//부재자 취소
	$('#substStop').on("click",function() {
		if(!confirm("업무 대행을 종료하시겠습니까?")){
            return;
		}
        updateSubt().then(() => {
            alert("업무 대행이 종료되었습니다.");
            window.location.reload();
        });
	});

}

function menuMove(menuCd){
	var data = null;
	switch (menuCd) {
		case "010100": //의뢰 탭 처리
			data = {srcType:true};
			break;
		case "030701": //시험진행상황(최근의뢰) 조회조건 처리
			menuCd = '030700';
			data = {srcType:'latelyReq'};
			break;
		case "030702": //시험진행상황(부적합) 조회조건 처리
			menuCd = '030700';
			data = {srcType:'incongruityReq'};
			break;
		case "h-art":
			window.open("https://gw.ehyundai.com/", "_blank");
			return;
			break;
		default:
			break;
	}

	mainSubChange(false);
	var jstr = $('#'+menuCd).attr('value');
	var json = JSON.parse(jstr);

	fnViewPage(json.menuUrl, 'contents', data);
	setLeftMenu(json.menuCd);
	$('#nav01').text(json.title);
	$('#nav02').text(json.title);
}

async function updateSubt() {
    const outYn = "N";
    const param = {outYn};
	await fnAjaxAction2("mn/endSubst.lims", JSON.stringify(param), 'POST');
}

/** 글로벌 이벤트 */
function globalEvent(){
	//그리드 리사이즈
	initGridResize(window);
}

/* 그리드 리사이즈 */
function initGridResize(obj){
	$(obj).on('resize', function (){
		clearTimeout(timer);
		timer = setTimeout(gridResize, delta);
	});

	obj.addEventListener('resize', function(){
		clearTimeout(timer);
		timer = setTimeout(gridResize, delta);
	}, false);
}

function gridResize(){
	$('.gridResize').each(function(){
		var domId = $(this).attr('id');
		if(!fnIsEmpty(domId)){
			AUIGrid.resize("#"+domId);
		}
	});
}

/*메인서브이동부분*/
function mainSubChange(blon){
	if(blon){ //main
		if(!$('#mainConOuter').is(':visible')){
			$('#mainConOuter').show();
		}
		if($('#subConUpper').is(':visible')){

			$('#subConUpper').hide();
		}
		if($('.subCon').is(':visible')){
			$('.subCon').hide();
		}
	}else{ //sub
		if($('#mainConOuter').is(':visible')){
			$('#mainConOuter').hide();
		}
		if(!$('#subConUpper').is(':visible')){
			$('#subConUpper').show();
		}
		if(!$('.subCon').is(':visible')){
			$('.subCon').show();
		}
		$("#topHeader, #mainHeader").css("width","100%");
		$(".footerInner").css("width","99%");

		$("#lnb").css("left","130px");

		$(window).resize(function(){
			if ($(window).width() < 1350 && $(window).width() > 1250){
				$("#topHeader, #mainHeader").css("min-width","1250px");

				$(".topHeaderUpper, .topHeaderLower").css("width","1250px");
				$(".topHeaderUpper, .topHeaderLower").css("padding","0 0 0 0");
				$(".topGnb").css("padding","0 0 0 0");
				$(".lnbToggleDdmInner").css("left","128px");
			}else if($(window).width() > 1350 || $(window).width() < 1250){
					$(".topHeaderUpper, .topHeaderLower").css("width","100%");
					$(".topHeaderUpper, .topHeaderLower").css("padding","0 10px 0 10px");
					$(".topGnb").css("padding","0 10px 0 0");
					$(".lnbToggleDdmInner").css("left","128px");
		    }

		}).resize();

	}
}

/**
 * Left 메뉴 선택 이후 포커싱
 * */
function subLeftFocus(jstr){
	$(".subLeftMenu > ul > li > a.on, .subLeftMenu > ul > li > ul.on").removeClass("on");
	var json = JSON.parse(jstr);
	if(json.children.length > 0){
		$(".subLeftMenu #"+json.menuCd).prop('class', 'on');
	}else{
		var upMenuCd = json.menuCd.substring(0, 4)+'00';
		$(".subLeftMenu #"+upMenuCd).prop('class', 'on');
	}
}

/**
 * 시스템관리 메뉴
 */
function sysPageMove(){
	mainSubChange(false);
	fnViewPage('sm/sm02.lims', 'contents', null);
	//left menu
	setLeftMenu('110200');
	$('#nav01').text('메뉴 관리');
	$('#nav02').text('메뉴 관리');
}

/*
 * 마스터관리 메뉴
 */
function masterPageMove(){
	mainSubChange(false);
	fnViewPage('sl/sl0101M.lims', 'contents', null);
	setLeftMenu('100100');
	$('#nav01').text('자사유형 관리');
	$('#nav02').text('자사유형 관리');
}

/*
 * 로그아웃
 */
function logout() {
	$.ajax({
		url : 'logout.lims',
		dataType : 'json',
		type : 'POST',
		async : false,
		data : $('#form').serialize(),
		success : function(json) {
			if (json == 'loginout') {
				//location.href = "logout.lims";
				location.href = "login.lims";
			}
		},
		error : function() {
			alert('login error');

		}
	});

	location.href = "login.lims";
}

/*
 * 메인화면 그리드
*/
function initMainGrid(){
	var co1 = [
			   { dataField : "reqVrtlYn",     headerText : "구분", width : 60,
	                    	labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "Y") {
		            				return "포탈의뢰";
		            			} else if(value == "N") {
		            				return "림스의뢰";
		            			}
		            			return value;
		            		}
	           } ,
	           { dataField : "reqNo",         headerText : "의뢰번호", width : 80} ,
			   { dataField : "reqTitle",      headerText : "제목", style:'tbLft'} ,
			   { dataField : "reqDt",         headerText : "의뢰일", width : 80} ,
			   { dataField : "reqDeptNm",     headerText : "의뢰부서", width : 80} ,
			   { dataField : "reqUserNm",     headerText : "의뢰담당자", width : 80}
	          ];
	AUIGrid.create("#mainGrid01", co1, { //최근 의뢰 목록
		selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
		showRowNumColumn:false,
		noDataMessage:"조회 목록이 없습니다.",
		height:200
	});

	AUIGrid.create("#mainGrid02", co1, { //최근 부적합 목록
		selectionMode : "multipleRows",// 선택모드 (기본값은 singleCell 임)
		showRowNumColumn:false,
		noDataMessage:"조회 목록이 없습니다.",
		height:200
	});
	var str = {srcMenuCd:'main01', reqDtStr:fnGetToday(2,0), reqDtEnd:fnGetToday(-1,0)};
	fn_search_grid_data("/ar09/selectListInputReq.lims", "#mainGrid01", str);
	str.srcMenuCd = 'main02'
	fn_search_grid_data("/ar09/selectListInputReq.lims", "#mainGrid02", str);
}

//분석결재최종완료 시 결과입력자한테 팝업 띄우기 220419
function popup_open() {
	var data = fnAjaxAction("mn/selectPopList.lims");
	if(data != null && data > 0){
		var windowNmae = "분석결재완료 팝업";
		gfncShowWindow("mn/limsPop.lims",windowNmae, 1000, 400,"scrollbars=yes", null);
	}
}

// 시험진행조회 - 기안일자 확인 - 3일 지날 시 기술 책임자에게 팝업 띄우기 230804
function popup_open_becauseThreeDaysPast() {
	var data = fnAjaxAction("mn/selectMainPopBecauseThreedaysPastDueDate.lims");
	if(data && data.length){
		var windowNmae = "기안일자 3일 지난 목록";
		var option ="scrollbars=yes, width=" + 1000 + ", height=" + 400 + ", top=" + ($(window).height() - 400) / 2 + ", left=" + ($(window).width() - 1000) / 2;
		var url = "mn/limsPopThreeDaysPast.lims";
		window.open(url, windowNmae, option);
	}
}
function locationPageFromPopupFunc(){
	mainSubChange(false);
	var jstr = $('#020900').attr('value');
	var json = JSON.parse(jstr);
	fnViewPage(json.menuUrl, 'contents', null);
	setLeftMenu(json.menuCd);
	$('#nav01').text(json.title);
	$('#nav02').text(json.title);
}