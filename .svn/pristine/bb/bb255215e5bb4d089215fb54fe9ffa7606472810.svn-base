function LayerPop(div, url, data, obj){
	this.div  = div;
	this.url  = url;
	this.data = data;
	this.obj  = obj;

	// 엔터키 눌렀을 경우
	$('#'+this.div).on("keydown", "input:text", function(event){
		if(event.keyCode == 13){
			return false;
		}
	});

	$('#'+this.div).on("click", "input[type=reset]", function(){
		$('.popup_bg, .popContent').fadeOut(500);
		$('.popupWrap').empty();
		$('.popupWrap').remove();
    });
}

LayerPop.prototype.open = function(data){
	$('.popup_bg').fadeIn(200);
	fnPopView(this.div, this.url, data);
}

function fnPopOpen(div, html){

	$('#'+div).append(html);
	if(div == 'bigPopDiv'){
		$('.popContent').mainCenter();
	}else{
		$('.popContent').center();
	}
	$('.popContent').fadeIn(500);

	var width = $('.popContent').width();
    //팝업 내부 그리드 초기 로드시 리사이즈
    $('.popContent').find('.gridResize').each(function(){
		var domId = $(this).attr('id');
		AUIGrid.resize("#"+domId, width, 200);
	});
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnPopView(div, url, data) {
	var ret = null;
	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : true,
		data : data,
		beforeSend:function(){
		},
		success : function(html) {
			ret = html;
		},
		complete:function(){
			fnPopOpen(div, ret);
		},
		error : function() {
			alert('[002]팝업을 찾을 수 없습니다.');
		}
	});
	return ret;
}


function HalfLayerPop(div, url, data, obj){
	this.div  = div;
	this.url  = url;
	this.data = data;
	this.obj  = obj;

	$('#'+this.div).on("click", "input[type=reset]", function(){
		$('.popup_bg, .popContentHalf').fadeOut(500);
		$('.popupWrap').remove();
    });
}

HalfLayerPop.prototype.open = function(data){
	$('.popup_bg').fadeIn(200);
	fnPopViewHalf(this.div, this.url, this.data);
}

function fnPopOpenHalf(div, html){

	$('#'+div).append(html);

    $('.popContentHalf').center();
	$('.popContentHalf').fadeIn(500);

	var width = $('.popContent').width=50%
    //팝업 내부 그리드 초기 로드시 리사이즈
    $('.popContentHalf').find('.gridResize').each(function(){
		var domId = $(this).attr('id');
		AUIGrid.resize("#"+domId, width, 330);
	});
}

/**
 * @설명 : 페이지를 가져온다
 * @파라미터 : url - 주소 , div - 페이지를 붙여넣을 태크 , data - 조회조건
 */
function fnPopViewHalf(div, url, data) {
	var ret = null;
	$.ajax({
		url : url,
		type : 'GET',
		dataType : 'html',
		async : true,
		data : data,
		beforeSend:function(){
		},
		success : function(html) {
			ret = html;
		},
		complete:function(){
			fnPopOpenHalf(div, ret);
		},
		error : function() {
			alert('[002]팝업을 찾을 수 없습니다.');
		}
	});
	return ret;
}

/**
 * @설명 : DIALOG 팝업
 */
function dialogPop () {
	/**기존 dialog 삭제**/
	$('.ui-dialog').remove();

	$( "#popDialog" ).dialog({
	    autoOpen: false,
	    modal: true,
	    show: {
	      effect: "blind",
	      duration: 700
	    },
	    hide: {
	      effect: "explode",
	      duration: 700
	    },
	    beforeClose:function ( event, ui ) {
	    	$('#popDialog').empty();
	    	$('#popDialog>div, #popDialog>script').remove();
	    },
	    close:function( event, ui ) {
	    	/**추가**/
	    	//$(event.target).dialog("destory").remove();
	    },
	    create: function( event, ui ) {
		  	 $('.ui-dialog').css('z-index',2000);
		  	 $('.ui-dialog').css('position','absolute');
	    },
	    open: function( event, ui ) {
	  	  var $this =  $(this);
	  	  var dWidth = $this.dialog("option", "width") - 30; // jQuery UI 다이얼로그 패딩 및 마진 계산한 값 빼주기
	  	  var dHeight = $this.dialog("option", "height") - 130;
	  	  /**추가 중첩 생성 방지**/
	  	  $("div.ui-dialog").not(':first').remove();
	    }
	});
}
/**
 * @설명 : DIALOG 팝업 open
 * @파라미터 : url-주소, div-dialogPop 붙일 div, data-data, tagetDiv-tagetDiv
 */
function dialogOpen (url, data, tagetDiv, width, height) {
	fnViewPage(url, "popDialog", data);

  	var $dia = $('#popDialog');
	if($dia.dialog("isOpen")) {
		return;
	}
  	$dia.dialog("option", {
  		position : { /*my: "center", at: "center",*/ of: window },
  		height : height,
  		width : width,
		minWidth : width,
		minHeight : height,
  	}).dialog( "open" );
}
//*************************************************************************************************