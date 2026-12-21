
/*서브메뉴 닫고열기*/
$(function() {


	$(window).resize(function(){

		  if($(window).width() >= 1800){
		//$(".subRightCon").removeClass("open").addClass("close");
			  $(".subRightCon").css("width","88.5%");
		  }else if($(window).width() >= 1600){
		//$(".subRightCon").removeClass("open").addClass("close");
			  $(".subRightCon").css("width","86.7%");
		 }
		 else if($(window).width() >= 1300){
		//$(".subRightCon").removeClass("open").addClass("close");
			$(".subRightCon").css("width","85%");
		 }
		 else if($(window).width() >= 1000){
		//$(".subRightCon").removeClass("open").addClass("close");
			$(".subRightCon").css("width","83%");
		 }
		}).resize();


$(".subLeftToggle").click(function() {

if ( $("#subLeft").hasClass("open") )  {
$(".subLeft").removeClass("open").addClass("close").css("background","rgba(255,255,255,0)");
$(".subLeftMenu, .subLeftToggle span").fadeOut(200);
$(".subLeftToggle").addClass("open");
$(".subRightCon").animate({left:'40px'},0);

$(window).resize(function(){

if($(window).width() >= 1800){
//$(".subRightCon").removeClass("close").addClass("open");
$(".subRightCon").css("width","97.5%")

}
else if($(window).width() >= 1600){
//$(".subRightCon").removeClass("close").addClass("open");
$(".subRightCon").css("width","97%")

  }
     else if($(window).width() >= 1000){
  $(".subRightCon").css("width","96.8%")
//$(".subRightCon").removeClass("close").addClass("open");
  }
}).resize();

}

else { $(".subLeft").removeClass("close").addClass("open").css("background","rgba(255,255,255,1)");
$(".subLeftMenu, .subLeftToggle span").fadeIn(200);
$(".subLeftToggle").removeClass("open");
$(".subRightCon").animate({left:'214px'},0);

$(window).resize(function(){

  if($(window).width() >= 1800){
//$(".subRightCon").removeClass("open").addClass("close");
$(".subRightCon").css("width","88.5%")

  }else if($(window).width() >= 1600){
//$(".subRightCon").removeClass("open").addClass("close");
$(".subRightCon").css("width","86.7%")

  }
   else if($(window).width() >= 1000){
//$(".subRightCon").removeClass("open").addClass("close");
$(".subRightCon").css("width","83%")

  }
}).resize();

}

});

});


/*
$(function() {

$(window).resize(function(){

  if($(window).width() >= 1800){
    $(".subRightCon").css("width","87.8%")
    //$(".subLeft").css("width","11%")
  }else if($(window).width() >= 1600){
    $(".subRightCon").css("width","88%")
    //$(".subLeft").css("width","11%")
  }
   else if($(window).width() >= 1300){

    $(".subConUpperInner").css("width","99%")
    $(".subConInner").css("width","99%")
    $(".subRightCon").css("width","84%")
    $(".subRightCon").css("width","15%")
    $(".subRightCon").css("width","99%")
  }
}).resize();

});
*/


/*
$(function() {

  if( $(window).width() > 1800 ) {
  }
  else {  }


windowResize();
$(window).resize(windowResize);

});
*/

/*탭버튼*/
$(document).ready(function(){
$(".tab_list > *").eq(0).show().siblings().hide();
for(var ti=0; ti<5; ti++){
tiP = ti+1
  $("#tab_menu"+tiP+"").click(function(){
   $(".tab_sub"+tiP+"").show();
   $("#tab_menu"+tiP+"").addClass("port_back");
  });
}
$(".tab ul li").click(function (){
 var tragetLi = $(this).index();
 $(this).addClass("port_back");
 $(".tab ul li").not(this).removeClass("port_back");
 $(".tab_list > *").eq(tragetLi).show().siblings().hide();
});
});

/*서브컨텐츠영역 반응형 처리*/
$(function() {

windowResize();
$(window).resize(windowResize);

});

function windowResize() {

  var winsRightMn = $("#topHeader").height() + $("#mainHeader").height() + $("#subConUpper").height() + $("#footer").height()
  var subRightConMHei = $(window).height() - winsRightMn
  $(".subRightCon").css("min-height",""+subRightConMHei+"px")

}


/*탑무브*/
jQuery(document).ready(function() {

	$(".moveTop").on("click", function() {
	$('html,body').animate({scrollTop:'0'},500);
});
});


/*셀렉트링크*/
$(function() {
$("#familySite").on("change",function(e){
 switch(e.currentTarget.selectedIndex){
  case 1: window.open("#");
  break;
  case 2: window.open("#");
  break; };
});
});

/*전체메뉴*/
$(function() {
/*LNB-메인메뉴-2뎁스메뉴*/
  $("#lnb > li.lnbLst").stop().mouseenter(function(){
   $(this).children("ul.lnbSub").stop().fadeIn();
  });
  $("#lnb > li.lnbLst").stop().mouseleave(function(){
   $(this).children("ul.lnbSub").stop().fadeOut();
  });

/*LNB-메인메뉴-3뎁스메뉴*/
/*
  $("#lnb li.lnbSubLst").stop().mouseenter(function(){
   $(this).children("ul.lnbSub2").stop().fadeIn();
  });
  $("#lnb li.lnbSubLst").stop().mouseleave(function(){
   $(this).children("ul.lnbSub2").stop().fadeOut();
  });
*/
/*
$("#lnb").stop().mouseenter(function() {
 $(".lnbSubBg, .lnbSub").stop().slideDown(500);
 $(".lnbSubLstA").stop().fadeIn(0);
});

$("#lnb").stop().mouseleave(function() {
 $(".lnbSubBg, .lnbSub").stop().slideUp(300);
 $(".lnbSubLstA").stop().fadeOut();
});

$(".lnbSubLst").stop().mouseenter(function() {
 $(this).children(".lnbSub2").stop().slideDown(300);
});

$(".lnbSubLst").stop().mouseleave(function() {
 $(this).children(".lnbSub2").stop().slideUp(200);
});
*/
	});


