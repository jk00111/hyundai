<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
//칼럼 레이아웃 작성
$(document).ready(function() {


	initGrid();
	initGrid02();
	initGrid03();
	initGrid04();
	initGrid05();
    btnEvent();

	fnDatePickerImg("cfDt");
	$('#cfDt').val(fnGetToday(0,0));

    var rsfcSe = '${session.rsfcSe}';
	//L30001:직원 / L30002:기술책임자 / L30003:품질책임자/L30004:소장/L30005:퇴사자
	$('#userId').prop('readonly', true);
	$('#userNm').prop('readonly', true);

	if(rsfcSe == "L30002" || rsfcSe == "L30003" || rsfcSe == "L30004" || rsfcSe == "L30005" ){
		$('#userId').prop('readonly', false);
		$('#userNm').prop('readonly', false);
		$('#userId').val("");
		$('#userNm').val("");
	}

    $('#mg06BtnSearch').click();
    fn_onlyOneChk('rsfc1');    fn_onlyOneChk('rsfc2');    fn_onlyOneChk('rsfc3');    fn_onlyOneChk('rsfc4');    fn_onlyOneChk('rsfc5');    fn_onlyOneChk('rsfc6');
    fn_onlyOneChk('rsfc7');    fn_onlyOneChk('rsfc8');    fn_onlyOneChk('rsfc9');    fn_onlyOneChk('rsfc10');    fn_onlyOneChk('rsfc11');    fn_onlyOneChk('rsfc12');
    fn_onlyOneChk('rsfc13');    fn_onlyOneChk('rsfc14');    fn_onlyOneChk('rsfc15');    fn_onlyOneChk('rsfc16');    fn_onlyOneChk('rsfc17');    fn_onlyOneChk('rsfc18');
    fn_onlyOneChk('rsfc19');    fn_onlyOneChk('rsfc20');    fn_onlyOneChk('rsfc21');    fn_onlyOneChk('rsfc22');    fn_onlyOneChk('rsfc23');
});

// 그리드 초기세팅
function initGrid(){
	var columnLayout = [
						{ dataField : "userCd", headerText : "사용자코드", width : 140,visible : false},
						{ dataField : "code", headerText : "직책코드", width : 140,visible : false},
						{ dataField : "rsfcNm", headerText : "직책", width : 140},
		            	{ dataField : "userId", headerText : "사번", width : 140 },
		            	{ dataField : "userNm", headerText : "이름"},
		            	{ dataField : "sexMw", headerText : "성별"},
		            	{ dataField : "positionname", headerText : "직위"},
		            	{ dataField : "deptname", headerText : "부서"},
		            	{ dataField : "acad", headerText : "최종학력"},
		            	{ dataField : "major", headerText : "전공"},
		            	{ dataField : "joincDt", headerText : "입사일"},
		            	{ dataField : "brtdDt", headerText : "생년월일"},
		            	{ dataField : "today", headerText : "today",visible : false }
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap"),
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap", "selectionChange", function(event) {
    	 AUIGrid.setGridData("#grid_wrap03",[]);
         AUIGrid.setGridData("#grid_wrap05",[]);
         AUIGrid.setGridData("#grid_wrap04",[]);
      	 $('#saveForm')[0].reset();
      	 $('#saveForm2')[0].reset();
      	BtnSave.style.display = ""
    	BtnModify.style.display = "none"

    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];

		fn_form_bind("saveForm", rowInfo.item);

		var data = $("#saveForm").serializeFormJSON();

	  	fn_search_grid_data("/mg/rscrRsfcSelect.lims", "#grid_wrap02", data);
	  	setPeriod();
	  	$('#saveForm').find("#cfNo").val("");
		$('#saveForm2').find('#rsfc01Cd').val(""); $('#saveForm2').find('#rsfc06Cd').val(""); $('#saveForm2').find('#rsfc11Cd').val("");
	  	$('#saveForm2').find('#rsfc02Cd').val(""); $('#saveForm2').find('#rsfc07Cd').val(""); $('#saveForm2').find('#rsfc12Cd').val("");
	  	$('#saveForm2').find('#rsfc03Cd').val(""); $('#saveForm2').find('#rsfc08Cd').val(""); $('#saveForm2').find('#rsfc01Cdz').val("");
	  	$('#saveForm2').find('#rsfc04Cd').val(""); $('#saveForm2').find('#rsfc09Cd').val(""); $('#saveForm2').find('#rsfc04Cdz').val("");
	  	$('#saveForm2').find('#rsfc05Cd').val(""); $('#saveForm2').find('#rsfc10Cd').val("");
    });
}

