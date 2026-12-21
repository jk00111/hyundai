<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContent wd90p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContent">
		<article class="subConStit">
			<h6>업체 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn">조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm" onsubmit="return false;">
			<table class="tb02 mgT10 mgB20">
			<tr>
				 <th>업체명</th>
    <td>
    	<input type="text" id="entpNm" name="entpNm" class="wd100p"/>
    </td>
    <th>구분</th>
    <td>
    	<select id="selected" name="selected" class="wd100p">
    		<option id = "entp" value = "ENTP0">전체</option>
	    	<option id = "entp" value = "ENTP1" selected="selected">업체</option>
	    	<option id = "entp" value = "ENTP2">영업점</option>
	    	<option id = "entp" value = "ENTP3">협력사</option>
		</select>
    </td>
				</tr>
			</table>
		</form>

		<article class="subConStit">
			<h6>업체 목록</h6>

		</article>
		<div id="popGrid_wrap" class="gridResize wd100P"></div>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn" class="tbBtn">선택</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {

	popGrid();
	popEvent();
	gridResize();
});

function popGrid(){
	var columnLayout = [
	                    { dataField : "entp", headerText : "구분", width : 100 ,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "ENTP1") {
		            				return "업체";
		            			} else if(value == "ENTP2") {
		            				return "사업장";
		            			} else if(value == "ENTP3") {
		            				return "협력사";
		            			}
		            			return value;
		            		}
	                    },
	                    { dataField : "entpNm",       headerText : "업체명", width : 200},
	                    { dataField : "entpChrgTel",       headerText : "연락처", width : 100},
	                    { dataField : "entpChrg",       headerText : "담당자", width : 100},
	                    { dataField : "entpAddr",       headerText : "소재지"},
	                    { dataField : "entpCeo",       headerText : "대표자명"},
	                    { dataField : "entpTel",       headerText : "전화번호"},
	                    { dataField : "entpRegNo",       headerText : "영업허가_신고번호"},
	                    { dataField : "entpFax", headerText : "FAX"}
	];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	showRowCheckColumn : true,// 체크박스 표시 설정
    });
	AUIGrid.bind("#popGrid_wrap", "cellDoubleClick", function( event ) {
		$('#pop02Btn').click();
	});

}
function popEvent(){

	//조회
	$('#pop01Btn').click(function() {
		var data = $("#SearchForm").serializeFormJSON();
		var obj = $(".popupWrap").find('button, input[type=reset]');
		fn_search_grid("ar/selectEntpPop.lims","SearchForm", "#popGrid_wrap", obj);
	});

	//선택
	$('#pop02Btn').click(function() {
		var selectedItems = AUIGrid.getSelectedItems("#popGrid_wrap");
		if(selectedItems == ''){
			alert('선택된 행이 없습니다.');
		}else if(confirm('선택한 업체를 반영하시겠습니까?')){
		var returnValue = {
            		 	   entpNm:selectedItems[0].item.entpNm,
            		 	   entpAddr:selectedItems[0].item.entpAddr,
            		 	   entpChrg:selectedItems[0].item.entpChrg,
            		 	   entpCeo:selectedItems[0].item.entpCeo,
            		 	   entpTel:selectedItems[0].item.entpTel,
            		 	   entpRegNo:selectedItems[0].item.entpRegNo,
            		 	   entpFax:selectedItems[0].item.entpFax,
            		 	   entpChrgTel:selectedItems[0].item.entpChrgTel
            		 	  };
			getReturnValue(returnValue);

			$('#pop03Btn').click();
		}
	});
}

</script>
<!-- 팝업 wrap 끝 -->
</section>



