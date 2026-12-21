<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<section class="popupWrap">
<!-- 팝업 wrap 시작 -->
	<!-- 팝업 시작 -->
	<div class="popup popContentHalf wd90p">
	<!-- 팝업 내부 컨텐츠 시작 -->
	<div id="popContentHalf">
		<article class="subConStit">
			<h6>의뢰부서 선택</h6>
			<div class="tbBtnBox">
				<button type="button"  id="pop01Btn" class="tbBtn" >조회</button>
			</div>
		</article>
		<form id="SearchForm" name="SearchForm">
			<table class="tb02 mgT10 mgB5">
			<tr>
			<th>회사</th>
					<td>
						<select id="deptName" name="deptName">
							<option value=''>전체</option>
							<c:forEach var="item" items="${deptLst}" varStatus="status">
								<option value='<c:out value='${item.code}'/>'><c:out value='${item.codeName}'/></option>
							</c:forEach>
						</select>
					</td>
			<th>부서명</th>
		    <td>
		    	<input type="text" id="deptName2" name="deptName2" class="wd200" onkeyup="enterkey();"/>
		    </td>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="userNm" name="userNm" class="wd200" onkeyup="enterkey();"/>
		    </td>
		</tr>
			</table>

		</form>

		<article class="subConStit">
			<h6>사용자 목록</h6>

		</article>

		<div style="float:left;width:45%">
			<div>
				<div id="popGrid_wrap"class="gridResize" style="height:330px; "></div>
			</div>
		</div>

		<div style="width: 3%; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; top:190px;">
			<div id="tbBtnBox" >
				<div>
					<div id="select1" class="raBtn">></div>
				</div>
				<br>
				<div>
					<div id="select1back" class="raBtn"><</div>
				</div>
			</div>
		</div>

		<div style="width: 3%; position:absolute; left:0; margin-left:auto; right:0; margin-right:auto; top:360px;">
			<div id="tbBtnBox">
				<div>
					<div id="select2" class="raBtn">></div>
				</div>
				<br>
				<div>
					<div id="select2back" class="raBtn"><</div>
				</div>
			</div>
		</div>


		<br>
		<div style="float:right; width:45%">
		<article class="subConStit">
			<h6>의뢰 부서</h6>

		</article>
			<form id="selectForm" name="selectForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="deptUser" name="deptUser" class="wd200"  disabled="disabled" value="${dptParam.reqDeptNm}"/>
		    	<input type="hidden" id="reqDeptCd" name="reqDeptCd" class="wd2001" value="${dptParam.reqDeptCd}"/>
		    	<input type="hidden" id="reqUserId" name="reqUserId" class="wd200" value="${dptParam.reqUserId}"/>
		    </td>
		</tr>
			</table>

		</form>

		<br><br>
		<article class="subConStit">
			<h6>참조 부서</h6>

		</article>
			<form id="selectForm2" name="selectForm">
			<table class="tb02 mgT10 mgB20">
			<tr>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="reference1" name="reference1" class="wd200"  disabled="disabled" value="${dptParam.refDept1Nm}"/>
		    	<input type="hidden" id="refDept1Cd" name="refDept1Cd" class="wd200" value="${dptParam.refDept1Cd}"/>
		    	<input type="hidden" id="refUser1Id" name="refUser1Id" class="wd200" value="${dptParam.refUser1Id}"/>
		    </td>
			</tr>
			<tr>
			<th>사용자명</th>
		    <td>
		    	<input type="text" id="reference2" name="reference2" class="wd200"  disabled="disabled" value="${dptParam.refDept2Nm}"/>
		    	<input type="hidden" id="refDept2Cd" name="refDept2Cd" class="wd200" value="${dptParam.refDept2Cd}"/>
		    	<input type="hidden" id="refUser2Id" name="refUser2Id" class="wd200" value="${dptParam.refUser2Id}"/>
		    </td>
			</tr>
			</table>

		</form>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="button"  id="pop02Btn"  class="tbBtn">선택</button>
				<input type="reset"    id="pop03Btn"  value="취소">
			</div>
		</article>
		</div>
	</div>
	<!-- 팝업 내부 컨텐츠 끝 -->
	</div>
	<!-- 팝업 끝 -->

<script type="text/javascript">
$(document).ready(function() {
	initGrid();
	initEvent();

});

