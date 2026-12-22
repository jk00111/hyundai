<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 탭 메뉴 부분 시작 -->
<div id="subTab" class="tab tab01 mgT10">
    <ul>
        <li id="subTab_menu1" class="port_back tab_menu">접수목록</li>
        <li id="subTab_menu2" class="tab_menu">기술책임자확인</li>
    </ul>
</div>
<!-- 탭 메뉴 부분 끝 -->

<!-- 탭 컨텐츠 부분 시작 -->
<article id="subTab_list" class="tab_list">
    <div id="subTab_sub1" class="tab_sub1 tab_sub"></div>
    <div id="subTab_sub2" class="tab_sub2 tab_sub"></div>
</article>

<script type="text/javascript">
    $(document).ready(() => {
        fn_tab('#subTab', 0, ["/ar/ar0301M.lims", "/ar/ar0301I.lims"]);
    });
</script>