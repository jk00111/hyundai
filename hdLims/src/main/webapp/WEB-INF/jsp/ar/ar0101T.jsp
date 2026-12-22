<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 탭 메뉴 부분 시작 -->
<div id="subTab" class="tab tab01 mgT10">
	<ul>
		<li id="subTab_menu1" class="port_back tab_menu">의뢰</li>
		<li id="subTab_menu2" class="tab_menu">목록</li>
	</ul>
</div>
<!-- 탭 메뉴 부분 끝 -->

<!-- 탭 컨텐츠 부분 시작 -->
<article id="subTab_list" class="tab_list">
	<div id="subTab_sub1" class="tab_sub1 tab_sub"></div>
	<div id="subTab_sub2" class="tab_sub2 tab_sub"></div>
</article>

<form id="tabHidden" name="tabHidden" onsubmit="return false;">
	<input type="hidden" id="srcType" name="srcType" value="${srcType}">
</form>

<script type="text/javascript">
$(document).ready(function(){
	var srcType = $('#tabHidden').find('#srcType');
	if(fnIsEmpty(srcType)){
		fn_tab('#subTab', 0, ["/ar/ar0101I.lims", "/ar/ar0101M.lims"]);
	}else{
		$('#subTab_menu1').removeClass("port_back");
		fn_tab('#subTab', 1, ["/ar/ar0101I.lims", "/ar/ar0101M.lims"]);
	}
});
</script>