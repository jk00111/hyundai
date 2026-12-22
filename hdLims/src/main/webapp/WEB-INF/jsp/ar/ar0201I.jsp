<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
$(document).ready(function() {

	var data = {"list":[{"preCode":"L25"},{"preCode":"L26"},{"preCode":"L27"},
	                    {"preCode":"L28"},{"preCode":"L29"},{"preCode":"L37"}
		                ]
	           };

	var codeList = fnAjaxAction2("cm01/selectCodeList.lims", JSON.stringify(data), 'POST');

	initGrid(codeList);
	smpLayout('${arReqVO.sampleInfoSe}');
	initEvent();
	var reqNo = '${arReqVO.reqNo}';
	if(!fnIsEmpty(reqNo)){
		fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo:reqNo});

		// 시험항목 목록 초기화
		AUIGrid.setGridData("#grid2_wrap", null);
	}

	initFile("fileManageDiv", '${arReqVO.fileId}');

});

function initGrid(codeList){

	var smpGridId = "#grid_wrap";
	var itmGridId = "#grid2_wrap";

	var jdgFomLst   = getCodeList(codeList, "L25"); //결과유형
	var mimmSeLst   = getCodeList(codeList, "L26"); //하한구분
	var mxmmSeLst	= getCodeList(codeList, "L27"); //상한구분
	var choicLst    = getCodeList(codeList, "L28"); //적합/부적합구분
	var unitLst     = getCodeList(codeList, "L29"); //단위
	var iconSearch = "../../../img/search.png";
	var smpUnitList = getCodeList(codeList, "L37"); //시료량 단위
	//그리드사용 팝업 객체
	var prdlstCdPop = new LayerPop('popDiv', '/cm/cm1202P.lims'); //자사 유형 팝업
	var brandPop    = new LayerPop('popDiv', '/cm/cm0701P.lims'); //브랜드 팝업
	var plantPop    = new LayerPop('popDiv', '/cm/cm0801P.lims'); //농장 팝업
	var fishPop     = new LayerPop('popDiv', '/cm/cm2501P.lims'); //양식장 팝업
	var filePop     = new LayerPop('popDiv', '/cm/cm0301P.lims'); //첨부파일 팝업

	//자사 유형 펑션
	var prdlstCdPopFuc = function(rowIndex, columnIndex, value, item) {
		prdlstCdPop.open();
	}
	//브랜드 펑션
	var brandPopFuc = function(rowIndex, columnIndex, value, item) {
		brandPop.open();
	}
	//농장 펑션
	var plantPopFuc = function(rowIndex, columnIndex, value, item) {
		plantPop.open();
	}
	//양식장 평션
	var fishPopFuc = function(rowIndex, columnIndex, value, item) {
		fishPop.open();
	}
	//표시사항 첨부파일 펑션
	var labelFilePopFuc = function(rowIndex, columnIndex, value, item) {
		if(fnIsEmpty(item.smpNo)){
			alert('해당 시료가 저장된 이후에 파일을 첨부해주세요.');
		}else{
			filePop.open({fileId:value, fileSe:"LM01", objId:smpGridId, editYn:"N"});
		}
	}
	//첨부파일 펑션(시험항목)
	var filePopFuc = function(rowIndex, columnIndex, value, item) {
		if(fnIsEmpty(item.itmSeq)){
			alert('해당 항목이 저장된 이후에 파일을 첨부해주세요.');
		}else{
			filePop.open({fileId:value, fileSe:"AR01", objId:itmGridId, editYn:"Y"});
		}
	}

	var columnLayout = [
						{ dataField : "reqNo",         headerText : "의뢰번호", visible : false, editable:false} ,
	                    { dataField : "smpNo",         headerText : "시료번호", editable:false} ,
	                    { dataField : "smpNm",         headerText : "시료명", style : "tbLft"} ,
	                    { dataField : "prdlstCd",      headerText : "자사유형코드", visible : false} ,
	                    { dataField : "prdlstNm",      headerText : "유형", editable: false, style : "tbLft" } , //자사유형명
	                    { dataField : "smpQy",         headerText : "시료량", width:60, dataType : "numeric"} ,
	                    { dataField : "smpUnit",         headerText : "시료단위",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(smpUnitList, value);
			                 },
		           			  editRenderer : {
		           			   		type : "DropDownListRenderer",
		           			 		list : smpUnitList,
		           			 		keyField : "code", // key 에 해당되는 필드명
		           			 		valueField : "codeName", // value 에 해당되는 필드명
		           			  }
	                     } ,
	                    { dataField : "pBrandMstCd",   headerText : "P브랜드마스터코드", visible : false} ,
	                    { dataField : "pBrandMstNm",   headerText : "브랜드명", visible : false, width : "7%", style : "tbLft"} ,
	                    { dataField : "mnfct",      headerText : "제조원", width: "7%", style : "tbLft"} ,
	                    { dataField : "smpEntpNm",  headerText : "시료업체명", width: "7%", style : "tbLft"} ,
	                    { dataField : "aPrcplantNm",   headerText : "가공장명", visible : false, style : "tbLft"} ,
	                    { dataField : "aSlthuNm",      headerText : "도축장명", visible : false, style : "tbLft"} ,
	                    { dataField : "shlifeDt",      headerText : "유통기한", visible : false, width : "9%"} ,
	                    { dataField : "packDt",        headerText : "제조일/포장일", visible : false, width : "9%",
	                      	dataType : "date", formatString : "yyyy-mm-dd"
	                	} ,//제조포장일
	                    { dataField : "aIdntfcNo",     headerText : "개체이력번호", visible : false} ,
	                    { dataField : "pItemMnftNo",   headerText : "품목제조신고/보고번호", visible : false} , //품목제조신고보고번호
	                    { dataField : "fFarmPlantCd",  headerText : "농장코드", visible : false} ,
	                    { dataField : "fFarmPlantNm",  headerText : "농장명", editable: false, style : "tbLft"} ,
	                    { dataField : "fMkerNm",       headerText : "생산자", visible : false} , //F생산자명
	                    { dataField : "fEcoYn",        headerText : "친환경여부", visible : false} , //F친환경여부YN_Y친환경
	                    { dataField : "fTrtmtCrtfcNo", headerText : "취급자인증번호", visible : false} ,
	                    { dataField : "fMakerCrtfcNo", headerText : "생산자인증번호", visible : false} ,
	                    { dataField : "mFarmFishCd",   headerText : "양식장코드", visible : false} ,
	                    { dataField : "mFarmFishNm",   headerText : "양식장명", editable: false, style : "tbLft"} ,
	                    { dataField : "aEcoYn",        headerText : "친환경여부", visible : false} , //A친환경여부YN_Y친환경
	                    { dataField : "aTrtmtCrtfcNo", headerText : "취급자인증번호", visible : false} ,
	                    { dataField : "aMakerCrtfcNo", headerText : "생산자인증번호", visible : false} ,
	                    { dataField : "smpJdg",        headerText : "시료판정L11", visible : false},
	                    { dataField : "smpRm",         headerText : "비고", style : "tbLft"} ,//시료비고
	                    { dataField : "pLabelReqYn",   headerText : "표시사항의뢰", visible : false, renderer : checkBoxEditRenderer} , // 표시사항의뢰여부
	                    { dataField : "lmFileId",      headerText : "표시사항첨부", visible : false, editable: false, width : "5%",
	                    	labelFunction : fileLabel,
	                    	renderer : searchIconRenderer(labelFilePopFuc)
	                    }, //표시사항첨부파일ID
	                    { dataField : "wisCd",         headerText : "WIS코드", editable: false} , //WIS단품코드
	                   ];
	//연구소부서
	var keyValueLst = [];
	$("#ar02InfoForm").find("input[name=recptDept]").each(function(idx) {
		keyValueLst.push({code:$(this).val(), codeName:$(this).next('label').text()});
	});

	//연구소사용자
	var labUsers = fnAjaxAction2("cm01/selectListLabUsers.lims", null, 'POST');

	//alert('keyVal :'+JSON.stringify(keyValueLst));

	var columnLayout2 = [
						 { dataField : "itmGrpSeq",     headerText : "아이템그룹번호", visible : false} ,
						 { dataField : "itmOrder",      headerText : "항목sort", visible : false, editable:false, dataType:"numeric"} ,
						 { dataField : "reqNo",         headerText : "의뢰번호", visible : false, editable:false} ,
	                     { dataField : "smpNo",         headerText : "시료번호", visible : false, editable:false} ,
	                     { dataField : "itmSeq",        headerText : "시험항목순번", visible : false, editable:false, dataType:"numeric"} ,
	                     { dataField : "repsItmCd",     headerText : "대표시험항목코드", visible : false} ,
	                     { dataField : "repsItmNm",     headerText : "항목명", editable:false, style : "tbLft"} , //대표시험항목명
	                     { dataField : "dtlItmYn",      headerText : "상세시험험항목YN_N없음", visible : false} ,
	                     { dataField : "itmCd",         headerText : "시험항목코드" , visible : false} ,
	                     { dataField : "itmNm",         headerText : "세부항목", editable:false, style : "tbLft"} , //시험항목명
	                     { dataField : "specVal",       headerText : "기준값"} , //기준규격
	                     { dataField : "piamKorNm",     headerText : "단서조항명", editable:false, style : "tbLft"} , //단서조항명
	                     { dataField : "labCd",         headerText : "연구소부서",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(keyValueLst, value);
			                 },
	                    	 editRenderer : ddlLstRenderer(keyValueLst)
	                     } ,
	                     //2017-01-25 TEST중....
	                     { dataField : "rstId",        headerText : "분석담당자",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	                    		 	if(fnIsEmpty(value)) {
	                    		 		value = '${session.userId}';
	                    		 	}
			                      	return gridComboLabel(labUsers, value);
			                 },
	                    	 editRenderer : ddlLstRenderer(labUsers)
	                     } ,
	                     //2017-01-25 TEST중 END....
	                     { dataField : "itmFee",       headerText : "수수료", dataType : "numeric", editRenderer : numberRenderer} ,
	                     { dataField : "sorc",     headerText : "출처", editable:false} , //출처
	                     { dataField : "jdgFomCd",      headerText : "결과유형",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
				               		return gridComboLabel(jdgFomLst, value);
				               },
		                     editRenderer : ddlLstRenderer(jdgFomLst)
	                     } , //판정형식L25
	                     { dataField : "unitCd",        headerText : "단위",
	           			  labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	           			  		return gridComboLabel(unitLst, value);
	           			  },
	           			  editRenderer : {
	           			   		type : "DropDownListRenderer",
	           			 		list : unitLst,
	           			 		keyField : "code", // key 에 해당되는 필드명
	           			 		valueField : "codeName", // value 에 해당되는 필드명
	           			  }
	           			 } ,
	                     { dataField : "valdManli",     headerText : "유효자리", dataType : "numeric", editRenderer : numberRenderer} ,
	                     { dataField : "mimmVal",       headerText : "기준하한", dataType : "numeric", editRenderer : demicalRenderer} , //하한값
	                     { dataField : "mimmSe",        headerText : "하한구분",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(mimmSeLst, value);
			                 },
	                    	 editRenderer : {
	                 			type : "DropDownListRenderer",
	                 			list : mimmSeLst,
	                 			keyField : "code", // key 에 해당되는 필드명
	                 			valueField : "codeName" // value 에 해당되는 필드명
	                 		}
	                     } , //하한구분L26
	                     { dataField : "mxmmVal",       headerText : "기준상한", dataType : "numeric", editRenderer : demicalRenderer} , //상한값
	                     { dataField : "mxmmSe",        headerText : "상한구분",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(mxmmSeLst, value);
			                 },
	                    	 editRenderer : {
	                 			type : "DropDownListRenderer",
	                 			list : mxmmSeLst,
	                 			keyField : "code", // key 에 해당되는 필드명
	                 			valueField : "codeName" // value 에 해당되는 필드명
	                 		}
	                     } , //상한구분L27
	                     { dataField : "choicFit",      headerText : "기준적합값",
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(choicLst, value);
			                 },
	                    	 editRenderer : {
	                 			type : "DropDownListRenderer",
	                 			list : choicLst,
	                 			keyField : "code", // key 에 해당되는 필드명
	                 			valueField : "codeName" // value 에 해당되는 필드명
	                 		}
	                     } , //선택형적합L28
	                     { dataField : "choicImpropt",  headerText : "기준부적합" ,width:100,
	                    	 labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			                      	return gridComboLabel(choicLst, value);
			                 },
	                    	 editRenderer : {
	                 			type : "DropDownListRenderer",
	                 			list : choicLst,
	                 			keyField : "code", // key 에 해당되는 필드명
	                 			valueField : "codeName" // value 에 해당되는 필드명
	                 		}
	                     } , //선택형부적합L28
	                     { dataField : "mcrn2n",        headerText : "n(검사시료수)" , dataType : "numeric", editRenderer : numberRenderer} ,
	        			 { dataField : "mcrn2m",        headerText : "m(허용기준)",
	        				 editRenderer : {
	        					type : "InputEditRenderer",
	        				 }
	        			 } ,
	        			 { dataField : "mcrn2c",        headerText : "c(최대허용시료수)" , dataType : "numeric", editRenderer : numberRenderer} ,
	        			 { dataField : "mcrn3m",        headerText : "M(최대허용한계치)" , dataType : "numeric", editRenderer : demicalRenderer} ,
	                     { dataField : "intmIdx",       headerText : "장비IDX", visible : false} ,
	                     { dataField : "fileId",        headerText : "첨부" , editable: false, width : 100,
		                    	labelFunction : fileLabel,
		                    	renderer : {
			              			type : "IconRenderer",
			              			iconWidth : 15, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
			              			iconHeight : 15,
			              			iconPosition : "right",
			              			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
			              				"default" : "../../../img/add_file.png" // default
			              			},
			              			onclick : function(rowIndex, columnIndex, value, item) {
			              				if(fnIsEmpty(item.itmSeq)){
			              					alert('해당 항목이 저장된 이후에 파일을 첨부해주세요.');
			              				}else{
			              					filePop({fileId:value, fileSe:"AR01", objId:itmGridId, editYn:"Y"});
			              				}
			              			}
		                    	}
			             } ,
	                     { dataField : "mcrnDiarIdx",   headerText : "표준균주분석일지IDX" , visible : false} ,
	                     { dataField : "rstDate",       headerText : "결과등록일시" , visible : false} ,
	                     { dataField : "itmJdg",        headerText : "항목판정L11" , visible : false} ,
	                     { dataField : "rstVal",        headerText : "결과값", visible : false} ,
	                     { dataField : "markVal",       headerText : "표기값", visible : false}
		                ];

	AUIGrid.create("#grid_wrap", columnLayout, { //시료 그리드
    	selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	triggerSelectionChangeOnCell:true,
    	editable:false, //수정여부
		showRowCheckColumn : true,// 체크박스 표시 설정
		rowNumHeaderText:"번호",
		height:gridHeight("grid_wrap")
    });

	AUIGrid.create(itmGridId, columnLayout2, { //항목 그리드
		selectionMode : "multipleCells",// 선택모드 (기본값은 singleCell 임)
    	editable:true, //수정여부
		showRowCheckColumn : true,// 체크박스 표시 설정
		softRemoveRowMode:false,
		processValidData : true, // dataType 에 맞게 validData 기능 사용
		//enableSorting:false, //정렬 가능 여부
		height:gridHeight("grid_wrap"),
		rowNumHeaderText:"번호",
		noDataMessage:"등록된 시험항목이 없습니다."
    });

	AUIGrid.setInfoMessage(itmGridId, "<div class='info-message'>시료를 선택하세요.</div>");

	var oldSelectedItemInfo = null;
	var isSeletionForceFlag = false;

	//시료 선택 변경
	AUIGrid.bind("#grid_wrap", "selectionChange", function( event ) {
		var selectedItems = event.selectedItems;
	    if(selectedItems.length <= 0) return;
	    if(selectedItems.length > 1) return;

	    var first = selectedItems[0];
	    var itmGrid = getAddEditItemList("#grid2_wrap");
	    var labDeptCd = '${arReqVO.rceptDeptCd}';
	    if(itmGrid.length > 0){ // 수정된 시험항목이 있을 때
	    	if(oldSelectedItemInfo && !isSeletionForceFlag) {
	    		if(!confirm('저장되지않은 시험항목이 있습니다. 저장하시겠습니까?')){
	    			//isSeletionForceFlag = true;
	    			//AUIGrid.setSelectionByIndex("#grid_wrap", oldSelectedItemInfo.rowIndex, oldSelectedItemInfo.columnIndex);
	    			//isSeletionForceFlag = false;
	    			if(!fnIsEmpty(first.item.reqNo)){
	    	    		fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap" ,
	    		    							{reqNo:first.item.reqNo, smpNo:first.item.smpNo, labCd:labDeptCd});
	    		    }
		    	}else{
		    		itmSave(oldSelectedItemInfo.item.reqNo, oldSelectedItemInfo.item.smpNo, first.item.smpNo);
		    	}
	    	}
	    }else{
	    	if(!fnIsEmpty(first.item.reqNo)){
	    		fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap" ,
		    							{reqNo:first.item.reqNo, smpNo:first.item.smpNo, labCd:labDeptCd});
		    }
	    }

	    oldSelectedItemInfo = first;// 최근 선택 정보 보관.

	});


}

