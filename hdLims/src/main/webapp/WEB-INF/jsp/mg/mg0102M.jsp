<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	btnEvent();
});
function btnEvent(){
	//저장
	  $('#btnSave').click(function() {

	    if(!confirm("저장 하시겠습니까?"))
			return;
		if(saveForm02.userCd.value==""){
    		alert("연구원을 선택해주세요.");
    		return;
    	}
		var data = $("#saveForm02").serializeFormJSON();

	  	var saveType = fnAjaxAction2("mg/mgLabUserRsfcDtlVrscUpdate.lims",JSON.stringify(data),'POST'); //직무 대행자 저장
	  	if(saveType > 0){
	  		alert('저장이 완료되었습니다');
	  	}
	  });

	  $('#btnUserSearch1').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=1').open();
	  });
	  $('#btnUserSearch2').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=2').open();
	  });
	  $('#btnUserSearch3').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=3').open();
	  });
	  $('#btnUserSearch4').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=4').open();
	  });
	  $('#btnUserSearch5').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=5').open();
	  });
	  $('#btnUserSearch7').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=7').open();
	  });
	  $('#btnUserSearch9').click(function() {
		  new LayerPop('subWrap', '/cm/cm1101P.lims?rsfc1=9').open();
	  });
}
function getReturnValueLab(returnValue){
	if(returnValue.rsfc =='1'){
		$('#saveForm02').find('#rsfc01').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc01Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='2'){
		$('#saveForm02').find('#rsfc02').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc02Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='3'){
		$('#saveForm02').find('#rsfc03').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc03Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='4'){
		$('#saveForm02').find('#rsfc04').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc04Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='5'){
		$('#saveForm02').find('#rsfc05').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc05Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='7'){
		$('#saveForm02').find('#rsfc07').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc07Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='9'){
		$('#saveForm02').find('#rsfc09').val(returnValue.userNm);
		$('#saveForm02').find('#rsfc09Cd').val(returnValue.userCd);
	};
}
</script>
<div id="subWrap">
<article class="subConStit">
<h6>직무인증및자격인증</h6>

