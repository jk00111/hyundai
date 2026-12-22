var menuList = null;
//메뉴 전체 데이터 조회
function getTopMenu(){
	if(menuList == null){
		menuList = fnAjaxAction("selectTopMenuList.hdwp", null);
	}
	return menuList;
}

//LEFT 메뉴 데이터 조회
function getLeftMenu(menuCd){
	var rootCd = menuCd.substring(0,2);
	var menuList = getTopMenu();
	var leftMenuList = null;

	//결제시 cnt 조회를 위해 재조회
	if(menuCd == '090100' || menuCd == '090101' ||menuCd == '090102' ||menuCd == '090103' || menuCd == '090104' ){
		leftMenuList = fnAjaxAction("selectListApprLeftMenu.hdwp", null);
		return leftMenuList;
	}
	for(index in menuList){
		var loopRootCd = menuList[index].menuCd.substring(0,2);
		if(rootCd == loopRootCd){
			leftMenuList = menuList[index].children;
			break;
		}
	}
	return leftMenuList;
}

//메인 화면 접근시 MENU 구성
function fn_mainMenu(){
	var menuList = getTopMenu();
	fn_dropMenu(menuList);
	fn_togleMenu(menuList);
	fn_urlClick('1');
}

//드롭다운 메뉴 동적 생성
function fn_dropMenu(menuList){
	$("#lnb").empty();
	//대메뉴
	if(menuList != 'undefined' && menuList.length > 0){
		for(index in menuList){
			var title = menuList[index].title;
			var isonNum = menuList[index].menuCd.substring(0,2);
			if(isonNum != 10){ //시스템관리 안보임
				var html = "<li class='lnbLst'>";
			 	html+= "<a class='lnbLstA'>";
			 	html+= "<div class='lnbIco lnbIco"+isonNum+"'></div>"+title+"</a>";

			 	//중 메뉴
				if(menuList[index].children.length > 0 ){
					var lvl1 = menuList[index].children;
					html+="<ul class='lnbSub'>";
					 for(idx in lvl1){
						var obj = lvl1[idx];
						html+= "<li class='lnbSubLst'>";
						html+= "<a class='lnbSubLstA' href='#' value='"+JSON.stringify(obj)+"'";
						html+=">"
						html+= lvl1[idx].title+"</a>";
						html+= "</li>";
					}
					 html+="</ul>";
				}
				html+= "</li>";
				//alert(JSON.stringify(menuList[index]));
				$("#lnb").append(html);
			}
		}
	}
	fn_toMenuevent();
}


//토글 메뉴 동적 생성
function fn_togleMenu(menuList){
	$("#toggleLnb").empty();
	var html = "";
	if(menuList != 'undefined' && menuList.length > 0){
		//대메뉴
		for(index in menuList){
			var isonNum = menuList[index].menuCd.substring(0,2);
			if(isonNum != 10){//시스템관리
				html += "<ul class='toggleLnbSub'>";
				//중메뉴
				if(menuList[index].children.length > 0 ){
					var lvl1 = menuList[index].children;
					for(idx in lvl1){
						var obj = lvl1[idx];
						html += "<li class='toggleLnbSubLst'>";
						html += "<a class='toggleLnbSubLstA' href='#' value='"+JSON.stringify(obj)+"'";
						html +="custem='"+lvl1[idx].menuCd+"'"
						html +=">"
						html += lvl1[idx].title
						html += "</a>";
						html += "</li>";
					}

				}
				html += "</ul>";
			}
		}
		$("#toggleLnb").append(html);
	}
}

//LEFT 메뉴 동적 생성
function fn_leftMenu(menuCd){
	var menuList = getLeftMenu(menuCd);
	var subMenuCd = menuCd.substring(0,4);
	//alert(JSON.stringify(menuList));
	$(".subLeftMenu").empty();
	var html = "<ul>";
	for(idx in menuList){

		var lv1subCd = menuList[idx].menuCd.substring(0, 4);
		var jstr = JSON.stringify(menuList[idx]);

		html += "<li class='snbLst'>";
		var lv1aClass   = "";
		var lv1DivClass = "snbArrow snbArrow_off";
		var lv2UlClass  = "";
		if(lv1subCd == subMenuCd){
			lv1Class    = "on";
			//lv1DivClass = "snbArrow snbArrow_on";
			lv2UlClass  = "on";
		}else{
			lv1Class    = "close";
			//lv1DivClass = "snbArrow snbArrow_off";
			lv2UlClass  = "close";
		}
		html += "<a id='"+menuList[idx].menuCd+"' class='"+lv1Class+" leftSubLstA' href='#'";
		html += "value='"+jstr+"'"
		html += ">";
		html += menuList[idx].menuNm;
		html += "<div class='"+lv1DivClass+"'></div>";
		html += "</a>"

		//서브 메뉴
		if(menuList[idx].children != null && menuList[idx].children.length > 0 ){
			var lvl1 = menuList[idx].children;

			html += "<ul class="+lv2UlClass+">";
			for(idx2 in lvl1){

				var jstr2 = JSON.stringify(lvl1[idx2]);

				html += "<li>"
				html += "<a id='"+lvl1[idx2].menuCd+"' href='#' class='leftSubLstA' value='"+jstr2+"'";
				html += ">";
				html += "- "+lvl1[idx2].title;
				html += "</a>"
				html += "</li>"
			}
			html += "</ul>";
		}


		html += "</li>";
	}
	html += "</ul>";
	$(".subLeftMenu").append(html);
	fn_urlClick('2');
	fn_subLeftevent();
}

