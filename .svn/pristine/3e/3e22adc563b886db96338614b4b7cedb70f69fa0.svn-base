<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	initGrid04();
});

// 그리드 초기세팅
function initGrid04(){
	var columnLayout = [
	            	{ dataField : "subject", headerText : "교육명", width : 140 },
	            	{ dataField : "mngtInstNm", headerText : "주관처명", width : 140 },
	            	{ dataField : "edcPlace", headerText : "교육장소"},
	            	{ dataField : "edcObj", headerText : "교육목적"},
	            	{ dataField : "inexIe", headerText : "구분",
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "E") {
	            				return "외부";
	            			} else if(value == "I") {
	            				return "내부";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "beginDt", headerText : "시작일"},
	            	{ dataField : "endDt", headerText : "종료일"},
	            	{ dataField : "chngId", headerText : "등록자"},
	            	{ dataField : "chngDate", headerText : "등록일"}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap04", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap04"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
</script>
	<article class="subConStit">
		<h6>교육이수</h6>
	</article>
		<div id="grid_wrap04" class="gridResize"></div>