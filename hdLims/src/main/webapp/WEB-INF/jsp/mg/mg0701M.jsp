<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {
	initGrid02();
	initGrid03();
	initGrid04();
	initGrid05();
    btnEvent();
    $('#btnSearch').click();
});

// 그리드 초기세팅
function initGrid02(){
	var columnLayout = [
						{ dataField : "rsfc", headerText : "직무명"},
		            	{ dataField : "testRealm", headerText : "시험검사분야", width : 160 },
		            	{ dataField : "termTx", headerText : "근무기간", width : 100},
		            	{ dataField : "needLrn", headerText : "필요지식" , visible : false},
		            	{ dataField : "sumry", headerText : "직무개요" , visible : false},
		            	{ dataField : "tkawyState", headerText : "진행상태", width : 80 ,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "P04001") {
		            				return "승인";
		            			} else if(value == "P04002") {
		            				return "반려";
		            			} else if(value == "P04003") {
		            				return "대결";
		            			} else if(value == "P04004") {
		            				return "대기";
		            			}
		            			return value;
		            		}
		            	},
		            	{ dataField : "chngId", headerText : "등록자", width : 140 },
		            	{ dataField : "chngDate", headerText : "등록일", width : 140},
		            	{ dataField : "userCd", headerText : "사용자코드", width : 140 , visible : false},
		            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 , visible : false}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap02"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

		var data = $("#saveForm").serializeFormJSON();
	  	fn_search_grid_data("/mg/apprGmSelect.lims", "#grid_wrap03", data); //결재라인 조회

	  	apprId = saveForm.apprId.value;
	    createId = saveForm.createId.value;
	    substId = searchForm.substId.value;
	    if(searchForm.outYn.value == 'N'){ //대리결재자가 아닐경우의 결재목록
		    var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:createId});
		    saveForm.apprSeq.value = data2.apprSeq;
		    saveForm.apprNo.value = data2.apprNo;
		    saveForm.prosState.value = data2.prosState;
	    }else if (searchForm.outYn.value == 'Y'){ //대리결재자일경우의 결재목록
	    	 var data2 = fnAjaxAction("mg/apprGmSelectSeq.lims", {apprId:apprId,createId:substId});
	    	 saveForm.apprSeq.value = data2.apprSeq;
		    saveForm.apprNo.value = data2.apprNo;
		    saveForm.prosState.value = data2.prosState;
    	};

		userCd = saveForm.userCd.value;
		rsfcSeq = saveForm.rsfcSeq.value;
	  	var data = fnAjaxAction("mg/mgLabUserRsfcDtlSelect.lims", {userCd:userCd,rsfcSeq:rsfcSeq});
		fn_form_bind("saveForm2", data);

		fn_search_grid_data("/mg/userRsfcDtlSelectList.lims", "#grid_wrap04", data); //직무내역
		fn_search_grid_data("/mg/userFileAddList.lims", "#grid_wrap05", data); //첨부파일
    });
}