function initEvent(){

	var itemPop = new LayerPop('popDiv', '/cm13/cm1301P.lims');
	var prdlstPop = new LayerPop('bigPopDiv', '/cm/cm1201P.lims');

	//저장
	$('#ar02Btn01').click(function() {
		saveReqAssign('L09020');
	});

	//접수취소
	$('#ar02Btn02').click(function() {
		var data = $("#ar02InfoForm").serializeFormJSON();
		var reuslt = fnAjaxAction2("/ar02/rceptCancle.lims", JSON.stringify(data), 'POST');
		//audit
		//fnAuditTrail( "","","REQ_NO : "+'${arReqVO.reqNo}'+"[접수취소]","","실험배정>접수취소","");
		fnAuditTrail( "","","",JSON.stringify(data),"실험배정>접수취소","");

		alert('접수 취소되었습니다. 의뢰목록으로 반려됩니다.');
		$('#subTab_menu1').click();
		$('#ar02MBtn01').click();
	});

	//기준적용
	$('#ar02Btn03').click(function() {
		var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
		if(checked){
			if(addSmpsItmsValidation()){
				prdlstPop.open();
			}
		}else{

			var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
			if(addItmsValidation(selectedItems)){
				prdlstPop.open({prdlstNm:selectedItems[0].item.prdlstNm});
			}
		}
	});

	//항목추가
	$('#ar02Btn05').click(function() {
		var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
		if(checked){
			if(addSmpsItmsValidation()){
				itemPop.open();
			}
		}else{
			var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
			if(addItmsValidation(selectedItems)){
				itemPop.open();
			}
		}
	});

	//항목삭제
	$('#ar02Btn06').click(function() {

		var smpGridId = "#grid_wrap";
		var itmGridId = "#grid2_wrap";

		var reqNo        = $('#ar02InfoForm').find('#reqNo').val();
		var selectedItems = AUIGrid.getSelectedItems(smpGridId);
		var repsItmChkList = [];
		var chkItmGrid = _(AUIGrid.getCheckedRowItems(itmGridId)).pluck('item').map(function(value){
			if(value.dtlItmYn == 'Y'){
				repsItmChkList.push({reqNo:value.reqNo, smpNo:value.smpNo, itmSeq:value.itmSeq, itmGrpSeq:value.itmGrpSeq});
			}
			return {reqNo:value.reqNo, smpNo:value.smpNo, itmSeq:value.itmSeq, itmGrpSeq:value.itmGrpSeq};
		});

		if(fnIsEmpty(reqNo)){
			alert('의뢰정보가 저장되지 않았습니다.');
		}else if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 시료를 선택해주세요.');
		}else if(fnIsEmpty(selectedItems[0].item.smpNo)){
			alert('시료가 저장되지 않았습니다.');
		}else if(chkItmGrid.length == 0){
			alert('선택된 시험항목이 없습니다.');
		}else if(confirm('해당 시험항목을 삭제하시겠습니까.')){
			var tmpLst = [];
			for(var idx in repsItmChkList){
				tmpLst = tmpLst.concat(_(AUIGrid.getGridData(itmGridId)).filter(function(value){
					return !fnIsEmpty(value.itmGrpSeq) && repsItmChkList[idx].itmGrpSeq == value.itmGrpSeq;
				}));
			}
			if(tmpLst.length > 0){
				chkItmGrid = chkItmGrid.concat(tmpLst);
			}
			var result = fnAjaxAction2("/ar01/deleteArItm.lims", JSON.stringify({reqNo:reqNo,itmLst:chkItmGrid}), 'POST');

			if(result.message == 'SUCESS'){
				alert('삭제되었습니다.');
				AUIGrid.removeCheckedRows(itmGridId);

				for(var idx in repsItmChkList){
					AUIGrid.setCheckedRowsByValue(itmGridId, "itmGrpSeq", repsItmChkList[idx].itmGrpSeq);
					AUIGrid.removeCheckedRows(itmGridId);
				}
			}
		}
	});

	//항목저장
	$('#ar02Btn07').click(function() {
		var reqNo        = $('#ar02InfoForm').find('#reqNo').val();
		var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
		if(selectedItems.length > 1 || selectedItems.length == 0){
			alert('한 건의 시료를 선택해주세요.');
		}else{
			itmSave(reqNo, selectedItems[0].item.smpNo, selectedItems[0].item.smpNo);
		}
	});
}