function initGrid02(){
	var columnLayout = [
						{ dataField : "rsfc", headerText : "직무명"},
		            	{ dataField : "testRealm", headerText : "시험검사분야", width : 160 },
		            	{ dataField : "termTx", headerText : "근무기간", width : 100 },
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
		            			} else {
		            				return "";
		            			}
		            			return value;
		            		}
		            	},
		            	{ dataField : "chngId", headerText : "등록자", width : 140 },
		            	{ dataField : "cfDt", headerText : "자격부여일자", width : 140},
		            	{ dataField : "cfNo", headerText : "인증번호", width : 140},
		            	{ dataField : "userCd", headerText : "사용자코드", width : 140 , visible : false},
		            	{ dataField : "rsfcSeq", headerText : "직무순번", width : 140 , visible : false},
		            	{ dataField : "apprId", headerText : "결재id", width : 140, visible : false }
		            ];

	 // 실제로 #grid_wrap 에 그리드 생성
    myGridID = AUIGrid.create("#grid_wrap02", columnLayout, {
		selectionMode : "multipleCells",
		height:gridHeight("grid_wrap02"),
		showRowCheckColumn : true,
		noDataMessage:"표시할 내용이 없습니다.",
		rowNumHeaderText:"번호"
    });
    AUIGrid.bind("#grid_wrap02", "selectionChange", function(event) {
    	var selectedItems = event.selectedItems;
    	var rowInfo = selectedItems[0];
		fn_form_bind("saveForm", rowInfo.item);

//	  	fn_search_grid_data("/mg/mgLabUserRsfcDtlSelect.lims", "#grid_wrap02", data);
		userCd = saveForm.userCd.value;
		rsfcSeq = saveForm.rsfcSeq.value;

		var data = $("#saveForm").serializeFormJSON();
    	if (saveForm.apprId.value ==''){
    		fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data); //결재포지션 디폴트
    	}else if(saveForm.apprId.value !=''){
    		fn_search_grid_data("/mg/apprGmSelect.lims", "#grid_wrap03", data);	//등록이 아닐경우 결재라인 가져옴
    	};

	  	var data = fnAjaxAction("mg/mgLabUserRsfcDtlSelect.lims", {userCd:userCd,rsfcSeq:rsfcSeq});
		fn_form_bind("saveForm2", data);

		fn_search_grid_data("/mg/userRsfcDtlSelectList.lims", "#grid_wrap04", data); //직무내역
		fn_search_grid_data("/mg/userFileAddList.lims", "#grid_wrap05", data); //첨부파일

		BtnSave.style.display = "none"
		BtnModify.style.display = ""
    });
}

