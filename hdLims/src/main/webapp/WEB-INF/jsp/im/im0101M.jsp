<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>

<script type="text/javascript">

//칼럼 레이아웃 작성
$(document).ready(function() {
	//checkBox(); //필요없는듯 신상훈
	fnDatePickerImg("datepicker1");
	fnDatePickerImg("datepicker2");
	fnDatePickerImg("datepicker3");
	$('#datepicker1').val(fnGetToday(1,0));
	$('#datepicker2').val(fnGetToday(0,0));
	$('#datepicker3').val(fnGetToday(0,0));
	initGrid();
	initGrid02();
	initGrid03();
	initGrid04();
	initGrid05();
    btnEvent();
    $('#im01BtnSearch').click();

    initFileUpload();

 	initFile();
 	$('#saveForm').find('#delImg').hide();
});

function initFile(){
	var fileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
	fileOptions.multiple = false;
	fileOptions.maxFileCount = 1;
	fileOptions.allowedTypes = "jpg,png,gif";
	FileObj  = $("#fileuploader").uploadFile(fileOptions);
}

function initFileUpload () {
	$('#saveForm').find('#fileuploader').change(function(evt){
		FileObj.startUpload();
		delay = setTimeout(fnImgFileView,1000);
	});
}

function fnImgFileView() {

	var data = $("#saveForm").serializeFormJSON();
	data._$uid = '';
	fileId = saveForm.fileId.value;
	var fileSeq = fnAjaxAction("im/fileSeqSelect.lims",{fileId:fileId});
	fn_form_bind("SearchForm", fileSeq);
	data.fileSeq = SearchForm.fileSeq.value;
	var str = $.param(data);

	$('#saveForm').find('#imgView').attr('src', 'imgView.lims?'+ str);
}

function fnImgFileView2() {

	var data = $("#saveForm").serializeFormJSON();
	fileId = saveForm.fileId.value;
	//alert("xxxxxxxxxxxx"+fileId);
	if(fileId !=''){
		var fileSeq = fnAjaxActionImg("im/fileSeqSelect.lims",{fileId:fileId});
		if(fileSeq  == null){
			//alert("nullddfdfdfd");

			$('#saveForm').find('#imgView').attr('src', '../img/no_img.gif');
		}else{
			//alert("fileSeq:"+fileSeq);
			fn_form_bind("SearchForm2", fileSeq);

			data.fileSeq = SearchForm2.fileSeq.value;
			var str = $.param(data);
			$('#saveForm').find('#imgView').attr('src', 'imgView.lims?'+ str);
		}
	}else{
		$('#saveForm').find('#imgView').attr('src', '../img/no_img.gif');
	}

}



function fnAjaxActionImg(url, data, type) {
	var ret = null;
	$.ajax({
		url : url,
		dataType : 'json',
		type : type,
		async : false,
		processData : true,
		data : data,
		contentType : "application/json; charset=UTF-8",
		success : function(json) {
			fnSessionCheck(json);
			ret = json;
		},
		error : function(xhr, stat, err) {
			ret = null;
	    	 //alert("error");
	    	 //console.log(err);
	    }
	});
	return ret;
}

