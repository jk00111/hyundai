<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>index</title>

<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/js/AUIGrid/AUIGrid_style.css'/>" />

<script type="text/javascript"
	src="<c:url value='/js/jquery-2.1.1.js'/>"></script>
<script type="text/javascript"
	src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript"
	src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript">
	var columnLayout = [ {
		dataField : "name",
		headerText : "Name",
		width : 140
	}, {
		dataField : "country",
		headerText : "Country",
		width : 120
	}, {
		dataField : "product",
		headerText : "Product",
		width : 120
	}, {
		dataField : "quantity",
		headerText : "Quantity"
	}, {
		dataField : "price",
		headerText : "Price",
		dataType : "numeric"
	}, {
		dataField : "date",
		headerText : "Date"
	} ];

	// 윈도우 onload 이벤트 핸들링
	// 만약 jQuery 사용한다면, $(document).ready(function() {}); 사용하세요.
	window.onload = function() {
	    // 실제로 #grid_wrap 에 그리드 생성
	    myGridID = AUIGrid.create("#grid_wrap", columnLayout);

	    var gridData = [{
	        "id": "#Cust0",
	        "date": "2014/10/01",
	        "name": "Steve",
	        "country": "USA",
	        "flag": "usa.png",
	        "product": "IPad Air",
	        "color": "Green",
	        "quantity": 3,
	        "price": 630700
	    }, {
	        "id": "#Cust1",
	        "date": "2014/09/30",
	        "name": "Emma",
	        "country": "Korea",
	        "flag": "korea.png",
	        "product": "LG G3",
	        "color": "Pink",
	        "quantity": 1,
	        "price": 503800
	    }, {
	        "id": "#Cust2",
	        "date": "2014/09/29",
	        "name": "Emma",
	        "country": "Japan",
	        "flag": "japan.png",
	        "product": "IPad Air",
	        "color": "Yellow",
	        "quantity": 7,
	        "price": 66900
	    }];

	    // 그리드에 데이터 세팅
        AUIGrid.setGridData(myGridID, gridData);

	};


</script>
</head>
<body>
	<div id="grid_wrap" style="width: 800px; height: 480px;"></div>
</body>
</html>