function initGrid03(){
	var apprName = fnAjaxAction("mg/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "기술책임자") {
		            				return "기술책임자/시험·검사책임자";
		            			} else if(value == "품질책임자") {
		            				return "품질책임자/품질보증책임자";
		            			}
		            			return value;
		            		}
						},
		            	{ dataField : "apprUserId", headerText : "승인자명",
							labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
								var retStr = "";
								for(var i in apprName) {
									if(apprName[i]["code"] == value) {
										retStr = apprName[i]["codeName"];
										break;
									}
								}
								return retStr == "" ? value : retStr;
						},
						editRenderer : {
							type : "DropDownListRenderer",
							showEditorBtnOver : true, // 마우스 오버 시 에디터버턴 보이기
							list : apprName,
							keyField : "code", // key 에 해당되는 필드명
							valueField : "codeName" // value 에 해당되는 필드명
						}, editable: false},
		            	{ dataField : "substId", headerText : "대결자명", editable: false},
		            	{ dataField : "rtnReas", headerText : "코멘트"},
		            	{ dataField : "prosState", headerText : "진행상태", editable: false,
		            		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
		            			if(value == "P04001") {
		            				return "승인";
		            			} else if(value == "P04002") {
		            				return "반려";
		            			} else if(value == "P04003") {
		            				return "대결";
		            			} else if(value == "P04004") {
		            				return "대기";
		            			}
		            			return value;
		            		}}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap03", columnLayout, {
		selectionMode : "multipleCells",
		editable : true,
		triggerSelectionChangeOnCell:true,
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호",
		height:106
    });
}
function initGrid04(){
	var columnLayout = [
						{ dataField : "rgst1No", headerText : "ISO/IEC 17025 요건번호", width : 160},
		            	{ dataField : "rqst2No", headerText : "ISO/IEC 17020 요건번호", width : 160 },
		            	{ dataField : "content", headerText : "직무내용"},
		            	{ dataField : "lstApprNm", headerText : "최종결재권자", width : 80 },
		            	{ dataField : "rsfcDoc", headerText : "직무수행 관련문서", width : 140 },
		            	{ dataField : "rsfcCd", headerText : "직무코드게시판", width : 140 , visible : false},
		            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 , visible : false}
		//            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 , visible : false}
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap04", columnLayout, {
		selectionMode : "multipleCells",

		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
}
function initGrid05(){
	var columnLayout05 = [
					{ dataField : "docSeq", headerText : "번호", width : 140, visible : false},
	            	{ dataField : "fileId", headerText : "첨부파일",
                    	renderer : {
	              			type : "IconRenderer",
	              			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
	              			iconHeight : 16,
	              			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
	              				"default" : "../../../img/add_file.png" // default
	              			},
	              			onclick : function(rowIndex, columnIndex, value, item) {
	              				filePop();
	              				//alert("( " + rowIndex + ", " + columnIndex + " ) " + '${sc01VO.saveType}' + " 이미지 클릭");
	              				//addImgFile(rowIndex, columnIndex, item);
	              			}
                    	},
            			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
                			if(value != "") {
                				return "";
                			}
                			return value;
                		}
	            	}
	            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID01 = AUIGrid.create("#grid_wrap05", columnLayout05, {
		selectionMode : "multipleCells",
		editable : true,
		softRemovePolicy : "exceptNew",
		softRemoveRowMode : false,
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap05", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);
    });

}
function btnEvent(){
    //조회
    $('#btnSearch').click(function() {

    	var data = $("#searchForm").serializeFormJSON();
    	var outYn = fnAjaxAction2("mg/userOutYnSelect.lims",JSON.stringify(data),'POST'); //부재여부 조회
    	   	searchForm.outYn.value = outYn.outYn;
        	searchForm.substId.value = outYn.userId;

    	var data = $("#searchForm").serializeFormJSON();
//    	if(searchForm.outYn.value == 'N'){//결재자가 부재가 아닐경우
    		fn_search_grid_data("/mg/mgRscrRsfcSelectAppr.lims", "#grid_wrap02", data);
//    	}else if (searchForm.outYn.value == 'Y'){ //결재자가 부재일 경우
//    		fn_search_grid_data("/mg/mgRscrRsfcSelectApprOutY.lims", "#grid_wrap02", data);
//    	};
    });

	 //승인
   $('#btnApprSave').click(function() {
   	if(!confirm("승인하시겠습니까?"))
			return;
   	var data = $("#saveForm").serializeFormJSON();
			//alert(JSON.stringify(data));
		if(searchForm.outYn.value == 'N'){	//대결 아닐경우
   		var saveType = fnAjaxAction2("mg/mgRsfcApprUpdate.lims",JSON.stringify(data),'POST');
		}else if (searchForm.outYn.value == 'Y'){ //대결일 경우
			var saveType = fnAjaxAction2("mg/mgRsfcApprUpdateOutY.lims",JSON.stringify(data),'POST');
		};
   	if(saveType != 0){
   		alert('승인 되었습니다.');
		}
   	 var data = fnAjaxAction("mg/selectMaxSeq.lims", {apprId:apprId}); //마지막결재인지 확인하기 위해서
	    saveForm.maxApprSeq.value = data.apprSeq;
	    if(saveForm.maxApprSeq.value == saveForm.apprSeq.value){
	    	var data = $("#saveForm").serializeFormJSON();
	    	var saveType = fnAjaxAction2("mg/mgRsfcApprCplUpdate.lims",JSON.stringify(data),'POST'); // 마지막결재인경우 상태값 완료로.
	    };
	   $('#mg01BtnSearch').click();
   		//AUIGrid.setGridData("#grid_wrap02",[]);
   		AUIGrid.setGridData("#grid_wrap03",[]);
   		AUIGrid.setGridData("#grid_wrap04",[]);
   		AUIGrid.setGridData("#grid_wrap05",[]);
   		$('#saveForm')[0].reset();
   });

   //반려
   $('#btnApprBack').click(function() {
   	if(!confirm("반려하시겠습니까?"))
			return;
   	if(saveForm.apprSeq.value =='1'){ //1차결재자의 반려처리
   		var data = $("#saveForm").serializeFormJSON();
   		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
   		   	if(editedRowItems03.length > 0) {
   		 		data.updateGridData03 = editedRowItems03;
   		   	}
   		   	var saveType = fnAjaxAction2("mg/mgRsfcApprBack.lims",JSON.stringify(data),'POST');
   	    	if(saveType != 0){
   	    		alert('반려가 완료되었습니다.');
   			}

   	}else if(saveForm.apprSeq.value =='2'){ //2차결재자의 반려처리

   		var data = $("#saveForm").serializeFormJSON();
   		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
   		   	if(editedRowItems03.length > 0) {
   		 		data.updateGridData03 = editedRowItems03;
   		   	}
   		   	var saveType = fnAjaxAction2("mg/mgRsfcApprBack2.lims",JSON.stringify(data),'POST');
   	    	if(saveType != 0){
   	    		alert('반려가 완료되었습니다.');
   			}

   	}else if(saveForm.apprSeq.value =='3'){ //3차결재자의 반려처리
   		var data = $("#saveForm").serializeFormJSON();
   		var editedRowItems03 = AUIGrid.getEditedRowItems("#grid_wrap03");
   		   	if(editedRowItems03.length > 0) {
   		 		data.updateGridData03 = editedRowItems03;
   		   	}
   		   	var saveType = fnAjaxAction2("mg/mgRsfcApprBack2.lims",JSON.stringify(data),'POST');
   	    	if(saveType != 0){
   	    		alert('반려가 완료되었습니다.');
   			}
   	}
   	$('#mg01BtnSearch').click();
//   	AUIGrid.setGridData("#grid_wrap02",[]);
    	AUIGrid.setGridData("#grid_wrap03",[]);
    	AUIGrid.setGridData("#grid_wrap04",[]);
   		AUIGrid.setGridData("#grid_wrap05",[]);
    	$('#saveForm')[0].reset();
   });

}
function filePop(){
	var filePop = new LayerPop('mg07Div', '/cm/cm0305P.lims');
	filePop.open();
}
</script>
<div id="mg07Div">

	<article class="subConStit">
		<h6>직무이력</h6>
		<div class="tbBtnBox">
		<button id="btnSearch" class="tbBtn" style="display:none">조회</button>
		</div>
		</article>
		<form id="searchForm">
		<input type="hidden" id="createId" name="createId" value="${session.userId}" />
		<input type="hidden" id="outYn" name="outYn"/>
		<input type="hidden" id="substId" name="substId"/>

		</form>
		<div id="grid_wrap02" class="gridResize "></div>

	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="btnApprSave" class="tbBtn">승인</button>
			<button id="btnApprBack" class="tbBtn">반려</button>
		</div>
		</article>
	<div id="grid_wrap03" class="gridResize"></div>

	<div class="sub_blue_01 " id="detailDiv">
		<article class="subConStit">
		<h6>직무 내역 상세</h6>

		</article>
		<form id="saveForm">
			<input type="hidden" id="createId" name="createId" value="${session.userId}" />
			<input type="hidden" id="userId" name="userId" value="${session.userId}" />
			<input type="hidden" id="userCd" name="userCd"/>
			<input type="hidden" id="rsfcSeq" name="rsfcSeq"/>
			<input type="hidden" id="apprId" name="apprId"/>
			<input type="hidden" id="apprSeq" name="apprSeq">
			<input type="hidden" id="apprNo" name="apprNo">
			<input type="hidden" id="prosState" name="prosState">
			<input type="hidden" id="maxApprSeq" name="maxApprSeq">
			<input type="hidden" id="fileId" name="fileId">
	  		<input type="hidden" id="fileSe" name="fileSe" value="MG06">
		<table class="tb02 mgT5 mgB5">

		<tr>
	    <th>직무명</th>
	    <td colspan="3">
	    	<input type="text" id="rsfc" name="rsfc" class="wd100p"/>
	    </td>
	    <th>시험검사분야</th>
	    <td>
	    	<input type="text" id="testRealm" name="testRealm" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>자격부여일자</th>
	    <td>
	    	<div class="dateBox dateBox5"><input type="text" id="cfDt" name="cfDt"/></div>
	    </td>
	    <th>인증번호</th>
	    <td>
	    	<input type="text" id="cfNo" name="cfNo" class="wd100p"/>
	    </td>
	    <th>근무기간</th>
	    <td>
	    	<input type="text" id="termTx" name="termTx" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