function initGrid(){
	var columnLayout = [
					{ dataField : "intmMngNo", headerText : "장비관리번호", width : 100},
	            	{ dataField : "intmNm", headerText : "장비명", width : 200 },
	            	{ dataField : "intmBuyDt", headerText : "장비구입일자", width : 100 },
	            	{ dataField : "seInstYn", headerText : "구분_시험검사장비",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "seKolasYn", headerText : "구분_KOLAS장비",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "seEtcYn", headerText : "구분_기타",visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "intmIdx", headerText : "intmIdx",visible : false},
	            	{ dataField : "prvdEntpNm", headerText : "공급업체명", width : 140 },
	            	{ dataField : "prvdEntpTel", headerText : "기기일련번호", width : 140 },
	            	{ dataField : "buyPrice", headerText : "구입가격" , dataType : "numeric"},
	            	{ dataField : "realm", headerText : "분야용도"},
	            	{ dataField : "mngChrgId", headerText : "관리담당자"},
	            	{ dataField : "pofrYn", headerText : "교정대상", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "datepicker3", headerText : "최근교정일"},
	            	{ dataField : "datepicker4", headerText : "차기교정일"},
	            	{ dataField : "useYn", headerText : "사용여부", width : 140,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "testUseYn", headerText : "실험결과사용여부", width : 140,visible : false,
	            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
	            			if(value == "Y") {
	            				return "YES";
	            			} else if(value == "N") {
	            				return "NO";
	            			}
	            			return value;
	            		}
	            	},
	            	{ dataField : "chngId", headerText : "등록자"},
	            	{ dataField : "chngDate", headerText : "등록일",
	            		visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {

    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
		var intmIdx = saveForm.intmIdx.value;
		fn_search_grid_data("im/repaSelect.lims", "#grid_wrap03",{intmIdx:intmIdx}); //수선목록
		fn_search_grid_data("im/pofrSelect.lims", "#grid_wrap02",{intmIdx:intmIdx}); //교정목록
		fn_search_grid_data("im/chckSelect.lims", "#grid_wrap04",{intmIdx:intmIdx}); //중간점검
		delay = setTimeout(fnImgFileView2,1000);
		if(saveForm.fileId.value == ''){
			$('#saveForm').find('#delImg').hide();
			$('#saveForm').find('#fileuploader').show();
		}else if(saveForm.fileId.value != ''){
			$('#saveForm').find('#delImg').show();
			$('#saveForm').find('#fileuploader').hide();
		}

    });


  //엔터조회 이벤트
	fn_Enter_Search("SearchForm", "im01BtnSearch");


}