//메뉴 클릭 이벤트 추가
function fn_urlClick(type){
	$("a").unbind("click").bind("click", function(){
		if($(this).hasClass("lnbSubLstA") === true //드롭다운 메뉴
				|| $(this).hasClass("toggleLnbSubLstA") === true //토글 메뉴
				|| $(this).hasClass("leftSubLstA") === true ){ //LEFT 메뉴
			mainSubChange(false);

			var jstr = $(this).attr('value');
			var json = JSON.parse(jstr);
			if(json.menuUrl != 'undefined'){
				//content
				fnViewPage(json.menuUrl, 'contents', null);
				//left menu
				fn_leftMenu(json.menuCd);
				$('#nav01').text(json.title);
				$('#nav02').text(json.title);

				if($(this).hasClass("toggleLnbSubLstA") === true){
					$(".lnbToggle li div").removeClass("lnbToggleIco_on").addClass("lnbToggleIco");
					$(".lnbToggleDdm").stop().slideUp(200);
				}

				if($(this).hasClass("toggleLnbSubLstA") === true){
					subLeftFocus(jstr);
				}

			}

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
		//$("#topHeader, #mainHeader").css("min-width","1200px")
		$("#topHeader, #mainHeader").css("width","100%");
		$(".footerInner").css("width","99%");

		$("#lnb").css("left","130px");

		//$(".lnbToggleDdmInner").css("min-width","1200px")

$(window).resize(function(){

if ($(window).width() < 1350 && $(window).width() > 1250)

{
		$("#topHeader, #mainHeader").css("min-width","1250px");

	$(".topHeaderUpper, .topHeaderLower").css("width","1250px");
	$(".topHeaderUpper, .topHeaderLower").css("padding","0 0 0 0");
			$(".topGnb").css("padding","0 0 0 0");
$(".lnbToggleDdmInner").css("left","122px");
 }

else if($(window).width() > 1350 || $(window).width() < 1250){
	$("#topHeader, #mainHeader").css("min-width","1250px");

		$(".topHeaderUpper, .topHeaderLower").css("width","100%");
		 		$(".topHeaderUpper, .topHeaderLower").css("padding","0 10px 0 10px");
		$(".topGnb").css("padding","0 10px 0 0");
$(".lnbToggleDdmInner").css("left","122px");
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
 * 겸직
 * */
function removeModal(){
	$.unblockUI();
}

function pluralOffices(pluralUserId){
	var html = "<div class='subPopInner subPopInner01'>"
		html+= "<article class='subConStit'>";
		html+= "<h6>겸직 목록</h6>";
		html+= "<div class='tbBtnBox'>";
		html+= "<button id='mnBtn02' class='tbBtn' onclick='removeModal()'>닫기</button>";
		html+= "</div>";
		html+= "</article>";
		html+= "<div id='grid_plural' class='w100p'></div>";
		html+= "</div>";
	$.blockUI({
		  message:html
		, centerY:true
		, onOverlayClick: $.unblockUI
	});
	pluralGrid(pluralUserId);
}
function pluralGrid(pluralUserId){
	//칼럼 레이아웃 작성
	var columnLayout = [
	                    { dataField : "userCd",        headerText : "사용자코드", visible : false} ,
	                    { dataField : "deptCd",        headerText : "사용자코드", visible : false} ,
	                    { dataField : "userId",        headerText : "사용자ID", visible: false} ,
	                    { dataField : "deptNm",        headerText : "부서"},
	                    { dataField : "userNm",        headerText : "사용자명"}
	];
	var auiGridProps = {
			// singleRow 선택모드
			selectionMode : "singleRow",
			rowNumHeaderText:"번호",
			noDataMessage:"겸직 사용자가 아닙니다"
	}
	// 겸직자 그리드 생성
	AUIGrid.create("#grid_plural", columnLayout, auiGridProps);
	// 겸직자 그리드 더블클릭
	AUIGrid.bind("#grid_plural", "cellDoubleClick", function( event ) {
		if(confirm("겸직자 계정으로 로그인하시겠습니까?")) {
			//겸직자 로그인
			fnAjaxAction("/pluralLoginCheck.hdwp", {userCd:event.item.userCd});
			location.reload();
		}
	});

	fn_search_grid_data("pluralOfficeList.hdwp", "#grid_plural", {userId:pluralUserId});

}