function addSmpsItmsValidation(){
	var saveAt = true;
	var checksSmp = _(AUIGrid.getCheckedRowItems("#grid_wrap")).pluck('item').map(function(value){
		if(fnIsEmpty(value.reqNo) || fnIsEmpty(value.smpNo)){
			saveAt = false;
		}
		return value;
	});

	if(checksSmp.length == 0){
		alert('일괄등록시 한 건 이상의 시료를 체크해주세요.');
	}else if(!saveAt){
		alert('저장되지 않은 시료에 시험항목을 일괄 등록할 수 없습니다.');
	}else if(!confirm("일괄등록시 기 등록된 시험항목이 삭제됩니다. 일괄등록하시겠습니까?")){
		return false;
	}else{
		return true;
	}
	return false;
}

function addItmsValidation(selectedItems){
	if(selectedItems.length > 1 || selectedItems.length == 0){
		alert('한 건의 시료를 선택해주세요.');
	}else if(fnIsEmpty(selectedItems[0].item.reqNo) || fnIsEmpty(selectedItems[0].item.smpNo)){
		alert('시료가 저장되지 않았습니다.');
	}else{
		return true;
	}
	return false;
}
//실험배정저장
function saveReqAssign(){
	if(formValidationCheck("ar02InfoForm")){
		return;
	}

	var reqNoArr = AUIGrid.getColumnDistinctValues("#grid_wrap", "reqNo");
	var reqNoParam = { "reqNoList" : reqNoArr }

	var checkResult = fnAjaxAction2("/ar02/saveReqAssignCheck.lims", JSON.stringify(reqNoParam), 'POST');
	if(checkResult == -1){
		alert("시험항목이 없는 시료가 존재하므로 완료할 수 없습니다.");
		return false;
	}
	if(checkResult == -2){
		alert("시료 정보가 없으므로 완료할 수 없습니다.");
		return false;
	}

//	var gridData = AUIGrid.getGridData("#grid2_wrap");
//	if(gridData.length <= 0) {
//		alert("시험항목이 없어서 완료할 수 없습니다.");
//		return;
//	}

 	var data = $("#ar02InfoForm").serializeFormJSON();
	var reuslt = fnAjaxAction2("/ar02/saveReqAssign.lims", JSON.stringify(data), 'POST');
	if(reuslt.exception){
		alert('저장에 실패했습니다.');
	}else{
		if(reuslt.message == 'SUCESS'){
			alert('저장 되었습니다.');
			$('#subTab_sub1').removeClass("active");
			$('#subTab_sub2').removeClass("active");
			$('#subTab_menu1').click();
		}else{
			alert('하나의 시료에 동일한 시험항목이 들어갈수 없습니다.\n'+reuslt.message);
		}
	}
}
//시험항목 저장
function itmSave(reqNo, smpNo, afterSmpNo){
	var itmGrid = AUIGrid.getGridData("#grid2_wrap");
	itmGrid = _.filter(itmGrid, function(value){
		return !fnIsEmpty(value.smpNo)|| !fnIsEmpty(value.itmCd);
	}).map(function(value){
		value.itmOrder = AUIGrid.rowIdToIndex("#grid2_wrap", value._$uid);
		return value;
	}); //의뢰진행상태

	if(fnIsEmpty(reqNo)){
		alert('의뢰정보가 저장되지 않았습니다.');
	}else if(fnIsEmpty(smpNo)){
		alert('시료가 저장되지 않았습니다.');
	}else if(itmGrid  == 0 ){
		alert('저장할 시험항목이 없습니다.');
	}else{
		var strChngId = '${session.userId}';
		var result = fnAjaxAction2("/ar01/saveArItm.lims", JSON.stringify({reqNo:reqNo, smpNo:smpNo, itmLst:itmGrid, chngId:strChngId}), 'POST');
		var reqFeeType = $('#ar02InfoForm').find('input[name=reqFeeType]:checked').val();
		if(reqFeeType == '2'){
			$('#ar02InfoForm').find('#reqFee').val((fnIsEmpty(result.reqFee))?0:result.reqFee);
		}
		var labDeptCd = '${arReqVO.rceptDeptCd}';
		fn_search_grid_data("/ar01/selectListItm.lims", "#grid2_wrap", {reqNo:reqNo, smpNo:afterSmpNo, labCd:labDeptCd}); // 시료정보 재조회
	}
}
//그리드 첨부파일 팝업
function filePop(param){
	var filePop = new LayerPop('popDiv', '/cm/cm0301P.lims');
	filePop.open($.param(param));
}
//항목추가 팝업반영
function popResultSubmit(returnVal){
	var checked = $("input:checkbox[id='allSmpItmChk']").is(':checked');
	var labDeptCd = '${arReqVO.rceptDeptCd}';
	if(checked) // 일괄등록
		addSmpsItms(returnVal, labDeptCd);
	else // 일반등록
		addItms(returnVal, labDeptCd);
}
//복수 시료 반영
function addSmpsItms(returnVal, labDeptCd){
	var data = {
			smpLst : _(AUIGrid.getCheckedRowItems("#grid_wrap")).pluck('item'),
			itmLst : returnVal,
			labDeptCd : labDeptCd,
			srcMenuCd : '010200'
	};
	//console.log(JSON.stringify(data));

	var result = fnAjaxAction2("/ar01/addSmpsItms.lims", JSON.stringify(data), 'POST');
	if(result == 'success'){
		alert('시험항목이 일괄저장 되었습니다.');
		AUIGrid.setAllCheckedRows("#grid_wrap");
		var reqNo = $('#ar02InfoForm').find('#reqNo').val();
		fn_search_grid_data("/ar01/selectListSmp.lims", "#grid_wrap", {reqNo:reqNo});
		AUIGrid.setGridData("#grid2_wrap", []); // 시험항목 목록 초기화
	}
}
//단일 시료 반영
function addItms(returnVal, labDeptCd){
	var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
	var itmGridId = "#grid2_wrap";
	var itmGrid = AUIGrid.getGridData(itmGridId);

	if(itmGrid.length > 0){
		AUIGrid.addRow(itmGridId, _(returnVal).map(function(value){
			value.smpNo = selectedItems[0].item.smpNo;
			value.labCd = labDeptCd;
			value.fileId = '';
			return value;
		}), 'last');
	}else{
		AUIGrid.setGridData(itmGridId, _(returnVal).map(function(value){
			value.smpNo = selectedItems[0].item.smpNo;
			value.labCd = labDeptCd;
			value.fileId = '';
			return value;
		}));
	}
}
function initFile(divId, fileId){
	var json = fnAjaxAction("/selectFileList.lims", {fileId:fileId});
	var html = "";
	if(json != null && json.length > 0){
		for(var idx in json){
			var fileIdx = Number(idx) + 1;
			html += "<a href='/downLoadFile.lims?fileId="+json[idx].fileId+"&fileSeq="+json[idx].fileSeq+"' download>";
			html += fileIdx+". "+json[idx].fileNm+"<br>";
			html += "</a>";
		}
		$('#'+divId).html(html);
	}
}
function smpLayout(smpVal){
	/*
	 * 가공식품					L05001
     *   농산물					L05002
	 *	  수산물					L05003
	 *	  축산물					L05004
	 * 가공식품(유통/소비) 		L05005
	 *	가공식품(품질유지기한)	L05006
	 * 축산물(유통/소비)			L05007
	 */
	const girdId = "#grid_wrap";
	const changeableTargetColumnName = 'shlifeDt';
	const columnNameAccordingToCodeMap = new Map();
	columnNameAccordingToCodeMap.set("L05001", "유통기한");
	columnNameAccordingToCodeMap.set("L05002", "유통기한");
	columnNameAccordingToCodeMap.set("L05003", "유통기한");
	columnNameAccordingToCodeMap.set("L05004", "유통기한");
	columnNameAccordingToCodeMap.set("L05005", "유통/소비기한");
	columnNameAccordingToCodeMap.set("L05006", "품질유지기한");
	columnNameAccordingToCodeMap.set("L05007", "유통/소비기한");
    columnNameAccordingToCodeMap.set("L05008", "소비기한");
    columnNameAccordingToCodeMap.set("L05009", "소비기한");

	determinColumnNameMatcheCommonCode(girdId, smpVal, changeableTargetColumnName, columnNameAccordingToCodeMap);

	var columnListWithCodeMap = new Map();
	const allChangeableColumn = ["prdlstNm","pBrandMstNm", "pBrandMstPop","shlifeDt","packDt","pItemMnftNo","pLabelReqYn",
	                             			 "lmFileId", "fFarmPlantNm", "fMkerNm","fEcoYn","fTrtmtCrtfcNo","fMakerCrtfcNo", "mFarmFishNm", "aPrcplantNm", "aSlthuNm", "aIdntfcNo"];

	columnListWithCodeMap.set( "L05001", ["prdlstNm","pBrandMstNm", "pBrandMstPop","shlifeDt","packDt","pItemMnftNo","pLabelReqYn","lmFileId"]);
	columnListWithCodeMap.set( "L05002", ["fFarmPlantNm", "fMkerNm","fEcoYn","fTrtmtCrtfcNo","fMakerCrtfcNo"]);
	columnListWithCodeMap.set( "L05003", ["mFarmFishNm"]);
	columnListWithCodeMap.set( "L05004", ["aPrcplantNm", "aSlthuNm", "shlifeDt","packDt", "aIdntfcNo","fEcoYn", "fTrtmtCrtfcNo","fMakerCrtfcNo"]);
	columnListWithCodeMap.set( "L05005", ["prdlstNm","pBrandMstNm", "pBrandMstPop","shlifeDt","packDt","pItemMnftNo","pLabelReqYn","lmFileId"]);
	columnListWithCodeMap.set( "L05006", ["prdlstNm","pBrandMstNm", "pBrandMstPop","shlifeDt","packDt","pItemMnftNo","pLabelReqYn","lmFileId"]);
	columnListWithCodeMap.set( "L05007", ["aPrcplantNm", "aSlthuNm", "shlifeDt","packDt", "aIdntfcNo","fEcoYn", "fTrtmtCrtfcNo","fMakerCrtfcNo"]);
    columnListWithCodeMap.set("L05008", ["prdlstNm", "prdlstImg", "pBrandMstNm", "pBrandMstImg", "pBrandMstPop", "shlifeDt", "packDt", "pItemMnftNo", "pLabelReqYn", "lmFileId"]);
    columnListWithCodeMap.set("L05009", ["aPrcplantNm", "aSlthuNm", "shlifeDt", "packDt", "aIdntfcNo", "fEcoYn", "fTrtmtCrtfcNo", "fMakerCrtfcNo"]);

	AUIGrid.hideColumnByDataField(girdId, allChangeableColumn);
	AUIGrid.showColumnByDataField(girdId, columnListWithCodeMap.get(smpVal) );
}