<!-- <th>필요지식</th>
	    <td colspan="5">
	    	<input type="text" id="needLrn" name="needLrn" class="wd100p"/>
	    </td>
	    </tr>
	    <tr>
	    <th>직무개요</th>
	    <td colspan="5">
	    	<input type="text" id="sumry" name="sumry" class="wd100p"/>
	    </td>
	    </tr> -->
		</table>
		</form>
		<article class="subConStit">
		<h6>첨부파일</h6>
		</article>
		<div id="grid_wrap05" class="gridResize "></div>
		<article class="subConStit">
		<h6>직책</h6>
		</article>
		<form id="saveForm2">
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
		                <input type="checkbox" name="rsfc1" id="rsfc1" value="Y" onClick="fn_onlyOneChk(this.form,'1');"> 정
		                <input type="checkbox" name="rsfc2" id="rsfc2" value="Y" onClick="fn_onlyOneChk(this.form,'2');"> 부
		            </td>
		            <td data-group="rsfc2">
		                <input type="checkbox" name="rsfc3" id="rsfc3" value="Y" onClick="fn_onlyOneChk(this.form,'3');"> 정
		                <input type="checkbox" name="rsfc4" id="rsfc4" value="Y" onClick="fn_onlyOneChk(this.form,'4');"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc01Cd" name="rsfc01Cd">
						<input type="text" id="rsfc01" name="rsfc01">
						<button type="button" id="btnUserSearch1" class="tbBtn">찾기</button>
						<input type="hidden" id="rsfc01Cdz" name="rsfc01Cdz">
						<input type="text" id="rsfc01z" name="rsfc01z">
						<button type="button" id="btnUserSearch1_1" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td> 기술책임자</td>
	                <td data-group="rsfc3">
	               		 <input type="checkbox" name="rsfc5" id="rsfc5" value="Y" onClick="fn_onlyOneChk(this.form,'5');"> 정
	               		 <input type="checkbox" name="rsfc6" id="rsfc6" value="Y" onClick="fn_onlyOneChk(this.form,'6');"> 부
	               	</td>
	               	<td data-group="rsfc4">
	               		 <input type="checkbox" name="rsfc7" id="rsfc7" value="Y" onClick="fn_onlyOneChk(this.form,'7');"> 정
	               		 <input type="checkbox" name="rsfc8" id="rsfc8" value="Y" onClick="fn_onlyOneChk(this.form,'8');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc02Cd" name="rsfc02Cd">
						<input type="text" id="rsfc02" name="rsfc02">
						<button type="button" id="btnUserSearch2" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td> 실무자</td>
	                <td data-group="rsfc5">
	               		 <input type="checkbox" name="rsfc9" id="rsfc9" value="Y" onClick="fn_onlyOneChk(this.form,'9');"> 정
	               		 <input type="checkbox" name="rsfc10" id="rsfc10" value="Y" onClick="fn_onlyOneChk(this.form,'10');"> 부
	               	</td>
	               	<td data-group="rsfc6">
	               		 <input type="checkbox" name="rsfc11" id="rsfc11" value="Y" onClick="fn_onlyOneChk(this.form,'11');"> 정
	               		 <input type="checkbox" name="rsfc12" id="rsfc12" value="Y" onClick="fn_onlyOneChk(this.form,'12');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc03Cd" name="rsfc03Cd">
						<input type="text" id="rsfc03" name="rsfc03">
						<button type="button" id="btnUserSearch3" class="tbBtn">찾기</button>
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
	              		  <input type="checkbox" name="rsfc13" id="rsfc13" value="Y" onClick="fn_onlyOneChk(this.form,'13');"> 정
	              		  <input type="checkbox" name="rsfc14" id="rsfc14" value="Y" onClick="fn_onlyOneChk(this.form,'14');"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc04Cd" name="rsfc04Cd">
						<input type="text" id="rsfc04" name="rsfc04">
						<button type="button" id="btnUserSearch4" class="tbBtn">찾기</button>
						<input type="hidden" id="rsfc04Cdz" name="rsfc04Cdz">
						<input type="text" id="rsfc04z" name="rsfc04z">
						<button type="button" id="btnUserSearch4_1" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td> 기술책임자</td>
	                <td colspan=2  data-group="rsfc8">
	            	  	  <input type="checkbox" name="rsfc15" id="rsfc15" value="Y" onClick="fn_onlyOneChk(this.form,'15');"> 정
	            	  	  <input type="checkbox" name="rsfc16" id="rsfc16" value="Y" onClick="fn_onlyOneChk(this.form,'16');"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc05Cd" name="rsfc05Cd">
						<input type="text" id="rsfc05" name="rsfc05">
						<button type="button" id="btnUserSearch5" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td> 실무자</td>
	                <td  colspan=2 data-group="rsfc9">
	             		   <input type="checkbox" name="rsfc17" id="rsfc17" value="Y" onClick="fn_onlyOneChk(this.form,'17');"> 정
	             		   <input type="checkbox" name="rsfc18" id="rsfc18" value="Y" onClick="fn_onlyOneChk(this.form,'18');"> 부
	                </td>
	                <td>
	                	<input type="hidden" id="rsfc06Cd" name="rsfc06Cd">
						<input type="text" id="rsfc06" name="rsfc06">
						<button type="button" id="btnUserSearch6" class="tbBtn">찾기</button>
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
		                <input type="checkbox" name="rsfc19" id="rsfc19" value="Y" onClick="fn_onlyOneChk(this.form,'19');"> 정
		                <input type="checkbox" name="rsfc20" id="rsfc20" value="Y" onClick="fn_onlyOneChk(this.form,'20');"> 부
		            </td>
		            <td data-group="rsfc11">
		                <input type="checkbox" name="rsfc21" id="rsfc21" value="Y" onClick="fn_onlyOneChk(this.form,'21');"> 정
		                <input type="checkbox" name="rsfc22" id="rsfc22" value="Y" onClick="fn_onlyOneChk(this.form,'22');"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc07Cd" name="rsfc07Cd">
						<input type="text" id="rsfc07" name="rsfc07">
						<button type="button" id="btnUserSearch7" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td>시험·검사책임자</td>
	                <td data-group="rsfc12">
	               		 <input type="checkbox" name="rsfc23" id="rsfc23" value="Y" onClick="fn_onlyOneChk(this.form,'23');"> 정
	               		 <input type="checkbox" name="rsfc24" id="rsfc24" value="Y" onClick="fn_onlyOneChk(this.form,'24');"> 부
	               	</td>
	               	<td data-group="rsfc13">
	               		 <input type="checkbox" name="rsfc25" id="rsfc25" value="Y" onClick="fn_onlyOneChk(this.form,'25');"> 정
	               		 <input type="checkbox" name="rsfc26" id="rsfc26" value="Y" onClick="fn_onlyOneChk(this.form,'26');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc08Cd" name="rsfc08Cd">
						<input type="text" id="rsfc08" name="rsfc08">
						<button type="button" id="btnUserSearch8" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td>시험·검사원</td>
	                <td data-group="rsfc14">
	               		 <input type="checkbox" name="rsfc27" id="rsfc27" value="Y" onClick="fn_onlyOneChk(this.form,'27');"> 정
	               		 <input type="checkbox" name="rsfc28" id="rsfc28" value="Y" onClick="fn_onlyOneChk(this.form,'28');"> 부
	               	</td>
	               	<td data-group="rsfc15">
	               		 <input type="checkbox" name="rsfc29" id="rsfc29" value="Y" onClick="fn_onlyOneChk(this.form,'29');"> 정
	               		 <input type="checkbox" name="rsfc30" id="rsfc30" value="Y" onClick="fn_onlyOneChk(this.form,'30');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc09Cd" name="rsfc09Cd">
						<input type="text" id="rsfc09" name="rsfc09">
						<button type="button" id="btnUserSearch9" class="tbBtn">찾기</button>
					</td>
	            </tr>
				<tr>
	                <th rowspan="3">식약처 축산물 시험·검사기관</th>
	                <td>품질보증책임자</td>
	                <td data-group="rsfc16">
		                <input type="checkbox" name="rsfc31" id="rsfc31" value="Y" onClick="fn_onlyOneChk(this.form,'31');"> 정
		                <input type="checkbox" name="rsfc32" id="rsfc32" value="Y" onClick="fn_onlyOneChk(this.form,'32');"> 부
		            </td>
		            <td data-group="rsfc17">
		                <input type="checkbox" name="rsfc33" id="rsfc33" value="Y" onClick="fn_onlyOneChk(this.form,'33');"> 정
		                <input type="checkbox" name="rsfc34" id="rsfc34" value="Y" onClick="fn_onlyOneChk(this.form,'34');"> 부
		            </td>
		            <td>
	                	<input type="hidden" id="rsfc010Cd" name="rsfc010Cd">
						<input type="text" id="rsfc010" name="rsfc010">
						<button type="button" id="btnUserSearch10" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td>시험·검사책임자</td>
	                <td data-group="rsfc18">
	               		 <input type="checkbox" name="rsfc35" id="rsfc35" value="Y" onClick="fn_onlyOneChk(this.form,'35');"> 정
	               		 <input type="checkbox" name="rsfc36" id="rsfc36" value="Y" onClick="fn_onlyOneChk(this.form,'36');"> 부
	               	</td>
	               	<td data-group="rsfc19">
	               		 <input type="checkbox" name="rsfc37" id="rsfc37" value="Y" onClick="fn_onlyOneChk(this.form,'37');"> 정
	               		 <input type="checkbox" name="rsfc38" id="rsfc38" value="Y" onClick="fn_onlyOneChk(this.form,'38');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc011Cd" name="rsfc011Cd">
						<input type="text" id="rsfc011" name="rsfc011">
						<button type="button" id="btnUserSearch11" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td>시험·검사원</td>
	                <td data-group="rsfc20">
	               		 <input type="checkbox" name="rsfc39" id="rsfc39" value="Y" onClick="fn_onlyOneChk(this.form,'39');"> 정
	               		 <input type="checkbox" name="rsfc40" id="rsfc40" value="Y" onClick="fn_onlyOneChk(this.form,'40');"> 부
	               	</td>
	               	<td data-group="rsfc21">
	               		 <input type="checkbox" name="rsfc41" id="rsfc41" value="Y" onClick="fn_onlyOneChk(this.form,'41');"> 정
	               		 <input type="checkbox" name="rsfc42" id="rsfc42" value="Y" onClick="fn_onlyOneChk(this.form,'42');"> 부
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc012Cd" name="rsfc012Cd">
						<input type="text" id="rsfc012" name="rsfc012">
						<button type="button" id="btnUserSearch12" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td colspan=2>직원</td>
	                <td data-group="rsfc22">
	               		 <input type="checkbox" name="rsfc43" id="rsfc43" value="Y" onClick="fn_onlyOneChk(this.form,'43');"> 정
	               		 <input type="checkbox" name="rsfc44" id="rsfc44" value="Y" onClick="fn_onlyOneChk(this.form,'44');"> 부
	               	</td>
	               	<td data-group="rsfc23">
	               		 <input type="checkbox" name="rsfc45" id="rsfc45" value="Y" onClick="fn_onlyOneChk(this.form,'45');"> 정
	               		 <input type="checkbox" name="rsfc46" id="rsfc46" value="Y" onClick="fn_onlyOneChk(this.form,'46');"> 부
	               	</td>
	                <td>
	                	<input type="hidden" id="rsfc013Cd" name="rsfc013Cd">
						<input type="text" id="rsfc013" name="rsfc013">
						<button type="button" id="btnUserSearch13" class="tbBtn">찾기</button>
					</td>
	            </tr>
	            <tr>
	                <td colspan=2>시험원</td>
	                <td>
	               		 <input type="checkbox" name="rsfc47" id="rsfc47" value="Y" onClick="fn_onlyOneChk(this.form,'47');">
	               	</td>
	               	<td>
	               		 <input type="checkbox" name="rsfc48" id="rsfc48" value="Y" onClick="fn_onlyOneChk(this.form,'48');">
	               	</td>
	               	<td>
	                	<input type="hidden" id="rsfc014Cd" name="rsfc014Cd">
						<input type="text" id="rsfc014" name="rsfc014">
						<button type="button" id="btnUserSearch14" class="tbBtn">찾기</button>
					</td>
	            </tr>
	        </tbody>
	    </table>
		</form>
		<article class="subConStit">
	<!-- <h6>직무내역</h6> -->
			<div class="tbBtnBox">
			<!-- <button id="btnNew" class="tbBtn">추가</button> -->
			</div>
		</article>
		<div id="grid_wrap04" class="gridResize "style="display:none"></div>
	</div>
</div>