function initGrid02(){
	var columnLayout = [
					{ dataField : "datepicker3", headerText : "교정일자", width : 140},
	            	{ dataField : "datepicker4", headerText : "차기교정일자", width : 140 },
	            	{ dataField : "pofrInst", headerText : "교정기관"},
	            	{ dataField : "chngId", headerText : "등록자", width : 140 },
	            	{ dataField : "chngDate", headerText : "등록일", width : 140 ,
	            		visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
	//	height:gridHeight("grid_wrap02"),
		height:"20px",
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
function initGrid03(){
	var columnLayout = [
					{ dataField : "datepicker3", headerText : "수선일자", width : 140},
	            	{ dataField : "repaInst", headerText : "수선업체", width : 140 },
	            	{ dataField : "repaInstTel", headerText : "수선비용", width : 140 },
	            	{ dataField : "repaEtc", headerText : "수선내용"},
	            	{ dataField : "chngId", headerText : "등록자", width : 140 },
	            	{ dataField : "chngDate", headerText : "등록일", width : 140 ,
	            		visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap03"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
function initGrid04(){
	var columnLayout = [
						{ dataField : "chckSeq", headerText : "번호", width : 140,visible : false},
		            	{ dataField : "datepicker3", headerText : "점검일자", width : 140 },
		            	{ dataField : "datepicker4", headerText : "예정일자", width : 140 },
		            	{ dataField : "skilId", headerText : "기술책임자", width : 140,visible : false},
		            	{ dataField : "userNm", headerText : "기술책임자", width : 140 },
		            	{ dataField : "skilCnfmDate", headerText : "확인일", width : 140 },
		            	{ dataField : "state", headerText : "진행상태",
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "L33001") {
		            				return "요청";
		            			} else if(value == "L33002") {
		            				return "확인";
		            			}
		            			return value;
		            		}},
		            	{ dataField : "chngId", headerText : "등록자"},
		            	{ dataField : "chngDate", headerText : "등록일",
		            		visible : false}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap04", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap04"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap04", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
		var chckSeq = saveForm.chckSeq.value;
		fn_search_grid_data("im/chckRstSelect.lims", "#grid_wrap05",{chckSeq:chckSeq}); //중간점검결과
    });
}
function initGrid05(){
	var chckJdg = [{"code":"L11001", "codeName":"적합"}
	,{"code":"L11002", "codeName":"부적합"}]
	var columnLayout = [
					{ dataField : "rst1Se", headerText : "구분1", width : 140},
	            	{ dataField : "rst2Se", headerText : "구분2", width : 140 },
	            	{ dataField : "chckItem", headerText : "점검항목", width : 140 },
	            	{ dataField : "chckMth", headerText : "점검방법"},
	            	{ dataField : "chckSpec", headerText : "판단기준", width : 140 },
	            	{ dataField : "chckRst", headerText : "결과", width : 140 },
	            	{ dataField : "chckJdg", headerText : "적/부",
	        			labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	        				var retStr = "";
	        				for(var i in chckJdg) {
	        					if(chckJdg[i]["code"] == value) {
	        						retStr = chckJdg[i]["codeName"];
	        						break;
	        					}
	        				}
	        				return retStr == "" ? value : retStr;},

		            	editRenderer : {
		        			type : "DropDownListRenderer",
		        			showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
		        			list : chckJdg,
		        			keyField : "code", // key 에 해당되는 필드명
		        			valueField : "codeName" // value 에 해당되는 필드명
		        		}
		        	},
	            	{ dataField : "intmIdx", headerText : "장비seq",visible : false},
	            	{ dataField : "chckSeq", headerText : "점검seq",visible : false},
	            	{ dataField : "rstSeq", headerText : "결과seq",visible : false}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap05", columnLayout, {
		selectionMode : "multipleCells",
	//	height:gridHeight("grid_wrap05"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
function btnEvent(){
    //검색
    $('#im01BtnSearch').click(function() {

    	fn_search_grid("im/intmSelect.lims","SearchForm", "#grid_wrap");
    });

    //추가
    $('#im01BtnNew').click(function() {
    	var data = $("#saveForm").serializeFormJSON();
    	var str = $.param(data);
    	$('#saveForm').find('#imgView').attr('src', 'imgView.lims?'+ str);
    	$('#saveForm').find('#fileCount').empty();
    	FileObj.reset();
    	$('#saveForm')[0].reset();
    	saveForm.intmIdx.value = '';
    	$('#SearchForm')[0].reset();
    	$('#datepicker1').val('1980-01-01');
    	$('#datepicker2').val(fnGetToday(0,0));
    	$('#datepicker3').val(fnGetToday(0,0));
    	AUIGrid.setGridData("#grid_wrap02",[]);
    	AUIGrid.setGridData("#grid_wrap03",[]);
    	AUIGrid.setGridData("#grid_wrap04",[]);
    	AUIGrid.setGridData("#grid_wrap05",[]);

    	$('#saveForm').find('#delImg').hide();
		$('#saveForm').find('#fileuploader').show();

    });
    //이미지삭제
    $('#delImg').click(function() {
    	var data = $("#saveForm").serializeFormJSON();
    	var str = $.param(data);
    	$('#saveForm').find('#imgView').attr('src', 'imgView.lims?'+ str);
    	$('#saveForm').find('#fileCount').empty();
    	$('#saveForm').find('#fileId').val('');
    	FileObj.reset();
    	$('#saveForm').find('#delImg').hide();
		$('#saveForm').find('#fileuploader').show();
    });
    //저장
    $('#im01BtnSave').click(function() {
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var saveType = fnAjaxAction2("im/intmSave.lims", JSON.stringify(data), 'POST');

        	if(saveType > 0){
        		alert('저장이 완료되었습니다.다시 조회하여야 반영됩니다.');
    	}
        //	 $('#im01BtnNew').click();
        SearchForm.fileSeq.value = '';
        	// $('#im01BtnSearch').click();
    	}
    });
  //구분 체크박스
    $('#seInstYn').click(function(){
    	if($(this).prop('checked')){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
    });
    $('#seKolasYn').click(function(){
    	if($(this).prop('checked')){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
    });
    $('#seEtcYn').click(function(){
    	if($(this).prop('checked')){
    		$(this).val('Y');
    	}else{
    		$(this).val('N');
    	}
    });

    $("#im01MBtnExcel").click(function(){
    	AUIGrid.setProperty("#grid_wrap", "exportURL", "export.lims");
    	AUIGrid.exportToXlsx("#grid_wrap", false, {});
    });
}
function checkBox(){
	if($('#intmBuyDtCk').prop('checked')){
		$('#intmBuyDtCk').val('Y');
	}
	if ($('#seInstYnChk').prop('checked')){
		$('#seInstYnChk').val('Y');
	}
}

</script>
<div id="im01Div">
	<article class="subConStit">

	<h6>장비목록</h6>

	<div class="tbBtnBox">
		<button id="im01BtnSearch" class="tbBtn">조회</button>
		<button type="button" id="im01MBtnExcel" class="tbBtn">엑셀</button>
	</div>

	</article>
	<form id="SearchForm2">
	<input type="hidden" id="fileSeq" name="fileSeq"/>
	</form>
	<form id="SearchForm" name="SearchForm">
		<input type="hidden" id="fileSeq" name="fileSeq"/>
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd11p">장비관리번호</th>
	    <td>
	    	<input type="text" id="intmMngNo" name="intmMngNo" class="wd100p"/>

	    </td>
	     <th class="wd11p">장비명</th>
	    <td>
	    	<input type="text" id="intmNm" name="intmNm" class="wd100p"/>
	    </td>
	    <th class="wd10p">사용여부</th>
	  	<td>
	  		<input type="radio" id="useA" name="useYn" value="A"> 전체
		 	<input type="radio" id="useY" name="useYn" value="Y"checked> 사용
			<input type="radio" id="useN" name="useYn" value="N"> 폐기
	  	</td>
	  	</tr>
	  	<tr>
	    <th>공급업체명</th>
	    <td>
	    	<input type="text" id="prvdEntpNm" name="prvdEntpNm" class="wd100p"/>
	    </td>
	    <th>장비구입일자</th>
	    <td>
	    	<input type="checkbox" id="intmBuyDtCk" name="intmBuyDtCk"/>
	    	<div class="dateBox dateBox1"><input type="text" id="datepicker1" name="datepicker1"/></div>
	     	<span class="mgL5 mgR5"> ~ </span>
	     	<div class="dateBox dateBox2"><input type="text" id="datepicker2" name="datepicker2"/></div>
	    </td>
	    <th>교정대상</th>
	  	<td>
	  		<input type="radio" id="pofrA" name="pofrYn" value="A"checked> 전체
		 	<input type="radio" id="pofrY" name="pofrYn" value="Y"> Yes
			<input type="radio" id="pofrN" name="pofrYn" value="N"> No
	  	</td>
	  	</tr>
	  	<tr>
	    <th>분야용도</th>
	    <td colspan="3">
	    	<input type="text" id="realm" name="realm" class="wd50p"/>
	    </td>
	    <th>관리담당자</th>
	    <td>
	    	<input type="text" id="mngChrgId" name="mngChrgId" class="wd100p"/>
	    </td>

	    </tr>
	    <tr>
	    	    <th>장비구분</th>
	  	<td>
	  		<input type="checkbox" id="seInstYnChk" name="seInstYnChk" /> 시험검사
		 	<input type="checkbox" id="seKolasYnChk" name="seKolasYnChk" /> KOLAS
			<input type="checkbox" id="seEtcYnChk" name="seEtcYnChk" /> 기타
	  	</td>
	  	<th>기기일련번호</th>
	    <td colspan="3">
	    	<input type="text" id="prvdEntpTel" name="prvdEntpTel" class="wd50p"/>
	    </td>
	    </tr>
	</table>
	</form>

	<div id="grid_wrap" class="gridResize "></div>

	<div class="sub_blue_01 " id="detailDiv">

		<article class="subConStit">
		<h6>장비 상세정보</h6>
		<div class="tbBtnBox">
			<button id="im01BtnNew" class="tbBtn">추가</button>
			<button type="submit" id="im01BtnSave" class="tbBtn">저장</button>

		</div>
		</article>

		<form id="saveForm">
		<input type="text" id="fileId" name="fileId" class="wd0p"style="display:none">
		<input type="hidden" id="intmFileId" name="intmFileId">
		<input type="hidden" id="fileSe" name="fileSe" value="IM01">
		<input type="hidden" id="intmIdx" name="intmIdx"/>
		<input type="hidden" id="chckSeq" name="chckSeq" />
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />

		<article class="wd20p fL">
	   <img id="imgView"  width="95%" height="280px"/>
       <div id="fileManageDiv">
					<div id="fileuploader">파일추가</div>
		</div>
		<div class="btnDiv mgT5">
		    		<button type="button" class="tbBtn" id="delImg">이미지삭제</button>
		</div>
        </article>

        <table class="tb02 mgB20 wd78p">
		<tr>
	    <th class="wd14p">장비관리번호</th>
	    <td>
	    	<input type="text" id="intmMngNo" name="intmMngNo" class="wd100p"/>
	    </td>
	    <th class="wd12p">장비명</th>
	    <td>
	    	<input type="text" id="intmNm" name="intmNm" class="wd100p"/>
	    </td>
	    <th class="wd14p">장비구입일자</th>
	    <td>
	    	<div class="dateBox dateBox3"><input type="text" id="intmBuyDt" name="intmBuyDt"/></div>
	    </td>

	    </tr>

	    <tr>
	    <th>구분</th>
	    <td>
	    	<input type="checkbox" id="seInstYn" name="seInstYn" value="Y">시험검사 장비<br>
	    	<input type="checkbox" id="seKolasYn" name="seKolasYn" value="Y">KOLAS 장비<br>
	    	<input type="checkbox" id="seEtcYn" name="seEtcYn" value="Y">기타
	    </td>
	    <th>교정대상</th>
	    <td>
	    	<input type="radio" id="pofrY" name="pofrYn" value="Y"> Yes
			<input type="radio" id="pofrN" name="pofrYn" value="N" checked> No
	    </td>
	    <th>사용여부</th>
	    <td>
	    	<input type="radio" id="useY" name="useYn" value="Y" checked> 사용
			<input type="radio" id="useN" name="useYn" value="N"> 폐기
	    </td>
	    </tr>
	    <tr>
	    <th>공급업체명</th>
	    <td>
	    	<input type="text" id="prvdEntpNm" name="prvdEntpNm" class="wd100p"/>
	    </td>
	    <th>기기일련번호</th>
	    <td>
	    	<input type="text" id="prvdEntpTel" name="prvdEntpTel" class="wd100p"/>
	    </td>
	    <th>구입가격</th>
	    <td>
	    	<input type="text" id="buyPrice" name="buyPrice" class="wd100p"/>
	    </td>
	    </tr>
	     <tr>
	    <th>분야용도</th>
	    <td>
	    	<input type="text" id="realm" name="realm" class="wd100p"/>
	    </td>
	    <th>관리담당자</th>
	    <td>
	    	<input type="text" id="mngChrgId" name="mngChrgId" class="wd100p"/>
	    </td>
	    <th>실험결과<br>사용여부</th>
	    <td>
	    	<input type="radio" id="testUseYn" name="testUseYn" value="Y" checked> 사용
			<input type="radio" id="testUseYn" name="testUseYn" value="N"> 폐기
	    </td>
	    </tr>
	    <tr>
	    <th>비고</th>
	    <td colspan="5">
	    	<textarea id="etc" name="etc"></textarea>
	    </td>
	    </tr>

		</table>
		</form>
		<br>
	</div>
		<article class="subConStit">
		<h6>장비 교정 목록</h6>
		</article>
		<div id="grid_wrap02" class="gridResize "></div>
		<article class="subConStit">
		<h6>장비 수선 목록</h6>
		</article>
		<div id="grid_wrap03" class="gridResize "></div>
		<article class="subConStit">
		<h6>장비 중간점검</h6>
		</article>
		<div id="grid_wrap04" class="gridResize "></div>
		<article class="subConStit">
		<h6>장비 중간점검결과</h6>
		</article>
		<div id="grid_wrap05" class="gridResize "></div>
</div>


</BODY>
</HTML>