<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {
	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'cp01SearchForm');

	ajaxComboCheckBoxSearch("P14002", "P16", "cp01SearchForm");

	//초기화
	initGrid(returnValue.brofcLst);
	initSearch(returnValue.nbrofcLst);
	initEvent();

	//수정권한
	var auth = ${auth};
	if(parseInt(returnValue.viewRole) < 10)
		auth = true;

	$('#wrap').authArtice(auth);
	if(auth)
		$('#cp01Btn01').click();

});

function initSearch(brofcLst){
	fnDatePickerImg("complainDtStr");
	fnDatePickerImg("complainDtEnd");
	fnDatePickerImg("wizDtStr");
	fnDatePickerImg("wizDtEnd");
	$('#cp01SearchForm').find('#complainDtStr').val(fnGetToday(3,0));
	$('#cp01SearchForm').find('#complainDtEnd').val(fnGetToday(0,0));
	$('#cp01SearchForm').find('#wizDtStr').val(fnGetToday(3,0));
	$('#cp01SearchForm').find('#wizDtEnd').val(fnGetToday(0,0));
	jsonComboForm("brofc", "${session.brofc}", "NON","cp01SearchForm", brofcLst); //점
//	jsonComboForm("sysim", "CHOICE", null,"cp01SearchForm", sysim);
	ajaxComboForm("sysim", "HS103",null, "CHOICE","cp01SearchForm");
	var choiceList = [{code:"reqDeptNm",codeName:"의뢰부서"}, {code:"reqUserNm",codeName:"의뢰자"}];
	jsonComboForm("choice", "CHOICE", null, "cp01SearchForm", choiceList);
}

function initGrid(brofcLst){
	var columnLayout = [
	                    { dataField : "complainIdx",   headerText : "컴플레인IDX", visible : false } ,
	                    { dataField : "wiz",         headerText : "구분"},
	                    { dataField : "complainOcrDt",    headerText : "검출일",dataType : "date", formatString : "yyyy-mm-dd"} ,
	                    { dataField : "brofc",         headerText : "해당점", width : 120,
		                      labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(brofcLst, value);
			                      }
	                    },
	                    { dataField : "brandNm",       headerText : "브랜드명", style : "tbLft", width : 200} ,
	                    { dataField : "claimDiv",      headerText : "클레임 사항", style : "tbLft"},
	                    { dataField : "forText",    headerText : "이물질종류", visible : true} ,
	                    { dataField : "sysim",    headerText : "검출단계",
		                      labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		                    	  if(value=='11792'){
		                    		  return '검수단계'
		                    	  }else if(value=='11793'){
		                    		  return '전처리공정';
		                    	  }else if(value=='11794'){
		                    		  return '조리공정';
		                    	  }else if(value=='11795'){
		                    		  return '배식공정';
		                    	  }else if(value=='11796'){
		                    		  return '제공후';
		                    	  }else if(value=='29681'){
		                    		  return '구입후';
		                    	  }else if(value=='11632'){
		                    		  return '이물질 발생단계';
		                    	  }else{
		                    		  return value;
		                    	  }

			                  }
	                    },
	                    { dataField : "prdlstNm",      headerText : "제품명", style : "tbLft", width : 200},
	                    { dataField : "supplNm",    headerText : "협력사명"} ,
	                    { dataField : "reqDeptNm",     headerText : "의뢰부서", style : "tbLft", width : 200} ,
	                    { dataField : "reqDeptCd",     headerText : "의뢰부서", visible : false} ,
	                    { dataField : "reqUserId",     headerText : "의뢰자ID_사번", visible : false } ,
	                    { dataField : "brandMstCd",    headerText : "브랜드마스터코드", visible : false} ,
	                    { dataField : "complainDt",    headerText : "접수일자", width : 120} ,//컴플레인일자
	                    { dataField : "reqUserNm",     headerText : "접수자", width : 120},
	                    { dataField : "bizplcNm",    headerText : "사업장", width : 200, visible : false} ,
	                    { dataField : "createDate",    headerText : "등록일",dataType : "date", formatString : "yyyy-mm-dd"} ,
	                    { dataField : "utItemCd",    headerText : "단품코드", visible : false} ,
	                    { dataField : "utItemNm",    headerText : "단품명", visible : false} ,
	                    { dataField : "supplCd",    headerText : "협력사코드", visible : false}
	                    /*{ dataField : "content",       headerText : "컴플레인내용"} ,
	                    { dataField : "fileId",        headerText : "첨부파일ID"} ,
	                    { dataField : "alertId",       headerText : "알림ID"} ,
	                    { dataField : "createId",      headerText : "생성자ID", visible : false }
	                    { dataField : "updateId",      headerText : "수정자ID"} ,
	                    { dataField : "updateDate",    headerText : "수정일"} ,  */
	                   ];
	AUIGrid.create("#grid_wrap", columnLayout, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "multipleCells",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호",
		height:gridHeight("grid_wrap")
    });

	AUIGrid.bind("#grid_wrap", "cellDoubleClick", function( event ) {
		var item = event.item;
		item.viewMode = 'view';
		fnViewPage('cp/cp0101I.hdwp', 'contents', event.item);
	});

}