function determinColumnNameMatcheCommonCode(girdId, smpVal, targetColumnName, targetMap){
	// targetColumnName 인덱스 찾고
	const targetColumnIndex = AUIGrid.getColumnIndexByDataField(girdId, targetColumnName);
	// 해당하는 인덱스에 컬럼 이름 변경
	AUIGrid.setColumnProp(girdId, targetColumnIndex, { headerText : targetMap.get(smpVal)} );
}
</script>
<div id="subWrap">

	<article class="subConStit">
		<h6>의뢰정보</h6>
		<div class="tbBtnBox">
			<button type="button"  id="ar02Btn02" class="tbBtn">접수취소</button>
			<button type="button"  id="ar02Btn01" class="tbBtn">항목설정완료</button>

		</div>
	</article>

	<form id="ar02InfoForm" name="ar02InfoForm" onsubmit="return false;">
		<input type="hidden" id="reqNo" name="reqNo" value="<c:out value='${arReqVO.reqNo}'/>" />
		<input type="hidden" id="reqState" name="reqState" value="<c:out value='${arReqVO.reqState}'/>" />
		<input type="hidden" id="rceptDeptCd" name="rceptDeptCd" value="<c:out value='${arReqVO.rceptDeptCd}'/>" />

		<input type="hidden" id="fileId" name="fileId" value="${arReqVO.fileId}" >
		<input type="hidden" id="fileSe" name="fileSe" value="AR01">

	<table class="tb02 mgT10 mgB20">
		<tr>
			<th class="wd12p">제목</th>
			<td colspan="3">
				<c:out value='${arReqVO.reqTitle}'/>
			</td>
			<th class="wd12p">의뢰번호</th>
			<td>
				<c:out value='${arReqVO.reqNo}'/>
			</td>
			<th class="wd14p">의뢰일자</th>
			<td>
				<c:out value='${arReqVO.reqDt}'/>
			</td>
		</tr>
		<tr>
			<th class="wd10p">의뢰부서</th>
			<td colspan="2" class="wd12p">
				<c:out value='${arReqVO.reqDeptNm}'/> <c:out value='${arReqVO.reqUserNm}'/>
			</td>
			<th>참조부서</th>
			<td colspan="4" class="wd12p">
				<span>
					<c:out value='${arReqVO.refDept1Nm}'/> <c:out value='${arReqVO.refUser1Nm}'/> &nbsp;&nbsp;&nbsp;
					<c:out value='${arReqVO.refDept2Nm}'/> <c:out value='${arReqVO.refUser2Nm}'/>
				</span>
			</td>
		</tr>
		<tr>
			<th>의뢰업체명</th>
			<td>
				<c:out value='${arReqVO.entpNm}'/>
			</td>
			<th>담당자명</th>
			<td>
				<c:out value='${arReqVO.entpChrg}'/>
			</td>
			<th>대표자명</th>
			<td>
				<c:out value='${arReqVO.entpCeo}'/>
			</td>
			<th>영업허가/신고번호</th>
			<td>
				<c:out value='${arReqVO.entpRegNo}'/>
			</td>

		</tr>
		<tr>
			<th class="wd12p">연락처</th>
			<td class="wd12p">
				<c:out value='${arReqVO.entpChrgTel}'/>
			</td>
			<th class="wd12p">업체전화번호</th>
			<td>
				<c:out value='${arReqVO.entpTel}'/>
			</td>
			<th class="wd12p">업체FAX</th>
			<td>
				<c:out value='${arReqVO.entpFax}'/>
			</td>
			<th class="wd12p">업체소재지</th>
			<td>
				<c:out value='${arReqVO.entpAddr}'/>
			</td>
		</tr>
	</table>

	<article class="subConStit">
		<h6>의뢰 내용</h6>
	</article>

	<table class="tb02 mgT10 mgB20">
		<tr>
			<th class="wd10p">의뢰구분</th>
			<td class="wd18p">
				<c:out value='${arReqVO.reqSe1Nm}'/>
				<c:out value='${arReqVO.reqSe2Nm}'/>
				<c:out value='${arReqVO.reqSe3Nm}'/>
			</td>
			<th class="wd12p">클레임</th>
			<td class="wd12p">
				<c:out value='${arReqVO.complainNm}'/>
			</td>
			<th class="wd10p">재검</th>
			<td class="wd12p">
				<c:out value='${arReqVO.reReqNm}'/>
			</td>
			<th class="wd12p">성적서양식</th>
			<td>
				<c:out value='${arReqVO.reportSeNm}'/>
			</td>
		</tr>
		<tr>
			<th>온도</th>
			<td>
				<c:out value='${arReqVO.tprt}'/>
			</td>
			<th>운반상태</th>
			<td>
				<c:out value='${arReqVO.trsptStateNm}'/>
			</td>
			<th>시료 도착일</th>
			<td>
				<c:out value='${arReqVO.sampleArivDt}'/>
			</td>
			<th>처리기한</th>
			<td>
				<c:out value='${arReqVO.deadlineDt}'/>
			</td>
		</tr>
		<tr>
			<th>시험항목</th>
			<td>
				<label id="itmCnt">
					<c:if test="${arReqVO.itmCnt > 0}"> <c:out value='${arReqVO.itmCnt}'/> 항목</c:if>
				</label>
			</td>
			<th>시료수</th>
			<td>
				<input type="hidden" id="smpCnt" name="smpCnt" value="<c:out value='${arReqVO.smpCnt}'/>">
				<c:if test="${arReqVO.smpCnt > 0}"> <c:out value='${arReqVO.smpCnt}'/> 개</c:if>
			</td>
			<th>합계금액</th>
			<td>
				<c:out value='${arReqVO.reqFee}'/> 원
			</td>
			<th>수수료 납입</th>
			<td>
				<c:out value='${arReqVO.reqFeeSeNm}'/>
			</td>
		</tr>

		<tr>
			<th>품질책임자</th>
			<td colspan="3">
				<label><c:out value='${arReqVO.qultNm}'/></label>
			</td>
			<th>점 담당</th>
			<td>
				<label><c:out value='${arReqVO.brofcNm}'/></label>
			</td>
			<th>접수자</th>
			<td>
				<label><c:out value='${arReqVO.rceptUserNm}'/></label>
			</td>
		</tr>

		<c:forEach var="labDept" items="${arReqVO.labLst}" varStatus="status">
			<c:if test="${!empty labDept.labState}">
				<tr>
					<th>접수부서</th>
					<td>
						<c:if test="${labDept.labCd eq arReqVO.rceptDeptCd}">
							<input type="hidden" id="recptDept${status.index}" name="recptDept" value="<c:out value='${labDept.labDeptCd}'/>" />
						</c:if>
						<label><c:out value='${labDept.labDeptNm}'/></label>
					</td>
					<th class="ensTh">기술책임자</th>
					<td>
						<c:if test="${labDept.labCd eq arReqVO.rceptDeptCd}">
							<select id="skilId" name="skilId" class="inputCheck wd90">
								<option value="">선택</option>
								<c:forEach var="scrInfoLst" items="${arReqVO.scrInfoLst}" varStatus="status">
									<option value="<c:out value='${scrInfoLst.userId}'/>" <c:if test="${scrInfoLst.userId == labDept.skilId}"> selected="selected"</c:if>>
										<label><c:out value='${scrInfoLst.userNm}'/></label>
									</option>
								</c:forEach>
							</select>
						</c:if>
						<c:if test="${!(labDept.labCd eq arReqVO.rceptDeptCd)}">
							<c:out value='${labDept.skilNm}'/>
						</c:if>
					</td>
					<th>진행상황</th>
					<td>
						<c:out value='${labDept.labStateNm}'/>
					</td>
					<th>확인일시</th>
					<td>
						<c:out value='${labDept.skilCnfmDate}'/>
					</td>
				</tr>
			</c:if>
		</c:forEach>
		<tr>
			<th>특이사항</th>
			<td colspan="8">
				<textarea id="spclCmt" name="spclCmt"><c:out value='${arReqVO.spclCmt}'/></textarea>
			</td>
		</tr>
		<tr>
			<th>첨부파일</th>
			<td colspan="8">
				<div id="fileManageDiv"></div>
			</td>
		</tr>
	</table>

	</form>

	<article class="subConStit">
		<h6>시료정보</h6>
	</article>

	<div id="grid_wrap" class="gridResize"></div>

	<article class="subConStit">
		<h6>시험항목</h6>
		<div class="tbBtnBox">
			<input type="checkbox" id="allSmpItmChk" name="allSmpItmChk" > 일괄등록
			<button type="button"  id="ar02Btn03" class="tbBtn">기준적용</button>
			<button type="button"  id="ar02Btn05" class="tbBtn">추가</button>
			<button type="button"  id="ar02Btn06" class="tbBtn">삭제</button>
			<button type="button"  id="ar02Btn07" class="tbBtn">저장</button>
		</div>
	</article>

	<div id="grid2_wrap" class="gridResize"></div>
	<div id="popDiv"></div>

</div>