</article>
	<form id="saveForm02">
		<input type="hidden" id="rsfcSeq" name="rsfcSeq">
		<input type="hidden" id="userCd" name="userCd">
		<table class="tb03_2">
	        <thead>
	            <tr>
	                <th class="wd300">구분</th>
	                <th>직책명</th>
	                <th class="wd10p">화학</th>
	                <th class="wd10p">생물학</th>
	                <th>직무대행자</th>
	            </tr>
	        </thead>

	        <tbody>
	            <tr>
	                <th rowspan="3">KOLAS 국제공인 시험기관</th>
	                <td>품질책임자</td>
	                <td data-group="rsfc1">
		                <input type="checkbox" name="rsfc1" id="rsfc1" value="Y" onClick="fn_onlyOneChk(this.form,'1');" disabled="disabled"> 정
		                <input type="checkbox" name="rsfc2" id="rsfc2" value="Y" onClick="fn_onlyOneChk(this.form,'2');"disabled="disabled"> 부
		            </td>
		            <td data-group="rsfc2">
		                <input type="checkbox" name="rsfc3" id="rsfc3" value="Y" onClick="fn_onlyOneChk(this.form,'3');"disabled="disabled"> 정
		                <input type="checkbox" name="rsfc4" id="rsfc4" value="Y" onClick="fn_onlyOneChk(this.form,'4');"disabled="disabled"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc01Cd" name="rsfc01Cd">
						<input type="text" id="rsfc01" name="rsfc01">
						<input type="hidden" id="rsfc01Cdz" name="rsfc01Cdz">
						<input type="text" id="rsfc01z" name="rsfc01z">

					</td>
	            </tr>
	            <tr>
	                <td> 기술책임자</td>
	                <td data-group="rsfc3">
	               		 <input type="checkbox" name="rsfc5" id="rsfc5" value="Y" onClick="fn_onlyOneChk(this.form,'5');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc6" id="rsfc6" value="Y" onClick="fn_onlyOneChk(this.form,'6');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc4">
	               		 <input type="checkbox" name="rsfc7" id="rsfc7" value="Y" onClick="fn_onlyOneChk(this.form,'7');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc8" id="rsfc8" value="Y" onClick="fn_onlyOneChk(this.form,'8');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc02Cd" name="rsfc02Cd">
						<input type="text" id="rsfc02" name="rsfc02">

					</td>
	            </tr>
	            <tr>
	                <td> 실무자</td>
	                <td data-group="rsfc5">
	               		 <input type="checkbox" name="rsfc9" id="rsfc9" value="Y" onClick="fn_onlyOneChk(this.form,'9');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc10" id="rsfc10" value="Y" onClick="fn_onlyOneChk(this.form,'10');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc6">
	               		 <input type="checkbox" name="rsfc11" id="rsfc11" value="Y" onClick="fn_onlyOneChk(this.form,'11');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc12" id="rsfc12" value="Y" onClick="fn_onlyOneChk(this.form,'12');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc03Cd" name="rsfc03Cd">
						<input type="text" id="rsfc03" name="rsfc03">

					</td>
	            </tr>
	        <thead>
	            <tr>
	                <th class="wd300">구분</th>
	                <th>직책명</th>
	                <th colspan=2>식품 및 농수산물</th>
	                <th>직무대행자</th>
	            </tr>
		    </thead>
	            <tr>
	                <th rowspan="3">KOLAS 국가공인 검사기관</th>
	                <td> 품질책임자</td>
	                <td colspan=2 data-group="rsfc7" >
	              		  <input type="checkbox" name="rsfc13" id="rsfc13" value="Y" onClick="fn_onlyOneChk(this.form,'13');"disabled="disabled"> 정
	              		  <input type="checkbox" name="rsfc14" id="rsfc14" value="Y" onClick="fn_onlyOneChk(this.form,'14');"disabled="disabled"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc04Cd" name="rsfc04Cd">
						<input type="text" id="rsfc04" name="rsfc04">
						<input type="hidden" id="rsfc04Cdz" name="rsfc04Cdz">
						<input type="text" id="rsfc04z" name="rsfc04z">
					</td>
	            </tr>
	            <tr>
	                <td> 기술책임자</td>
	                <td colspan=2  data-group="rsfc8">
	            	  	  <input type="checkbox" name="rsfc15" id="rsfc15" value="Y" onClick="fn_onlyOneChk(this.form,'15');"disabled="disabled"> 정
	            	  	  <input type="checkbox" name="rsfc16" id="rsfc16" value="Y" onClick="fn_onlyOneChk(this.form,'16');"disabled="disabled"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc05Cd" name="rsfc05Cd">
						<input type="text" id="rsfc05" name="rsfc05">

					</td>
	            </tr>
	            <tr>
	                <td> 실무자</td>
	                <td  colspan=2 data-group="rsfc9">
	             		   <input type="checkbox" name="rsfc17" id="rsfc17" value="Y" onClick="fn_onlyOneChk(this.form,'17');"disabled="disabled"> 정
	             		   <input type="checkbox" name="rsfc18" id="rsfc18" value="Y" onClick="fn_onlyOneChk(this.form,'18');"disabled="disabled"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc06Cd" name="rsfc06Cd">
						<input type="text" id="rsfc06" name="rsfc06">

					</td>
	            </tr>
	          <thead>
	            <tr>
	                <th class="wd300">구분</th>
	                <th>직책명</th>
	                <th class="wd10p">이화학</th>
	                <th class="wd10p">미생물</th>
	                <th>직무대행자</th>
	            </tr>
	        </thead>

	            <tr>
	                <th rowspan="3">식약처 식품 등 시험·검사기관</th>
	                <td>품질보증책임자</td>
	                <td data-group="rsfc10">
		                <input type="checkbox" name="rsfc19" id="rsfc19" value="Y" onClick="fn_onlyOneChk(this.form,'19');"disabled="disabled"> 정
		                <input type="checkbox" name="rsfc20" id="rsfc20" value="Y" onClick="fn_onlyOneChk(this.form,'20');"disabled="disabled"> 부
		            </td>
		            <td data-group="rsfc11">
		                <input type="checkbox" name="rsfc21" id="rsfc21" value="Y" onClick="fn_onlyOneChk(this.form,'21');"disabled="disabled"> 정
		                <input type="checkbox" name="rsfc22" id="rsfc22" value="Y" onClick="fn_onlyOneChk(this.form,'22');"disabled="disabled"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc07Cd" name="rsfc07Cd">
						<input type="text" id="rsfc07" name="rsfc07">

					</td>
	            </tr>
	            <tr>
	                <td>시험·검사책임자</td>
	                <td data-group="rsfc12">
	               		 <input type="checkbox" name="rsfc23" id="rsfc23" value="Y" onClick="fn_onlyOneChk(this.form,'23');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc24" id="rsfc24" value="Y" onClick="fn_onlyOneChk(this.form,'24');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc13">
	               		 <input type="checkbox" name="rsfc25" id="rsfc25" value="Y" onClick="fn_onlyOneChk(this.form,'25');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc26" id="rsfc26" value="Y" onClick="fn_onlyOneChk(this.form,'26');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc08Cd" name="rsfc08Cd">
						<input type="text" id="rsfc08" name="rsfc08">

					</td>
	            </tr>
	            <tr>
	                <td>시험·검사원</td>
	                <td data-group="rsfc14">
	               		 <input type="checkbox" name="rsfc27" id="rsfc27" value="Y" onClick="fn_onlyOneChk(this.form,'27');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc28" id="rsfc28" value="Y" onClick="fn_onlyOneChk(this.form,'28');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc15">
	               		 <input type="checkbox" name="rsfc29" id="rsfc29" value="Y" onClick="fn_onlyOneChk(this.form,'29');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc30" id="rsfc30" value="Y" onClick="fn_onlyOneChk(this.form,'30');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc09Cd" name="rsfc09Cd">
						<input type="text" id="rsfc09" name="rsfc09">

					</td>
	            </tr>
				<tr>
	                <th rowspan="3">식약처 축산물 시험·검사기관</th>
	                <td>품질보증책임자</td>
	                <td data-group="rsfc16">
		                <input type="checkbox" name="rsfc31" id="rsfc31" value="Y" onClick="fn_onlyOneChk(this.form,'31');"disabled="disabled"> 정
		                <input type="checkbox" name="rsfc32" id="rsfc32" value="Y" onClick="fn_onlyOneChk(this.form,'32');"disabled="disabled"> 부
		            </td>
		            <td data-group="rsfc17">
		                <input type="checkbox" name="rsfc33" id="rsfc33" value="Y" onClick="fn_onlyOneChk(this.form,'33');"disabled="disabled"> 정
		                <input type="checkbox" name="rsfc34" id="rsfc34" value="Y" onClick="fn_onlyOneChk(this.form,'34');"disabled="disabled"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc010Cd" name="rsfc010Cd">
						<input type="text" id="rsfc010" name="rsfc010">

					</td>
	            </tr>
	            <tr>
	                <td>시험·검사책임자</td>
	                <td data-group="rsfc18">
	               		 <input type="checkbox" name="rsfc35" id="rsfc35" value="Y" onClick="fn_onlyOneChk(this.form,'35');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc36" id="rsfc36" value="Y" onClick="fn_onlyOneChk(this.form,'36');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc19">
	               		 <input type="checkbox" name="rsfc37" id="rsfc37" value="Y" onClick="fn_onlyOneChk(this.form,'37');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc38" id="rsfc38" value="Y" onClick="fn_onlyOneChk(this.form,'38');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc011Cd" name="rsfc011Cd">
						<input type="text" id="rsfc011" name="rsfc011">

					</td>
	            </tr>
	            <tr>
	                <td>시험·검사원</td>
	                <td data-group="rsfc20">
	               		 <input type="checkbox" name="rsfc39" id="rsfc39" value="Y" onClick="fn_onlyOneChk(this.form,'39');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc40" id="rsfc40" value="Y" onClick="fn_onlyOneChk(this.form,'40');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc21">
	               		 <input type="checkbox" name="rsfc41" id="rsfc41" value="Y" onClick="fn_onlyOneChk(this.form,'41');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc42" id="rsfc42" value="Y" onClick="fn_onlyOneChk(this.form,'42');"disabled="disabled"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc012Cd" name="rsfc012Cd">
						<input type="text" id="rsfc012" name="rsfc012">

					</td>
	            </tr>
	            <tr>
	                <td colspan=2>직원</td>
	                <td data-group="rsfc22">
	               		 <input type="checkbox" name="rsfc43" id="rsfc43" value="Y" onClick="fn_onlyOneChk(this.form,'43');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc44" id="rsfc44" value="Y" onClick="fn_onlyOneChk(this.form,'44');"disabled="disabled"> 부
	               	</td>
	               	<td data-group="rsfc23">
	               		 <input type="checkbox" name="rsfc45" id="rsfc45" value="Y" onClick="fn_onlyOneChk(this.form,'45');"disabled="disabled"> 정
	               		 <input type="checkbox" name="rsfc46" id="rsfc46" value="Y" onClick="fn_onlyOneChk(this.form,'46');"disabled="disabled"> 부
	               	</td>
	                <td>
	                	<input type="hidden" id="rsfc013Cd" name="rsfc013Cd">
						<input type="text" id="rsfc013" name="rsfc013">

					</td>
	            </tr>
	            <tr>
	                <td colspan=2>시험원</td>
	                <td>
	               		 <input type="checkbox" name="rsfc47" id="rsfc47" value="Y" onClick="fn_onlyOneChk(this.form,'47');"disabled="disabled">
	               	</td>
	               	<td>
	               		 <input type="checkbox" name="rsfc48" id="rsfc48" value="Y" onClick="fn_onlyOneChk(this.form,'48');"disabled="disabled">
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc014Cd" name="rsfc014Cd">
						<input type="text" id="rsfc014" name="rsfc014">
					</td>
	            </tr>
	        </tbody>
	    </table>
		</form>
		</div>
