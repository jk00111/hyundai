<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
$(function () {
	initGridSc0401IL();
	initGridSc0401IR();
	initBtnSc0401I();

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', null);
	$("#saveForm").find("#viewRole").val(returnValue.viewRole);
	//해당점 콤보 셋팅
	jsonComboForm("brofcSel", "${sc04VO.brofc}", "NON", "saveForm", returnValue.nbrofcLst); //점

	if(!fnIsEmpty('${sc04VO.brofc}'))
		$('#saveForm').find('#brofc').val('${sc04VO.brofc}');

	//달력
	fnDatePickerImg("diaryChckDt");

	//점검일자 잠금
	if(!fnIsEmpty('${sc04VO.diaryChckDt}'))
		$('#diaryChckDt').datepicker("option", "disabled", true);

	//권한이 10이하인 사람들
	if(!fnIsEmpty(returnValue.viewRole) && parseInt(returnValue.viewRole) < 10)
		$('#saveForm').find('#brofcSel').prop('disabled',false);

	//오른쪽 그리드 조회
	if(!fnIsEmpty($('#tprtMsrIdx').val()))
		searchGridSc0401IR("#grid_sc0401IR");

	//왼쪽 그리드 조회
	if(!fnIsEmpty($('#brofc').val()))
		searchGridSc0401IL("#grid_sc0401IL");

	//해당점 change 이벤트
	$('#saveForm').find('#brofcSel').change(function(e) {
		$('#saveForm').find('#brofc').val($('#saveForm').find('#brofcSel option:selected').val());
		searchGridSc0401IL("#grid_sc0401IL");
	});

	//버튼 재사용, 수정
	if(fnIsEmpty($('#tprtMsrIdx').val())) {
		$('#sc0401IBtn01').hide();
		$('#sc0401IBtn05').hide();
		//edit
		AUIGrid.setProperty("#grid_sc0401IR", "editable" , true);
	} else {
		var auth = false;
		if('${sc04VO.createId}' == '${session.userId}' || '${session.labSeYn}' == 'Y')
			auth = true;
		//디테일 버전
		$('#subWrap').viewMode({
			mode:'view', 	//edit, view
			auth:auth 		//수정버튼 권한
		});
	}
});
function searchGridSc0401IR (grid) {
	fn_search_grid("sc/selectSc0401IDetailList.hdwp", "saveForm", grid);
}
function searchGridSc0401IL (grid) {
	var param = $('#saveForm').serializeFormJSON();
	param.brandNm = $("#searchForm").find("#brandNm").val();
	fn_search_grid_data("sc/selectSc0301IBrandList.hdwp", grid, param);

	settingLeftGrid(grid);
}
//왼쪽에 중복데이터 제외한 데이터 셋팅
function settingLeftGrid (grid) {
	//오른쪽에 list 가져오기
	var itemsR = AUIGrid.getGridData("#grid_sc0401IR");
	//왼쪽 list가져오기
	var itemsL = AUIGrid.getGridData(grid);
	AUIGrid.setGridData("#grid_sc0401IL", uniqueAdd(itemsL, itemsR, "brandMstCd"));
}
function initGridSc0401IL() {
	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		width : "5%",
		visible : false
	},{
		dataField : "brandTeamSe",
		headerText : "브랜드팀구분코드",
		visible : false
	},{
		dataField : "brandTeamNm",
		headerText : "구분",
		width : "30%"
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		width : 200,
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		width : "40%",
		style : "tbLft",
		visible : false
	}];

	var auiGridProps = {
		selectionMode : "multipleRows",
		showRowCheckColumn : true,
		showRowNumColumn : false,
		softRemoveRowMode : false,
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0401IL")-110,
	}

	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0401IL", columnLayout, auiGridProps);
}
function initGridSc0401IR () {
	var jdgValList =  fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P24"});
	var columnLayout = [{
		dataField : "brandMstCd",
		headerText : "브랜드마스터코드",
		editable: false,
		width : "5%",
		visible : false
	},{
		dataField : "brandCd",
		headerText : "브랜드코드",
		visible : false
	},{
		dataField : "brandNm",
		headerText : "브랜드명",
		editable: false,
		style : "tbLft"
	},{
		dataField : "banKndNm",
		headerText : "영업신고",
		editable: false,
		visible : false
	},{
		dataField : "jdgSe",
		headerText : "적/부",
		width : 50,
		editable: false,
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			return gridComboLabel(jdgValList, value);
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			if(value == "P24001") {
				return "my-cell-style2";
			}
			return "my-cell-style1";
		}
	},{
		headerText : "냉장기준",
		children:[{
			dataField : "rfgaMinSpec",
			headerText : "MIN",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfgaMaxSpec",
			headerText : "MAX",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉장고",
		children:[{
			dataField : "rfga01",
			headerText : "01",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga02",
			headerText : "02",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga03",
			headerText : "03",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga04",
			headerText : "04",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga05",
			headerText : "05",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga06",
			headerText : "06",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga07",
			headerText : "07",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga08",
			headerText : "08",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga09",
			headerText : "09",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "rfga10",
			headerText : "10",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, "rfga");
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleRfgaVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉동기준",
		children:[{
			dataField : "frezMinSpec",
			headerText : "MIN",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frezMaxSpec",
			headerText : "MAX",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		}]
	},{
		headerText : "냉동고",
		children:[{
			dataField : "frez01",
			headerText : "01",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez02",
			headerText : "02",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez03",
			headerText : "03",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez04",
			headerText : "04",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez05",
			headerText : "05",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez06",
			headerText : "06",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez07",
			headerText : "07",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez08",
			headerText : "08",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez09",
			headerText : "09",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "frez10",
			headerText : "10",
			width : 40,
			editRenderer : {
				type : "InputEditRenderer",
				// 에디팅 유효성 검사
				validator : function(oldValue, newValue, rowItem) {
					return validationNum(oldValue, newValue, rowItem, 'frez');
				}
			},
			styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return styleFrezVal(item, value);
			},
			labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
				return fnLabel(value);
			}
		},{
			dataField : "etc",
			headerText : "비고",
			width : 100
		}]
	}];

	var auiGridProps = {
			selectionMode : "multipleCells",
			enableSorting : true,
			showRowNumColumn : true,
			rowNumHeaderText:"번호",
			showRowCheckColumn : true,
			showStateColumn : true,
			softRemoveRowMode : false,
			fixedColumnCount : 3,
			noDataMessage:"표시할 내용이 없습니다.",
			height:gridHeight("grid_sc0401IL")-65
	};
	AUIGrid.create("#grid_sc0401IR", columnLayout, auiGridProps);

	// 에디팅 정상 종료 이벤트 바인딩
	AUIGrid.bind("#grid_sc0401IR", "cellEditEnd", auiCellEditingHandler);

	if(fnIsEmpty($('#tprtMsrIdx').val()) && '${session.labSeYn}' == 'Y') {
		//추가, 삭제
		AUIGrid.bind("#grid_sc0401IR", "addRow", auiAddRowHandler);
		AUIGrid.bind("#grid_sc0401IR", "removeRow", auiRemoveRowHandler);
	}
}
function fnLabel(value) {
	if(fnIsEmpty($.trim(value)))
		return value;
	else
		return parseInt(value).toFixed(1);
}
//냉장실 부적합 style
function styleRfgaVal(item, value) {
	var min = parseFloat(item.rfgaMinSpec);
	var max = parseFloat(item.rfgaMaxSpec);
	var val = parseFloat(value);
	if(!isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val >= min && val <= max)
			return "my-cell-style2";
	}
	return "my-cell-style1";
}
//냉동실 부적합 style
function styleFrezVal(item, value) {
	var min = parseFloat(item.frezMinSpec);
	var max = parseFloat(item.frezMaxSpec);
	var val = parseFloat(value);
	if(!isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val <= min && val >= max)
			return "my-cell-style2";
	} else if (!isNaN(min) && isNaN(max) && !isNaN(val)) {
		if(val <= min)
			return "my-cell-style2";
	} else if (isNaN(min) && !isNaN(max) && !isNaN(val)) {
		if(val >= max)
			return "my-cell-style2";
	}
	return "my-cell-style1";
}
//행 추가 이벤트 핸들러
function auiAddRowHandler(event) {
	$('#saveForm').find('#brofcSel').attr("disabled", true);
}
// 행 삭제 이벤트 핸들러
function auiRemoveRowHandler(event) {
	var itemsR = AUIGrid.getGridData("#grid_sc0401IR");
	if(itemsR.length > 0)
		$('#saveForm').find('#brofcSel').attr("disabled", true);
	else
		$('#saveForm').find('#brofcSel').attr("disabled", false);
}
function validationNum(oldValue, newValue, rowItem, type) {
	//엔터, 행바꿈, 왼쪽오른쪽 공백 제거
	newValue = newValue.replace(/[\r|\n|\s+|\s+$]/g,"");
	if(type == 'frez' || type == 'rfga') {
		if(fnIsEmpty(newValue))
			return {"validate" : true};
	}
	var isValid = false;
	var result_matcher = /^[-]?\d+(?:[.]\d+)?$/;
	if(result_matcher.test(newValue)) {
		isValid = true;
	}
	// 리턴값은 Object 이며 validate 의 값이 true 라면 패스, false 라면 message 를 띄움
	return {"validate" : isValid, "message"  : "숫자를 입력하세요." };
}
function auiCellEditingHandler(event) {
	if(event.type == "cellEditEnd") {
		//rfga0~5 frez0~5 ,
		// 23-02-16 요청사항 추가  1~10 ,rfga01~10 frez01~10
		var cntR = 0;
		var cntF = 0;
		var checkCnt = ['01','02','03','04','05','06','07','08','09','10'];
		for(var i in checkCnt)
			if(isNaN(parseFloat(eval("event.item.rfga" + checkCnt[i]))))
				cntR++;
		for(var i in checkCnt)
			if(isNaN(parseFloat(eval("event.item.frez" + checkCnt[i]))))
				cntF++;
		if(cntR == 5 && cntF == 5) {
			event.item.jdgSe = ""; //판정 없음
			AUIGrid.updateRow("#grid_sc0401IR", event.item, event.rowIndex);
			//alert("냉장고, 냉동고의 온도를 입력해 주세요.");
		} else
			jdgSeResult (event, checkCnt);
	}
}
//판정
function jdgSeResult (event, checkCnt) {
	var type = ["rfga", "frez"];
	for(var k in type) {
		var minSpec = parseFloat(eval("event.item." + type[k] + "MinSpec"));
		var maxSpec = parseFloat(eval("event.item." + type[k] + "MaxSpec"));
		var jdgSe = "P24001"; //부적합
		if(!isNaN(minSpec) && !isNaN(maxSpec)) {
			//냉장고 1~5까지 온도중 하나라도 부합되지 않으면 부적합
			for (var i in checkCnt) {
				var checkVal = parseFloat(eval("event.item." + type[k] + checkCnt[i]));
				if(!isNaN(checkVal)) {
					if(type[k] == "rfga") {
						if(minSpec > checkVal || checkVal > maxSpec) {
							jdgSe = "P24002";
							break;
						}
					} else {
						if(minSpec < checkVal || checkVal < maxSpec) {
							jdgSe = "P24002";
							break;
						}
					}
				}
			}
		} else if(!isNaN(minSpec) && isNaN(maxSpec)) {
			for (var i in checkCnt) {
				var checkVal = parseFloat(eval("event.item." + type[k] + checkCnt[i]));
				if(!isNaN(checkVal)) {
					if(type[k] == "rfga") {
						if(minSpec > checkVal) {
							jdgSe = "P24002";
							break;
						}
					} else {
						if(minSpec < checkVal) {
							jdgSe = "P24002";
							break;
						}
					}
				}
			}
		} else if(isNaN(minSpec) && !isNaN(maxSpec)) {
			for (var i in checkCnt) {
				var checkVal = parseFloat(eval("event.item." + type[k] + checkCnt[i]));
				if(!isNaN(checkVal)) {
					if(type[k] == "rfga") {
						if(checkVal > maxSpec) {
							jdgSe = "P24002";
							break;
						}
					} else {
						if(checkVal < maxSpec) {
							jdgSe = "P24002";
							break;
						}
					}
				}
			}
		}
		if(jdgSe == "P24002")
			break;
	}
	event.item.jdgSe = jdgSe;
	AUIGrid.updateRow("#grid_sc0401IR", event.item, event.rowIndex);
}
function initBtnSc0401I() {
	$('#sc0401IBtn02').click(function(){
		searchGridSc0401IL("#grid_sc0401IL");
	});
	$('#sc0401IBtn03').click(function(){
		//master data
		var data = $("#saveForm").serializeFormJSON();

		//DB다녀오기.
		if(fnIsEmpty($('#tprtMsrIdx').val())) {
			var sc0401Check = fnAjaxAction("sc/sc0401ICheckSave.hdwp", data);
			if(!sc0401Check){
				alert("같은 일자의 온도측정이 이미 등록되었습니다.");
				return;
			}
		}
		//validation check
		if(formValidationCheck("saveForm"))
    		return;

		//오른쪽 선택 품목 전체 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0401IR");
		if(itemsR.length > 0) {
			//수정, 삭제, 추가 아이템들 얻기
			var addedRowItems = AUIGrid.getAddedRowItems("#grid_sc0401IR");
			var editedRowItems = AUIGrid.getEditedRowItems("#grid_sc0401IR");
			var removedRowItems = AUIGrid.getRemovedItems("#grid_sc0401IR");

			if(addedRowItems.length > 0)
				data.addGridList = addedRowItems;
			if(editedRowItems.length > 0)
				data.updateGridList = editedRowItems;
			if(removedRowItems.length > 0)
				data.delGridList = removedRowItems;
			data.saveType = "CUD";
		} else {
			//key값조차 없으면
			if(fnIsEmpty($('#tprtMsrIdx').val())) {
				alert("산가측정된 데이터가 없습니다. 브랜드를 선택 후 산가측정을 먼저 해주세요.");
				return;
			}
			data.saveType = "noData";
		}
		data.userId = '${session.userId}';
		if(!confirm("저장하시겠습니까?"))
			return;
		var saveType = fnAjaxAction2("sc/sc0401ISave.hdwp",JSON.stringify(data),'POST');
		if(Math.abs(saveType) > 0) {
   			alert('저장이 완료되었습니다.');
   			//다시 목록으로..
			$('#sc0401IBtn04').click();
		} else if(Math.abs(saveType) == 0) {
			$('#tprtMsrIdx').val("");
			alert($('#diaryChckDt').val()+"의 모든 온도측정이 삭제되었습니다.");
			//다시 목록으로..
			$('#sc0401IBtn04').click();
		}
	});
	$('#rightSc0401IBtn').click(function(){
		//오른쪽
		moveBtn('right');
	});
	$('#leftc0401IBtn').click(function(){
		//왼쪽
		moveBtn('left');
	});
	//다시 목록으로..
	$('#sc0401IBtn04').click(function(){
		fnViewPage('sc/sc04.hdwp', 'sc0401IDiv', {saveType:"saveSearch"});
	});
	//재사용
	$('#sc0401IBtn01').click(function(){
		//오른쪽에 그리드 가져오기
		var itemsR = AUIGrid.getGridData("#grid_sc0401IR");
		for(var i in itemsR) {
			itemsR[i].rfga01 = "";
			itemsR[i].rfga02 = "";
			itemsR[i].rfga03 = "";
			itemsR[i].rfga04 = "";
			itemsR[i].rfga05 = "";
			itemsR[i].rfga06 = "";
			itemsR[i].rfga07 = "";
			itemsR[i].rfga08 = "";
			itemsR[i].rfga09 = "";
			itemsR[i].rfga10 = "";
			itemsR[i].frez01 = "";
			itemsR[i].frez02 = "";
			itemsR[i].frez03 = "";
			itemsR[i].frez04 = "";
			itemsR[i].frez05 = "";
			itemsR[i].frez06 = "";
			itemsR[i].frez07 = "";
			itemsR[i].frez08 = "";
			itemsR[i].frez09 = "";
			itemsR[i].frez10 = "";
			itemsR[i].etc = "";
			itemsR[i].jdgSe = "";

			AUIGrid.removeRow("#grid_sc0401IR", i);
			AUIGrid.addRow("#grid_sc0401IR", itemsR[i], i);
		}
		if(!fnIsEmpty($('#tprtMsrIdx').val())) {
			//점검일자 풀어줌
			$('#diaryChckDt').datepicker("option", "disabled", false);
			//key값 지우기.. 재사용 할꺼니까..
			$('#tprtMsrIdx').val("");
		}
	});
	//수정버튼 클릭
	$('#sc0401IBtn05').click(function(){
		//edit
		AUIGrid.setProperty("#grid_sc0401IR", "editable" , true);
		$('#subWrap').viewMode({
			mode:'edit', 	//edit, view
		});
	});
	//브랜드 명 검색조회
	$('#sc0401IBtn06').click(function(){
		searchGridSc0401IL("#grid_sc0401IL");
	});
}
function moveBtn (type) {
	var lGrid = "#grid_sc0401IL";
	var rGrid = "#grid_sc0401IR";
	switch (type) {
	case 'right':
		//왼쪽 체크된 리스트들 가져옴
		var checkedItemsL = AUIGrid.getCheckedRowItems(lGrid);
		var r_data = [];
		var cnt = 0;
		if(checkedItemsL.length > 0) {
			var itemsR = AUIGrid.getGridData(rGrid);

			for(var i in checkedItemsL) {
				checkedItemsL[i].item.rfgaMinSpec = '0';
				checkedItemsL[i].item.rfgaMaxSpec = '10';
				checkedItemsL[i].item.frezMinSpec = '-18';
				r_data[cnt++] = checkedItemsL[i].item;
			}

			//오른쪽 Grid에 붙여 넣기
			AUIGrid.addRow(rGrid, uniqueAdd(r_data, itemsR, "brandMstCd"), 'last');
			cnt = checkedItemsL.length - r_data.length;
			if(cnt > 0)
				alert("이미 등록된 품목은 자동 제외됩니다. 중복 [" + cnt + "]건");
		} else
			alert("선택된 브랜드가 없습니다.");
		AUIGrid.removeCheckedRows(lGrid);
		break;
	default:
		// 추가된 행 아이템들(배열)
		//선택된 제품들 가져와서 왼쪽에 붙여넣기
		var checkedItemsR = AUIGrid.getCheckedRowItems(rGrid);
		if(checkedItemsR.length > 0) {
			var r_data = [];
			var cnt = 0;
			for(var i in checkedItemsR)
				r_data[cnt++] = checkedItemsR[i].item;

			var itemsL = AUIGrid.getGridData(lGrid);
			AUIGrid.addRow(lGrid, uniqueAdd(r_data, itemsL, "brandMstCd"), 'last');
			//오른쪽 그리드에 선택된 제품들 제거
			AUIGrid.removeCheckedRows(rGrid);
		} else
			alert("선택된 브랜드가 없습니다.");
		break;
	}
}
</script>
<div id="sc0401IDiv">
	<div id="subWrap">
		<article class="subConStit">
		<h6>온도측정 상세</h6>
		<div class="tbBtnBox">
			<button type="button" id="sc0401IBtn01" class="tbBtn">재사용</button>
		</div>
		</article>
		<form id="saveForm">
			<!-- key -->
			<input type="hidden" id="tprtMsrIdx" name="tprtMsrIdx" value="${sc04VO.tprtMsrIdx}"/>
			<!-- 권한 정보 -->
			<input type="hidden" id="viewRole" name="viewRole"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
			    <th class="ensTh">해당점</th>
			    <td>
			    	<select name="brofcSel" id="brofcSel" class="wd140 anAble" disabled="disabled"></select>
			    	<input type="hidden" name="brofc" id="brofc" class="inputCheck"/>
			    </td>
			    <th class="ensTh">점검자</th>
			    <td>
			    	<c:if test="${sc04VO.diaryChckId == null or sc04VO.diaryChckId == ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${session.userId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${session.userNm}" readonly="readonly"/>
			    	</c:if>
			    	<c:if test="${sc04VO.diaryChckId != null and sc04VO.diaryChckId != ''}">
				       	<input type="hidden" id="diaryChckId" name="diaryChckId" class="wd100 inputCheck" value="${sc04VO.diaryChckId}" readonly="readonly"/>
			    		<input type="text" id="diaryChckNm" name="diaryChckNm" class="wd170" value="${sc04VO.diaryChckNm}" readonly="readonly"/>
			    	</c:if>
			    </td>
			    <th class="ensTh">점검일자</th>
			    <td>
			 	   <div id="dateBox" class="dateBox"><input type="text" id="diaryChckDt" name="diaryChckDt" class="wd120 inputCheck" readonly="readonly" value="${sc04VO.diaryChckDt}" /></div>
			    </td>
			   	</tr>
			</table>
		</form>

		<article>
			<form id="searchForm" name="searchForm" onsubmit="return false;">
				<div id="leftAppr" class="w30p" style="width: 30% !important;">
					<table class="tb02 mgT5 mgB5">
						<tr>
					    <th class="wd25p">브랜드명</th>
					    <td>
					    <input type="text" id="brandNm" name="brandNm" class="wd60p"/>
					    <button type="button" id="sc0401IBtn06" class="tbBtn">찾기</button>
						</td>
					  	</tr>
					</table>
					<div id="grid_sc0401IL" class="w100p gridResize"></div>
				</div>
			</form>
			<div class="w5p" style="width: 6% !important; text-align:center; position:relative; margin-top:200px;">
				<div id="tbBtnBox">
					<div>
						<button id="rightSc0401IBtn" class="raBtn raBtn10">></button>
					</div>
					<br>
					<div>
						<button id="leftc0401IBtn" class="raBtn raBtn10" title="삭제"><</button>
					</div>
				</div>
			</div>

			<div class="w65p" style="width: 64% !important; float:right;">
				<div id="grid_sc0401IR" class="mgT5 w100p gridResize"></div>

				<article class="subConStit">
					<div class="tbBtnBox mgT10">
						<button type="button" id="sc0401IBtn05" class="tbBtn">수정</button>
						<button type="button" id="sc0401IBtn03" class="tbBtn">저장</button>
						<button type="button" id="sc0401IBtn04" class="tbBtn">목록</button>
					</div>
				</article>
			</div>
		</article>
	</div>
</div>