function initGrid03(){
	var apprName = fnAjaxAction("mg/apprNameList.lims");
	var columnLayout = [
						{ dataField : "rsfcNm", headerText : "직책", width : 180, editable: false},
		            	{ dataField : "apprUserId", headerText : "승인자명",
							labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
								if(item.prosState == "P04001"||item.prosState == "P04003")
									return item.userNm
								else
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
						}},
		            	{ dataField : "substId", headerText : "대결자명", editable: false},
		            	{ dataField : "rtnReas", headerText : "코멘트", editable: false},
		            	{ dataField : "apprDt", headerText : "승인일자", editable: false, visible : false },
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

   //첨부파일 추가
	 $('#careBtnAdd').click(function () {
		 AUIGrid.addRow("#grid_wrap05", {"docSeq":"","fileId":""}, 'last');
	 });

   //첨부파일 삭제
	 $('#careBtnDel').click(function(){
	 	var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap05");
	 	if(checkedItems.length <= 0 ) {
	 		alert("체크된 항목이 없습니다.");
	 		return;
	 	}
	 	AUIGrid.removeCheckedRows("#grid_wrap05");
	 });

   //직무이력 삭제
    $('#btnDel').click(function(){
    	if(!confirm("삭제 하시겠습니까?"))
			return;
    	var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap02");
    	if(checkedItems.length == 0 ) {
	 		alert("직무이력을 선택해주세요.");
	 		return;
	 	}
		let data = {};
    	for(i in checkedItems){
	    	if(checkedItems[i].item.tkawyState !="P04005" && checkedItems[i].item.tkawyState !="P04002"){
	    		alert("결재가 완료되었거나 진행중입니다.");
	    		return;
	    	}else{
				data = $("#saveForm").serializeFormJSON();
				data.rsfcSeq = checkedItems[i].item.rsfcSeq;
				let saveType = fnAjaxAction2("/mg/rscrRsfcDelete.lims",JSON.stringify(data),'POST');
	    	}
    	}
    	/* var data = {};
		data = $("#saveForm").serializeFormJSON();
		for(i in checkedItems){
			var rsfcSeq = checkedItems[i].item.rsfcSeq;
		}
    	if(checkedItems.length > 0)
			var gridData = [];

    	for(i in checkedItems){
			gridData.push({rsfcSeq:checkedItems[i].item.rsfcSeq});
		}
		data.rsfcSeq = rsfcSeq;

		console.log(data,"data")
		console.log(data.gridData,"data.gridData")
		console.log(rsfcSeq,"rsfcSeq")


		var saveType = fnAjaxAction2("/mg/rscrRsfcDelete.lims",JSON.stringify(data),'POST'); */

		if(saveType != 0){
    		alert("삭제 되었습니다.");
		}
		$('#mg06BtnSearch').click();
   	 	AUIGrid.setGridData("#grid_wrap02",[]);
        AUIGrid.setGridData("#grid_wrap03",[]);
     	$('#saveForm')[0].reset();
     	$('#saveForm2')[0].reset();


    });

	 //조회
    $('#mg06BtnSearch').click(function() {
    	var data = $("#SearchForm").serializeFormJSON();
    	fn_search_grid_data("/mg/labUserSelect.lims", "#grid_wrap", data); //연구원 목록 조회
    	fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data);//결재자 직책 디폴트
    });

    //추가
    $('#btnNew').click(function() {
    //	 AUIGrid.setGridData("#grid_wrap02",[]);
         AUIGrid.setGridData("#grid_wrap03",[]);
      	 $('#saveForm')[0].reset();
      	 $('#saveForm2')[0].reset();
      	var data = $("#SearchForm").serializeFormJSON();
      	fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data);//결재자 직책 디폴트

      	BtnSave.style.display = ""
    	BtnModify.style.display = "none"
    		setPeriod();
    });

    //저장
    $('#BtnSave').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(saveForm.userCd.value==""){
    		alert("연구원을 선택해주세요.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var rsfcSeq = fnAjaxAction2("mg/rscrRsfcSave.lims",JSON.stringify(data),'POST'); //직무내역상세
    		data.rsfcSeq = rsfcSeq;

    		var addedRowItems01 = AUIGrid.getAddedRowItems("#grid_wrap05");
     		var editedRowItems01 = AUIGrid.getEditedRowItems("#grid_wrap05");
     		var removedRowItems01 = AUIGrid.getRemovedItems("#grid_wrap05");

     		if(addedRowItems01.length > 0)
     			data.addGridData01 = addedRowItems01;

    		if(editedRowItems01.length > 0)
    			data.updateGridData01 = editedRowItems01;

    		if(removedRowItems01.length > 0)
    			data.delGridData01 = removedRowItems01;

    		var saveType01 = fnAjaxAction2("mg/docFileSave.lims",JSON.stringify(data),'POST');

    	}

    	if($('#rsfc1').prop('checked')){$('#rsfc1').val('Y');}  if($('#rsfc2').prop('checked')){$('#rsfc2').val('Y');}
		if($('#rsfc3').prop('checked')){$('#rsfc3').val('Y');}	if($('#rsfc4').prop('checked')){$('#rsfc4').val('Y');}
		if($('#rsfc5').prop('checked')){$('#rsfc5').val('Y');}  if($('#rsfc6').prop('checked')){$('#rsfc6').val('Y');}
		if($('#rsfc7').prop('checked')){$('#rsfc7').val('Y');}	if($('#rsfc8').prop('checked')){$('#rsfc8').val('Y');}
		if($('#rsfc9').prop('checked')){$('#rsfc9').val('Y');}  if($('#rsfc10').prop('checked')){$('#rsfc10').val('Y');}
		if($('#rsfc11').prop('checked')){$('#rsfc11').val('Y');}  if($('#rsfc12').prop('checked')){$('#rsfc12').val('Y');}
		if($('#rsfc13').prop('checked')){$('#rsfc13').val('Y');}  if($('#rsfc14').prop('checked')){$('#rsfc14').val('Y');}
		if($('#rsfc15').prop('checked')){$('#rsfc15').val('Y');}  if($('#rsfc16').prop('checked')){$('#rsfc16').val('Y');}
		if($('#rsfc17').prop('checked')){$('#rsfc17').val('Y');}  if($('#rsfc18').prop('checked')){$('#rsfc18').val('Y');}
		if($('#rsfc19').prop('checked')){$('#rsfc19').val('Y');}  if($('#rsfc20').prop('checked')){$('#rsfc20').val('Y');}
		if($('#rsfc21').prop('checked')){$('#rsfc21').val('Y');}  if($('#rsfc22').prop('checked')){$('#rsfc22').val('Y');}
		if($('#rsfc23').prop('checked')){$('#rsfc23').val('Y');}  if($('#rsfc24').prop('checked')){$('#rsfc24').val('Y');}
		if($('#rsfc25').prop('checked')){$('#rsfc25').val('Y');}  if($('#rsfc26').prop('checked')){$('#rsfc26').val('Y');}
		if($('#rsfc27').prop('checked')){$('#rsfc27').val('Y');}  if($('#rsfc28').prop('checked')){$('#rsfc28').val('Y');}
		if($('#rsfc29').prop('checked')){$('#rsfc29').val('Y');}  if($('#rsfc30').prop('checked')){$('#rsfc30').val('Y');}
		if($('#rsfc31').prop('checked')){$('#rsfc31').val('Y');}  if($('#rsfc32').prop('checked')){$('#rsfc32').val('Y');}
		if($('#rsfc33').prop('checked')){$('#rsfc33').val('Y');}  if($('#rsfc34').prop('checked')){$('#rsfc34').val('Y');}
		if($('#rsfc35').prop('checked')){$('#rsfc35').val('Y');}  if($('#rsfc36').prop('checked')){$('#rsfc36').val('Y');}
		if($('#rsfc37').prop('checked')){$('#rsfc37').val('Y');}  if($('#rsfc38').prop('checked')){$('#rsfc38').val('Y');}
		if($('#rsfc39').prop('checked')){$('#rsfc39').val('Y');}  if($('#rsfc40').prop('checked')){$('#rsfc40').val('Y');}
		if($('#rsfc41').prop('checked')){$('#rsfc41').val('Y');}  if($('#rsfc42').prop('checked')){$('#rsfc42').val('Y');}
		if($('#rsfc43').prop('checked')){$('#rsfc43').val('Y');}  if($('#rsfc44').prop('checked')){$('#rsfc44').val('Y');}
		if($('#rsfc45').prop('checked')){$('#rsfc45').val('Y');}  if($('#rsfc46').prop('checked')){$('#rsfc46').val('Y');}
		if($('#rsfc47').prop('checked')){$('#rsfc47').val('Y');}  if($('#rsfc48').prop('checked')){$('#rsfc48').val('Y');}

    	var data2 = $("#saveForm2").serializeFormJSON();
    		data2.rsfcSeq = rsfcSeq;
    		data2.userCd = data.userCd;
    	var saveType = fnAjaxAction2("mg/labUserRsfcDtlSave.lims",JSON.stringify(data2),'POST'); //직책 정/부 저장
    	if(saveType > 0){
    		var saveType = fnAjaxAction2("mg/mgLabUserRsfcDtlVrscUpdate.lims",JSON.stringify(data2),'POST'); //직무 대행자 저장
    		if(saveType > 0){
    		alert('저장이 완료되었습니다');
    		}
    	}

    	AUIGrid.refresh("#grid_wrap02");
    	 $('#mg06BtnSearch').click();
    	 AUIGrid.setGridData("#grid_wrap02",[]);
         AUIGrid.setGridData("#grid_wrap03",[]);
         AUIGrid.setGridData("#grid_wrap04",[]);
         AUIGrid.setGridData("#grid_wrap05",[]);
      	 $('#saveForm')[0].reset();
      	 $('#saveForm2')[0].reset();

     	BtnSave.style.display = ""
        BtnModify.style.display = "none"
    });

  //수정
    $('#BtnModify').click(function() {
    	if(!confirm("저장하시겠습니까?"))
			return;
    	if(saveForm.rsfcSeq.value==""){
    		alert("직무이력을 선택해주세요.");
    		return;
    	}
    	if(saveForm.tkawyState.value !="P04005" && saveForm.tkawyState.value !="P04002"){
    		alert("결재가 완료되었거나 진행중입니다.");
    		return;
    	}
    	if(formValidationCheck("saveForm")){
    		return;
    	}else{
    		var data = $("#saveForm").serializeFormJSON();
    		var saveType = fnAjaxAction2("mg/rscrRsfcSaveModify.lims",JSON.stringify(data),'POST'); //직무내역상세

    		var addedRowItems01 = AUIGrid.getAddedRowItems("#grid_wrap05");
     		var editedRowItems01 = AUIGrid.getEditedRowItems("#grid_wrap05");
     		var removedRowItems01 = AUIGrid.getRemovedItems("#grid_wrap05");

     		if(addedRowItems01.length > 0)
     			data.addGridData01 = addedRowItems01;

    		if(editedRowItems01.length > 0)
    			data.updateGridData01 = editedRowItems01;

    		if(removedRowItems01.length > 0)
    			data.delGridData01 = removedRowItems01;

    		var saveType01 = fnAjaxAction2("mg/docFileSave.lims",JSON.stringify(data),'POST');
    	}
    		if($('#rsfc1').prop('checked')){$('#rsfc1').val('Y');}  if($('#rsfc2').prop('checked')){$('#rsfc2').val('Y');}
    		if($('#rsfc3').prop('checked')){$('#rsfc3').val('Y');}	if($('#rsfc4').prop('checked')){$('#rsfc4').val('Y');}
    		if($('#rsfc5').prop('checked')){$('#rsfc5').val('Y');}  if($('#rsfc6').prop('checked')){$('#rsfc6').val('Y');}
    		if($('#rsfc7').prop('checked')){$('#rsfc7').val('Y');}	if($('#rsfc8').prop('checked')){$('#rsfc8').val('Y');}
    		if($('#rsfc9').prop('checked')){$('#rsfc9').val('Y');}  if($('#rsfc10').prop('checked')){$('#rsfc10').val('Y');}
    		if($('#rsfc11').prop('checked')){$('#rsfc11').val('Y');}  if($('#rsfc12').prop('checked')){$('#rsfc12').val('Y');}
    		if($('#rsfc13').prop('checked')){$('#rsfc13').val('Y');}  if($('#rsfc14').prop('checked')){$('#rsfc14').val('Y');}
    		if($('#rsfc15').prop('checked')){$('#rsfc15').val('Y');}  if($('#rsfc16').prop('checked')){$('#rsfc16').val('Y');}
    		if($('#rsfc17').prop('checked')){$('#rsfc17').val('Y');}  if($('#rsfc18').prop('checked')){$('#rsfc18').val('Y');}
    		if($('#rsfc19').prop('checked')){$('#rsfc19').val('Y');}  if($('#rsfc20').prop('checked')){$('#rsfc20').val('Y');}
    		if($('#rsfc21').prop('checked')){$('#rsfc21').val('Y');}  if($('#rsfc22').prop('checked')){$('#rsfc22').val('Y');}
    		if($('#rsfc23').prop('checked')){$('#rsfc23').val('Y');}  if($('#rsfc24').prop('checked')){$('#rsfc24').val('Y');}
    		if($('#rsfc25').prop('checked')){$('#rsfc25').val('Y');}  if($('#rsfc26').prop('checked')){$('#rsfc26').val('Y');}
    		if($('#rsfc27').prop('checked')){$('#rsfc27').val('Y');}  if($('#rsfc28').prop('checked')){$('#rsfc28').val('Y');}
    		if($('#rsfc29').prop('checked')){$('#rsfc29').val('Y');}  if($('#rsfc30').prop('checked')){$('#rsfc30').val('Y');}
    		if($('#rsfc31').prop('checked')){$('#rsfc31').val('Y');}  if($('#rsfc32').prop('checked')){$('#rsfc32').val('Y');}
    		if($('#rsfc33').prop('checked')){$('#rsfc33').val('Y');}  if($('#rsfc34').prop('checked')){$('#rsfc34').val('Y');}
    		if($('#rsfc35').prop('checked')){$('#rsfc35').val('Y');}  if($('#rsfc36').prop('checked')){$('#rsfc36').val('Y');}
    		if($('#rsfc37').prop('checked')){$('#rsfc37').val('Y');}  if($('#rsfc38').prop('checked')){$('#rsfc38').val('Y');}
    		if($('#rsfc39').prop('checked')){$('#rsfc39').val('Y');}  if($('#rsfc40').prop('checked')){$('#rsfc40').val('Y');}
    		if($('#rsfc41').prop('checked')){$('#rsfc41').val('Y');}  if($('#rsfc42').prop('checked')){$('#rsfc42').val('Y');}
    		if($('#rsfc43').prop('checked')){$('#rsfc43').val('Y');}  if($('#rsfc44').prop('checked')){$('#rsfc44').val('Y');}
    		if($('#rsfc45').prop('checked')){$('#rsfc45').val('Y');}  if($('#rsfc46').prop('checked')){$('#rsfc46').val('Y');}
    		if($('#rsfc47').prop('checked')){$('#rsfc47').val('Y');}  if($('#rsfc48').prop('checked')){$('#rsfc48').val('Y');}

    		var data2 = $("#saveForm2").serializeFormJSON();
    		data2.rsfcSeq = data.rsfcSeq;
    		data2.userCd = data.userCd;

    	var saveType = fnAjaxAction2("mg/labUserRsfcDtlSaveModify.lims",JSON.stringify(data2),'POST'); //직책 정/부 저장
    	if(saveType > 0){
    		var saveType = fnAjaxAction2("mg/mgLabUserRsfcDtlVrscUpdate.lims",JSON.stringify(data2),'POST'); //직무 대행자 저장
	    		if(saveType > 0){
	    			alert('저장이 완료되었습니다');
	    		}
    	}
    	AUIGrid.refresh("#grid_wrap02");
    	 $('#mg06BtnSearch').click();
    	 AUIGrid.setGridData("#grid_wrap02",[]);
         AUIGrid.setGridData("#grid_wrap03",[]);
         AUIGrid.setGridData("#grid_wrap04",[]);
         AUIGrid.setGridData("#grid_wrap05",[]);
      	 $('#saveForm')[0].reset();
      	 $('#saveForm2')[0].reset();

     	BtnSave.style.display = ""
        BtnModify.style.display = "none"
    });

    $('#btnApprReset').click(function() {
    	var data = $("#saveForm").serializeFormJSON();
    	fn_search_grid_data("/mg/posiitonSelect.lims", "#grid_wrap03", data);//결재자 직책 디폴트
    });
    //승인요청
    $('#btnApprSave').click(function() {
    	if(!confirm("승인요청 하시겠습니까?"))
			return;
		if(saveForm.rsfcSeq.value==""){
    		alert("직무이력을 선택해주세요.");
    		return;
    	}
		if(saveForm.tkawyState.value !="P04005"&& saveForm.tkawyState.value !="P04002"){
    		alert("결재가 완료되었거나 진행중입니다.");
    		return;
    	}
		var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");

		var data = {};
		var data = $("#saveForm").serializeFormJSON();

		var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");
		if(checks.length == 0){
			alert("결재 라인을 선택해주세요.");
    		return;
		}

		for(var i=0, len = checks.length; i<len; i++) {
			rowItem = checks[i];
			if(typeof rowItem.item.apprUserId == 'undefined'){
				alert('승인자명을 선택해주세요');
				return;
			};
		}

		if(checks.length > 0)
			var gridData = [];
		for(i in checks){
			gridData.push({apprUserId:checks[i].item.apprUserId,rsfcNm:checks[i].item.rsfcNm});
		}
			data.gridData = gridData;
//	    		alert(JSON.stringify(data));

		var apprId = fnAjaxAction2("mg/mgRsfcApprSave.lims",JSON.stringify(data),'POST');
		data.apprId = apprId;
		var saveType = fnAjaxAction2("mg/mgRsfcApprDtlSave.lims",JSON.stringify(data),'POST');
		var saveType2 = fnAjaxAction2("mg/mgRsfcApprDtlPosSave.lims",JSON.stringify(data),'POST');
		var saveType3 = fnAjaxAction2("mg/mgRsfcApprIdSave.lims",JSON.stringify(data),'POST');
		if(saveType3 != 0){
    		alert('승인요청 되었습니다');
		}
		 $('#mg06BtnSearch').click();
    	 AUIGrid.setGridData("#grid_wrap02",[]);
         AUIGrid.setGridData("#grid_wrap03",[]);
      	 $('#saveForm')[0].reset();
      	 $('#saveForm2')[0].reset();

     	BtnSave.style.display = ""
        BtnModify.style.display = "none"
    });

	  $('#btnUserSearch1').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=1').open();
	  });
	  $('#btnUserSearch1_1').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=1_1').open();
	  });
	  $('#btnUserSearch2').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=2').open();
	  });
	  $('#btnUserSearch3').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=3').open();
	  });
	  $('#btnUserSearch4').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=4').open();
	  });
	  $('#btnUserSearch4_1').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=4_1').open();
	  });
	  $('#btnUserSearch5').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=5').open();
	  });
	  $('#btnUserSearch6').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=6').open();
	  });
	  $('#btnUserSearch7').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=7').open();
	  });
	  $('#btnUserSearch8').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=8').open();
	  });
	  $('#btnUserSearch9').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=9').open();
	  });
	  $('#btnUserSearch10').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=10').open();
	  });
	  $('#btnUserSearch11').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=11').open();
	  });
	  $('#btnUserSearch12').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=12').open();
	  });
	  $('#btnUserSearch13').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=13').open();
	  });
	  $('#btnUserSearch14').click(function() {
		  new LayerPop('mg08Div', '/cm/cm1101P.lims?rsfc1=14').open();
	  });
}


