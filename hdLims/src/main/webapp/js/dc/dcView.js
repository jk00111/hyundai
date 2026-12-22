$.fn.dcViewMode = function(modeOpt) {
	var modeOption = null;

	modeOption = $.extend({
		mode:'view', // 보기모드 view:상세보기, edit:저장
		callBack:null
	}, modeOpt);

	//보기모드인 경우
	if(modeOption.mode == 'view')
		detailViewMode($(this), modeOption);
	else if(modeOption.mode == 'edit')
		detailEditMode($(this), modeOption);
}
function fnMode(value, wrapObj) {
	wrapObj.find('input').each(function(){
		if($(this).hasClass('anAble') == true)
			$(this).prop("readonly", true);
		else {
			if($(this).prop("type") != "reset")
				$(this).prop('readonly', value);
		}
	});
	wrapObj.find('select').each(function(){
		if($(this).hasClass('anAble') == true)
			$(this).prop("disabled", true);
		else
			$(this).prop('disabled', value);
	});
	wrapObj.find('textarea').each(function(){
		if($(this).hasClass('anAble') == true)
			$(this).prop("readonly", true);
		else
			$(this).prop('readonly', value);
	});
	wrapObj.find('.dateBox input').each(function(){
		var id = $(this).prop('id');
		$('#'+id).datepicker("option", "disabled", value);
	});
	wrapObj.find('.aui-grid').each(function(){
		var id = $(this).parent().prop('id');
		AUIGrid.setProperty('#'+id, "editable", !value);
	});
}
function detailEditMode (wrapObj, modeOption) {
	//file
	wrapObj.find('.ajax-upload-dragdrop').show();
	var fileBtnArray = $('.ajax-file-upload-red');
	fileBtnArray.each(function(){
		if($(this).text() == '삭제'){
			$(this).css("display","inline-block");
		}
	});
	var fileProgress = $('.ajax-file-upload-progress');
	fileProgress.each(function(){
		$(this).css("display","block");
	});
	wrapObj.find('button').each(function(){
		$(this).show();
	});
	fnMode(false, wrapObj);
}
function detailViewMode(wrapObj, modeOption) {

	fnMode(true, wrapObj);

	wrapObj.find('button').each(function(){
		$(this).hide();
	});

	wrapObj.find('.ajax-upload-dragdrop').hide();
	var fileBtnArray = $('.ajax-file-upload-red');
	fileBtnArray.each(function(){
		if($(this).text() == '삭제'){
			$(this).css("display","none");
		}
	});
	var fileProgress = $('.ajax-file-upload-progress');
	fileProgress.each(function(){
		$(this).css("display","none");
	});
}