/*토글*/
$(function() {

$(".toggleLnbSub, .lnbLst").mouseenter(function() {
$(".lnbLstA").eq($(this).index()).css("color","#fff").css("background","#77a2eb");
/*
ip = $(this).index() + 1

$(".lnbIco").eq($(this).index()).removeClass("lnbIco0"+ip+"").addClass("lnbIco0"+ip+"_on");
$(".lnbIco").eq($(this).index()).removeClass("lnbIco"+ip+"").addClass("lnbIco"+ip+"_on");
*/
ip = $(this).index() + 1
if (ip < 10 ) {
$(".lnbIco").eq($(this).index()).removeClass("lnbIco0"+ip+"").addClass("lnbIco0"+ip+"_on");
} else {
$(".lnbIco").eq($(this).index()).removeClass("lnbIco0"+ip+"").addClass("lnbIco"+ip+"_on");
}

});

$(".toggleLnbSub, .lnbLst").mouseleave(function() {
$(".lnbLstA").eq($(this).index()).css("color","#e3e8f2").css("background","#598de4");

/*
$(".lnbIco").eq($(this).index()).removeClass("lnbIco0"+ip+"_on").addClass("lnbIco0"+ip+"");
$(".lnbIco").eq($(this).index()).removeClass("lnbIco"+ip+"_on").addClass("lnbIco"+ip+"");
*/

if (ip < 10 ) {
$(".lnbIco").eq($(this).index()).removeClass("lnbIco0"+ip+"_on").addClass("lnbIco0"+ip+"");
} else {
$(".lnbIco").eq($(this).index()).removeClass("lnbIco"+ip+"_on").addClass("lnbIco0"+ip+"");
}

});

$(".lnbToggle").on("click", function() {

if($(".lnbToggle li div").hasClass("lnbToggleIco")){
$(".lnbToggle li div").removeClass("lnbToggleIco").addClass("lnbToggleIco_on");

$(".lnbToggleDdm").stop().slideDown(300);

}else{
$(".lnbToggle li div").removeClass("lnbToggleIco_on").addClass("lnbToggleIco");

$(".lnbToggleDdm").stop().slideUp(200);

}
});
/*
var lnb = $(".lnb").html();
$(".lnbToggleDdmInner").html(lnb);
*/
	});



/*서브메뉴*/

$(function() {


$(".subLeftMenu > ul > li > a.close, .subLeftMenu > ul > li > ul.close").stop().mouseenter(function() {
 /*
 $(this).parent("li").children("ul").stop().slideDown(400);
 */
 $(this).parent("li").children("a").removeClass("close").addClass("on").children(".snbArrow").removeClass("snbArrow_off").addClass("snbArrow_on")
 $(this).children(".snbArrow").removeClass("snbArrow_off").addClass("snbArrow_on")


});


$(".subLeftMenu > ul > li > a.close, .subLeftMenu > ul > li > ul.close").stop().mouseleave(function() {
 /*
 $(this).parent("li").children("ul").stop().slideUp(300);
*/
 $(this).parent("li").children("a").addClass("close").removeClass("on").children(".snbArrow").removeClass("snbArrow_on").addClass("snbArrow_off")
});


});


/*제이쿼리UI달력*/
  $(function() {
    $( "#datepicker1" ).datepicker({
      showOn: "button",
      buttonImage: "../img/caleIcn.png",
      buttonImageOnly: true,
      buttonText: "Select date"
    });
      $( "#datepicker2" ).datepicker({
      showOn: "button",
      buttonImage: "../img/caleIcn.png",
      buttonImageOnly: true,
      buttonText: "Select date"
    });
    $( ".datepicker" ).datepicker({
      showOn: "button",
      buttonImage: "../img/caleIcn.png",
      buttonImageOnly: true,
      buttonText: "Select date"
    });
  });



/*반응형 칼럼단-여백-css연동*/
/*
$(function() {

var col = 6 // 칼럼갯수
var MgPct = 2 //마진 퍼센트
var colPct = 100 / col // 칼럼 퍼센트
var colMn = col - 1 //전체 마진 갯수
var colMsum = colMn * MgPct // 전체 마진갯수와 마진퍼센트를 곱해, 전체 마진퍼센트 계산
var colMresult = colPct - (colMsum/col)
$(".colM").css("width",colMresult + "%").css("marginRight",MgPct + "%");
$(".colML").css("width",colMresult + "%");

function windowResize() {

var col_md = 2 // 칼럼갯수
var MgPct_md = 3 //마진 퍼센트
var colPct_md = 100 / col_md // 칼럼 퍼센트
var colMn_md = col_md - 1 //전체 마진 갯수
var colMsum_md = colMn_md * MgPct_md // 전체 마진갯수와 마진퍼센트를 곱해, 전체 마진퍼센트 계산
var colMresult_md = colPct_md - (colMsum_md/col_md)

	if( $(window).width() < 1200 ) {
		$(".colM_md").css("width",colMresult_md + "%").css("marginRight",MgPct_md + "%");
		$(".colML_md").css("width",colMresult_md + "%"); }
	else {  }
	}

windowResize();
$(window).resize(windowResize);

});
*/