function getReturnValueLab(returnValue){

	if(returnValue.rsfc =='1'){
		$('#saveForm2').find('#rsfc01').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc01Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='1_1'){
		$('#saveForm2').find('#rsfc01z').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc01Cdz').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='2'){
		$('#saveForm2').find('#rsfc02').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc02Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='3'){
		$('#saveForm2').find('#rsfc03').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc03Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='4'){
		$('#saveForm2').find('#rsfc04').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc04Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='4_1'){
		$('#saveForm2').find('#rsfc04z').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc04Cdz').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='5'){
		$('#saveForm2').find('#rsfc05').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc05Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='6'){
		$('#saveForm2').find('#rsfc06').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc06Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='7'){
		$('#saveForm2').find('#rsfc07').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc07Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='8'){
		$('#saveForm2').find('#rsfc08').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc08Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='9'){
		$('#saveForm2').find('#rsfc09').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc09Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='10'){
		$('#saveForm2').find('#rsfc010').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc010Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='11'){
		$('#saveForm2').find('#rsfc011').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc011Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='12'){
		$('#saveForm2').find('#rsfc012').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc012Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='13'){
		$('#saveForm2').find('#rsfc013').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc013Cd').val(returnValue.userCd);
	};
	if(returnValue.rsfc =='14'){
		$('#saveForm2').find('#rsfc014').val(returnValue.userNm);
		$('#saveForm2').find('#rsfc014Cd').val(returnValue.userCd);
	};
}
function setPeriod(){ //근무기간 계산
	var sdt = saveForm.joincDt.value;
	var sdt = sdt.replace(/-/g,"");
	var edt = saveForm.today.value;
	var edt = edt.replace(/-/g,"");

	yy = edt.substr(0,4)-sdt.substr(0,4);
	mm = edt.substr(4,2)-sdt.substr(4,2);
	if(mm<0)
		{
		yy-=1;
		mm=12+mm;
		}

	saveForm.termTx.value = yy+"년"+mm+"개월";
};

