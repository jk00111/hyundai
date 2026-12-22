<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
<title>통합위생관리시스템</title>

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/editor/bootstrap/3.3.6/bootstrap.min.css'/>" />


<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/editor/bootstrap/3.3.6/bootstrap.min.js'/>"></script>

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/editor/summernote.css'/>" />
<script type="text/javascript" src="<c:url value='/editor/summernote.js'/>"></script>

</head>
<body>
111
	<div id="editer">dd</div>

<script type="text/javascript">
alert($('#editer').text());
$('#editer').summernote();
</script>
</body>