function initEvent(){
	//조회
    $('#cp01Btn01').click(function() {
    	var dChk = $("#brofc, #cp01SearchForm").prop("disabled");
		if(dChk)
			$("#brofc, #cp01SearchForm").prop("disabled", false);
    	fn_search_grid("cp/selectListComplain.hdwp","cp01SearchForm", "#grid_wrap");
    	if(dChk)
			$("#brofc, #cp01SearchForm").prop("disabled", dChk);
    });
  	//등록
    $('#cp01Btn02').click(function() {
    	fnViewPage('cp/cp0101I.hdwp', 'contents', null);
    });

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_wrap", "exportURL", "export.hdwp");
		AUIGrid.exportToXlsx("#grid_wrap", false, {});
	});
}



</script>
<div id="subWrap">
<article id="authArtice" class="subConStit">
	<h6>클레임 조회</h6>
	<div class="tbBtnBox">
		<button id="cp01Btn01" class="tbBtn auth">조회</button>
		<button id="cp01Btn02" class="tbBtn auth">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
	</div>
</article>

<form id="cp01SearchForm">
	<input type="hidden" id="viewRole" name="viewRole"/>
	<table class="tb02 mgT5 mgB5">
		<tr>
			<th class="wd12p">해당점</th>
			<td>
				<select id="brofc" name="brofc" class="wd100p">
				</select>
			</td>
			<th class="wd12p">접수일자</th>
			<td>
				<div class="dateBox dateBox1"><input type="text" id="complainDtStr" name="complainDtStr" /></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox dateBox2"><input type="text" id="complainDtEnd" name="complainDtEnd" /></div>
			</td>
			<th class="wd8p">선택</th>
			<td colspan="5">
				<select id="choice" name="choice" class="wd30p">
				</select>
				<input type="text" id="choiceTx" name="choiceTx" class="wd60p"/>
			</td>
		</tr>
		<tr>
				<th class="wd8p">브랜드명</th>
				<td><input type="text" id="brandNm" name="brandNm" class="wd100p anAble" />
				</td>
				<th class="wd8p">제품명</th>
				<td colspan=3><input type="text" id="prdlstNm" name="prdlstNm" class="wd50p anAble" />
				</td>
				<td></td>
		</tr>
		<tr>
			<th>Claim 사항</th>
			<td colspan="6">
				<div id="P14002">
				</div>
			</td>
		</tr>
		<tr>
			<th class="wd12p">검출일</th>
			<td colspan=5>
				<div class="dateBox dateBox1"><input type="text" id="wizDtStr" name="wizDtStr" /></div>
			     <span class="mgL5 mgR5"> ~ </span>
			     <div class="dateBox dateBox2"><input type="text" id="wizDtEnd" name="wizDtEnd" /></div>
			</td>
		<!-- <th class="wd8p">이물질</th>
				<td><input type="text" id="comCdNm" name="comCdNm" class="wd100p anAble" />
			</td> -->
		</tr>
		<tr>
			<th class="wd8p">단품명</th>
				<td><input type="text" id="utItemNm" name="utItemNm" class="wd100p anAble" />
			</td>
			<th class="wd8p">협력사명</th>
				<td><input type="text" id="supplNm" name="supplNm" class="wd100p anAble" />
			</td>
			<th class="wd8p">검출단계</th>
				<td><select id="sysim" name="sysim" class="wd100p">
				</select>
			</td>
		<tr>

		</tr>

	</table>
</form>

<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
<div id="grid_wrap" class="gridResize sub_blue_01 w100p"></div>
</div>