function initGrid(){
	var columnLayout = [
	                    { dataField : "deptCd",        headerText : "부서id",visible : false} ,
	                    { dataField : "deptLv2",        headerText : "회사",visible : false} ,
	                    { dataField : "deptName",       headerText : "부서"} ,
	                    { dataField : "userNm",     headerText : "사용자"} ,
	                    { dataField : "userId",        headerText : "사용자id",visible : false}
	];

	AUIGrid.create("#popGrid_wrap", columnLayout, {
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	showRowCheckColumn : true// 체크박스 표시 설정
    });

}
//엔터키 이벤트
function enterkey(){
	if(window.event.keyCode == 13){
		$('#pop01Btn').click();
	}
}

function initEvent(){

	//조회
	$('#pop01Btn').click(function() {
		var data = $("#SearchForm").serializeFormJSON();
    	fn_search_grid("/cm/selectDeptUser.lims", "SearchForm", "#popGrid_wrap");
	});

	//선택
	$('#pop02Btn').click(function() {
		 if(confirm('선택한 내용을 반영하시겠습니까?')){

			var returnValue = {deptUser:$('#selectForm').find('#deptUser').val()
					,reference1:$('#selectForm2').find('#reference1').val()
					,reference2:$('#selectForm2').find('#reference2').val()
					,reqDeptCd:$('#selectForm').find('#reqDeptCd').val()
					,reqUserId:$('#selectForm').find('#reqUserId').val()
					,refDept1Cd:$('#selectForm2').find('#refDept1Cd').val()
					,refUser1Id:$('#selectForm2').find('#refUser1Id').val()
					,refDept2Cd:$('#selectForm2').find('#refDept2Cd').val()
					,refUser2Id:$('#selectForm2').find('#refUser2Id').val()};

				getReturnValueDeptUser(returnValue);

			$('#pop03Btn').click();
		}
	});

	//부서선택
	$('#select1').click(function() {
		var checkedItems = AUIGrid.getCheckedRowItems("#popGrid_wrap");
		if(checkedItems.length > 1 || checkedItems.length == 0){
			alert('한개의 부서만 선택해주세요.');
		}else{
			$('#selectForm').find('#deptUser').val(checkedItems[0].item.deptName+" "+checkedItems[0].item.userNm);
			$('#selectForm').find('#reqDeptCd').val(checkedItems[0].item.deptCd);
			$('#selectForm').find('#reqUserId').val(checkedItems[0].item.userId);
			AUIGrid.setAllCheckedRows("#popGrid_wrap");
		}
	});

	$('#select1back').click(function() {
		$('#selectForm').find('#deptUser').val("");
		$('#selectForm').find('#reqDeptCd').val("");
		$('#selectForm').find('#reqUserId').val("");
	});

	//참조부서선택
	$('#select2').click(function() {
		var checkedItems = AUIGrid.getCheckedRowItems("#popGrid_wrap");
		if(checkedItems.length == 0  || checkedItems.length > 2){
			alert('참조부서는 2개부서까지만 가능합니다.');
		}else{
			if(checkedItems.length == 1 && selectForm2.reference1.value == ""){
			$('#selectForm2').find('#reference1').val(checkedItems[0].item.deptName+" "+checkedItems[0].item.userNm);
			$('#selectForm2').find('#refDept1Cd').val(checkedItems[0].item.deptCd);
			$('#selectForm2').find('#refUser1Id').val(checkedItems[0].item.userId);

			}else if(checkedItems.length == 2){
				$('#selectForm2').find('#reference1').val(checkedItems[0].item.deptName+" "+checkedItems[0].item.userNm);
				$('#selectForm2').find('#refDept1Cd').val(checkedItems[0].item.deptCd);
				$('#selectForm2').find('#refUser1Id').val(checkedItems[0].item.userId);

				$('#selectForm2').find('#reference2').val(checkedItems[1].item.deptName+" "+checkedItems[1].item.userNm);
				$('#selectForm2').find('#refDept2Cd').val(checkedItems[1].item.deptCd);
				$('#selectForm2').find('#refUser2Id').val(checkedItems[1].item.userId);

			}else if(checkedItems.length == 1 && selectForm2.reference1.value != ""){

				$('#selectForm2').find('#reference2').val(checkedItems[0].item.deptName+" "+checkedItems[0].item.userNm);
				$('#selectForm2').find('#refDept2Cd').val(checkedItems[0].item.deptCd);
				$('#selectForm2').find('#refUser2Id').val(checkedItems[0].item.userId);

			}

			AUIGrid.setAllCheckedRows("#popGrid_wrap");
		}
	});

	$('#select2back').click(function() {
		$('#selectForm2').find('#reference1').val("");
		$('#selectForm2').find('#reference2').val("");
	});
}

$('#deptName').change(function(){
	$('#pop01Btn').click();
});

</script>
<!-- 팝업 wrap 끝 -->
</section>



