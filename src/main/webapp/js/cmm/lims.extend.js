/**
 * serializeFormJSON : 폼을 json Object로 변환한다.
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

$.fn.center = function(){
	this.css("position", "absolute");
	//($(window).height() - height) / 2 + "px"
	//this.css("top",  ($(window).height() - $(this).outerHeight()) / 2 + "px" );
	this.css('top', Math.max(0, (($(window).height() - $(this).outerHeight()) / 2) + $(window).scrollTop() - 100) + "px")
	//this.css("left", "50px" );
	return this;
}

$.fn.mainCenter = function(){
	this.css("position", "absolute");
	this.css('top', Math.max(0, (($(window).height() - $(this).outerHeight()) / 2) + $(window).scrollTop() ) + "px")
	this.css('left', Math.max(0, (($(window).width() - $(this).outerWidth()) / 2) + $(window).scrollLeft() ) + "px")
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
$.fn.show = function(){
	$(this).trigger('show');
	var obj = _oldshow.apply(this, arguments);
	mtcHeight();
	return obj;
}
var _oldhide = $.fn.hide;
$.fn.hide = function(){
	$(this).trigger('hide');
	var obj = _oldhide.apply(this, arguments);
	mtcHeight();
	return obj;
}
var _oldremove = $.fn.remove;
$.fn.remove = function(){
	$(this).trigger('remove');
	var obj = _oldremove.apply(this, arguments);
	mtcHeight();
	return obj;
}
function mtcHeight(){
	var left  = $('.subLeft').height();
	var right = $('.subRightCon').height();
	if(left != right){
		if(typeof $.fn.matchHeight._update() === 'undefined'){
			$('.subLeft').matchHeight({
				target: $('.subRightCon')
			});
		}else{
			$.fn.matchHeight._update();
		}
	}
}