function fn_onlyOneChk(groupName,selectNo)//체크박스 하나만 선택
	{
	var chk=$('[data-group="'+groupName+'"]').find('input[type="checkbox"]');

	chk.click(function(){
		if($(this).is(':checked'))
		{
			chk.not(this).prop('checked',false);
		}
	});

	if(selectNo == '1'){$('#rsfc').val('KOLAS 국제공인 시험기관 품질책임자 화학(정)');} if(selectNo == '25'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사책임자 미생물(정)');}
	if(selectNo == '2'){$('#rsfc').val('KOLAS 국제공인 시험기관 품질책임자 화학(부)');} if(selectNo == '26'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사책임자 미생물(부)');}
	if(selectNo == '3'){$('#rsfc').val('KOLAS 국제공인 시험기관 품질책임자 생물학(정)');} if(selectNo == '27'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사원 이화학(정)');}
	if(selectNo == '4'){$('#rsfc').val('KOLAS 국제공인 시험기관 품질책임자 생물학(부)');} if(selectNo == '28'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사원 이화학(부)');}
	if(selectNo == '5'){$('#rsfc').val('KOLAS 국제공인 시험기관 기술책임자 화학(정)');} if(selectNo == '29'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사원 미생물(정)');}
	if(selectNo == '6'){$('#rsfc').val('KOLAS 국제공인 시험기관 기술책임자 화학(부)');} if(selectNo == '30'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사원 미생물(부)');}
	if(selectNo == '7'){$('#rsfc').val('KOLAS 국제공인 시험기관 기술책임자 생물학(정)');} if(selectNo == '31'){$('#rsfc').val('식약처 축산물 시험·검사기관 품질보증책임자 이화학(정)');}
	if(selectNo == '8'){$('#rsfc').val('KOLAS 국제공인 시험기관 기술책임자 생물학(부)');} if(selectNo == '32'){$('#rsfc').val('식약처 축산물 시험·검사기관 품질보증책임자 이화학(부)');}
	if(selectNo == '9'){$('#rsfc').val('KOLAS 국제공인 시험기관 실무자 화학(정)');} if(selectNo == '33'){$('#rsfc').val('식약처 축산물 시험·검사기관 품질보증책임자 미생물(정)');}
	if(selectNo == '10'){$('#rsfc').val('KOLAS 국제공인 시험기관 실무자 화학(부)');} if(selectNo == '34'){$('#rsfc').val('식약처 축산물 시험·검사기관 품질보증책임자 미생물(부)');}
	if(selectNo == '11'){$('#rsfc').val('KOLAS 국제공인 시험기관 실무자 생물학(정)');} if(selectNo == '35'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사책임자 이화학(정)');}
	if(selectNo == '12'){$('#rsfc').val('KOLAS 국제공인 시험기관 실무자 생물학(부)');} if(selectNo == '36'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사책임자 이화학(부)');}
	if(selectNo == '13'){$('#rsfc').val('KOLAS 국제공인 검사기관 품질책임자 식품 및 농수산물(정)');} if(selectNo == '37'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사책임자 미생물(정)');}
	if(selectNo == '14'){$('#rsfc').val('KOLAS 국제공인 검사기관 품질책임자 식품 및 농수산물(부)');} if(selectNo == '38'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사책임자 미생물(부)');}
	if(selectNo == '15'){$('#rsfc').val('KOLAS 국제공인 검사기관 기술책임자 식품 및 농수산물(정)');} if(selectNo == '39'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사원  이화학(정)');}
	if(selectNo == '16'){$('#rsfc').val('KOLAS 국제공인 검사기관 기술책임자 식품 및 농수산물(부)');} if(selectNo == '40'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사원  이화학(부)');}
	if(selectNo == '17'){$('#rsfc').val('KOLAS 국제공인 검사기관 실무자 식품 및 농수산물(정)');} if(selectNo == '41'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사원  미생물(정)');}
	if(selectNo == '18'){$('#rsfc').val('KOLAS 국제공인 검사기관 실무자 식품 및 농수산물(부)');} if(selectNo == '42'){$('#rsfc').val('식약처 축산물 시험·검사기관 시험·검사원  미생물(부)');}
	if(selectNo == '19'){$('#rsfc').val('식약처 식품 등 시험·검사기관 품질보증책임자 이화학(정)');} if(selectNo == '43'){$('#rsfc').val('직원 이화학(정)');}
	if(selectNo == '20'){$('#rsfc').val('식약처 식품 등 시험·검사기관 품질보증책임자 이화학(부)');} if(selectNo == '44'){$('#rsfc').val('직원 이화학(부)');}
	if(selectNo == '21'){$('#rsfc').val('식약처 식품 등 시험·검사기관 품질보증책임자 미생물(정)');} if(selectNo == '45'){$('#rsfc').val('직원 미생물(정)');}
	if(selectNo == '22'){$('#rsfc').val('식약처 식품 등 시험·검사기관 품질보증책임자 미생물(부)');} if(selectNo == '46'){$('#rsfc').val('직원 미생물(부)');}
	if(selectNo == '23'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사책임자 이화학(정)');} if(selectNo == '47'){$('#rsfc').val('시험원 이화학(정)');}
	if(selectNo == '24'){$('#rsfc').val('식약처 식품 등 시험·검사기관 시험·검사책임자 이화학(부)');} if(selectNo == '48'){$('#rsfc').val('시험원 미생물(부)');}

}

function filePop(){
	var filePop = new LayerPop('mg08Div', '/cm/cm0305P.lims');
	filePop.open();
}
</script>
<div id="mg08Div">
	<article class="subConStit">
	<h6>연구원목록</h6>
	<div class="tbBtnBox">
		<button id="mg06BtnSearch" class="tbBtn">조회</button>
	</div>
</article>
	<form id="SearchForm">
	<table class="tb02 mgT5 mgB5">
		<tr>
	    <th class="wd8p">성명</th>
	    <td>
	    	<input type="text" id="userNm" name="userNm" class="wd100p" value="${session.userNm}"/>
	    </td>
	    <th class="wd8p">사번</th>
	    <td>
	    	<input type="text" id="userId" name="userId" class="wd100p" value="${session.userId}"/>
	    </td>
	    <th class="wd8p">부서</th>
	    <td>
	    	<input type="text" id="deptNm" name="deptNm" class="wd100p" disabled="disabled" value="${session.deptNm}"/>
	    </td>
	    </tr>
	</table>
	</form>
		<div id="grid_wrap" class="gridResize "></div>

	<article class="subConStit">
		<h6>직무이력</h6>
			<div class="tbBtnBox">
			<button id="btnDel" class="tbBtn">삭제</button>
			</div>
		</article>
		<div id="grid_wrap02" class="gridResize "></div>

	<article class="subConStit">
		<h6>결재 정보</h6>
		<div class="tbBtnBox">
			<button id="btnApprSave" class="tbBtn">승인요청</button>
			<button id="btnApprReset" class="tbBtn">결재라인 초기화</button>
		</div>
		</article>
	<div id="grid_wrap03" class="gridResize"></div>

	<div class="sub_blue_01 " id="detailDiv">
		<article class="subConStit">
		<h6>직무 내역 상세</h6>
		<div class="tbBtnBox">
			<button id="BtnSave" class="tbBtn">저장</button>
			<button id="BtnModify" class="tbBtn" style="display:none">저장</button>
		</div>
		</article>
		<form id="saveForm">
			<input type="hidden" id="createId" name="createId" value="${session.userId}" />
			<input type="hidden" id="userCd" name="userCd"/>
			<input type="hidden" id="rsfcSeq" name="rsfcSeq"/>
			<input type="hidden" id="apprId" name="apprId"/>
			<input type="hidden" id="joincDt" name="joincDt"/>
			<input type="hidden" id="today" name="today"/>
			<input type="hidden" id="fileId" name="fileId">
			<input type="hidden" id="fileSe" name="fileSe" value="MG06">
			<input type="hidden" id="tkawyState" name="tkawyState"/>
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
	    </tr>  -->
		</table>
		</form>
		<article class="subConStit">
		<h6>첨부파일</h6>
		<div class="tbBtnBox">
			<button id="careBtnAdd" class="tbBtn">추가</button>
			<button id="careBtnDel" class="tbBtn">삭제</button>
		</div>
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
		<div id="grid_wrap04" class="gridResize " style="display:none"></div>
	</div>
</div>

