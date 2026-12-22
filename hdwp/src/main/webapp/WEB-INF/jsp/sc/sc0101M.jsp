<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
.gd_w45p { width:45%; float:left; }
.gd_w45p:last-child { float:right; }
.gd_w45p table { width:100%; }
.w10p { width:10%; float:left; text-align:center; margin-top:140px; }
</style>
<link rel="stylesheet" media="all" type="text/css" href="<c:url value='/css/common/sub.css'/>" />
<!-- 파일업로드  -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
let _banKndLst = '';
let _chekTyCdLst = '';
let _brofcLst = ''; //B : 기본, C : 변경됨
let _changeColLayloutFlag = '';
$(document).ready(function() {
	//var myGridID02;
	//var myGridID03;
	//점명 콤보
	var startBrofc = "${session.brofc}";
	var startDate1 = fnGetToday(1, 0);
	var startDate2 = fnGetToday(0, 0);
	var banKndLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P07"});//영업의 종류
	var startBrandTeam = "ALL"

	_banKndLst = banKndLst;

	if('${sc01VO.saveType}' === 'saveSearchD') {
		startBrofc = '${sc01VO.brofc}';
		startDate1 = '${sc01VO.chekDt1}';
		startDate2 = '${sc01VO.chekDt2}';
	}
	//점검유형코드
	const BRAND_TEAM_DIV_BY_ROLE_NO = {
		BABY :
			{
				// 유아휴게실 권한
				roleNo : 6,
				list : [
		        		 {  code : 'P06017',
		        			 codeName : '유아휴게실'
						 }
				]
			},
		JASMONE :
			{
				// 자스민 권한
				roleNo : 7,
					list : [
			        		 {  code : 'P06018',
			        			 codeName : '자스민'
							 }
					]
			},
            ALL : {
                roleNo: 8,
            },
			OTHER_LAYER_BABY_DUPLICATION :
			{
				// 타층 + 유아휴게실 - 중복권한
				roleNo : 9,
				list : [
		        		 {  code : 'P06009',
		        			 codeName : '타층'
						 },
		        		 {  code : 'P06017',
							 codeName : '유아휴게실'
						 }
				]
			},
			FOOD :
			{
				// 식품팀 권한
				roleNo : 17,
				exceptList : [
				        		 'P06017'
				              ]
			},
			OTHER_LAYER :
			{
				// 타층 권한
				roleNo : 21,
				list : [
		        		 {  code : 'P06009',
		        			 codeName : '타층'
						 }
				]
			},
	};

	let brandTeamList = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P06"});//팀구분
	if('${session.roleNo}' == 6){
		// 유아 휴게실
		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.BABY.list;
	}else if('${session.roleNo}' == 7){
		// 자스민
		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.JASMONE.list;
	}else if('${session.roleNo}' == 8) {
        // 식품 + 유아휴게실 == 전체
        brandTeamList = brandTeamList;
    } else if('${session.roleNo}' == 9){
		// 타층 + 유아휴게실
		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.OTHER_LAYER_BABY_DUPLICATION.list;
	}else if('${session.roleNo}' == 17){
		//식품
		brandTeamList = brandTeamList.filter(function(data) {
			const list =  BRAND_TEAM_DIV_BY_ROLE_NO.FOOD.exceptList;
			return  !list.includes(data.code);
		});
	}else if('${session.roleNo}' == 21){
		//타층
		brandTeamList = BRAND_TEAM_DIV_BY_ROLE_NO.OTHER_LAYER.list;
	}


	if('${session.roleNo}'==6){
		var chekTyCdLst = fnAjaxAction("sc/babyselectChekTyCdCombo.hdwp", {comCd:'^[H][0-9]{2}'});
		jsonComboForm("chekTyCd", "NON", "","sc0101Mform", chekTyCdLst);
	}else if( '${session.roleNo}'==16 || '${session.roleNo}'==1|| '${session.roleNo}'==23){
		var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd:'^[H][0-9]{2}'});
		jsonComboForm("chekTyCd", "", "ALLNAME","sc0101Mform", chekTyCdLst);
	}else if('${session.roleNo}' == 8 || '${session.roleNo}' == 9){
		var chekTyCdLst = fnAjaxAction("sc/selectChekTyCdCombo.hdwp", {comCd:'^[H][0-9]{2}'});
		jsonComboForm("chekTyCd", "", "ALLNAME","sc0101Mform", chekTyCdLst);
	}else if( '${session.roleNo}'!=16 && '${session.roleNo}'!=1 && '${session.roleNo}'!=6 && '${session.roleNo}'!=23 && '${session.roleNo}' != 8 && '${session.roleNo}' != 9){
		var chekTyCdLst = fnAjaxAction("sc/nobabyselectChekTyCdCombo.hdwp", {comCd:'^[H][0-9]{2}'});
		jsonComboForm("chekTyCd", "", "ALLNAME","sc0101Mform", chekTyCdLst);
	}
	if(chekTyCdLst !== 'undefined' && chekTyCdLst != null){
		_chekTyCdLst = chekTyCdLst;
	}

	//달력 START
	fnDatePickerImg("chekDt1");
	fnDatePickerImg("chekDt2");

	$('#chekDt1').val(startDate1);
	$('#chekDt2').val(startDate2);
	//달력 END

	//보기 권한 셋팅
	var returnValue = allViewRole('${session.roleNo}', '${session.labSeYn}', 'sc0101Mform');
	_brofcLst = returnValue.brofcLst;

	// 3개이상 전체 조회 가능, 2개 이하면은 각각만됨.
	const NONOrNotbrandTeamComboParam = brandTeamList.length < 3 ? "NON" : "ALL"

	//점 콤보 셋팅
	jsonComboForm("brofc", startBrofc, "NON","sc0101Mform", filterByRole(returnValue.nbrofcLst));
	jsonComboForm("brandTeam", null, NONOrNotbrandTeamComboParam ,"sc0101Mform", brandTeamList);
	//영업의 종류 콤보 세팅
	jsonComboForm("banKnd", "ALL", null,"sc0101Mform", banKndLst);

	//연구소가 아니면 엑셀 버튼 없음
	if('${session.labSeYn}' != 'Y') {
		$('#BtnExcel').hide();
	}
	//고위험군 그리드 숨김
	$("#detailHighLisk").hide();

	//init
	initGridSc0101M(returnValue.brofcLst, chekTyCdLst, banKndLst);
	initBtnEventSc0101M();

	//기본조회
	searchGridSc01M();

    function filterByRole(brofcList = []) {
        const brofc = "${session.brofc}";
        if (isExceptionCase(brofc)) {
            return brofcList;
        }

        const role = '${session.roleNo}';
        if (!needFilter(role)) {
            return brofcList;
        }

        return brofcList.filter(item => brofc === item.code);
    }

    function isExceptionCase(brofc) {
        // 사용자 점포 없을 시
        return brofc == null || brofc === 'null' || brofc.trim() === "";
    }

    function needFilter(role) {
        const roleList = Object.values(BRAND_TEAM_DIV_BY_ROLE_NO).map(item => item.roleNo);
        return roleList.includes(Number(role));
    }
});

// 2022.08.12(황성태) 컬럼을 변경할 일이 생겨 함수로 기본 컬럼 레이웃 생성하는 코드 옮김. (base -> changeAnother -> base)
function createBaseColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst){
	return [{
		dataField : "brofcNm",
		headerText : "점명",
		width : "10%",
		style : "gRight",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField: "banKnd",
		headerText: "영업의 종류" ,
		style : "tbLft", width:130,
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
          	return gridComboLabel(banKndLst, value);
          },
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
    },{
		dataField : "brandNm",
		headerText : "브랜드명",
		style : "tbLft",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}

	},{
		dataField : "brandTeamNm",
		headerText : "구분",
		style : "tbLft",
		width : 70,

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "drtoprYn",
		headerText : "직영여부",
		width:60,

        labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
	      	return (value == "Y")?"직영":"비직영" ;
	    },
	    styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "highRiskYn",
		headerText : "고위험군",
		width:60,

        labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
		   	return (value == "Y")?"고위험":"일반" ;
		},
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "chekTotscVal",
		headerText : "점수",
		width : "6%",
		style : "gRight",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "chekTyCd",
		headerText : "점검유형",
		style : "tbLft",
		labelFunction : function(  rowIndex, columnIndex, value, headerText, item ) {
			var retStr = "";
			for(var i in chekTyCdLst) {
				if(chekTyCdLst[i]["code"] == value) {
					retStr = chekTyCdLst[i]["codeName"];
					break;
				}
			}
			return retStr == "" ? value : retStr;
		},

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "chekRegSeq",
		headerText : "점검순번",
		width : "10%",
		visible : false
	},
	{
		dataField : "ddaystyle",
		headerText : "ddaystyle",
		width : "10%",
		visible : false
	},{
		dataField : "chekDt",
		headerText : "점검일자",
		width : "10%",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}

	},{
		dataField : "chekPerfmCfmDt",
		headerText : "확정일자",
		width : "10%",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},
	{
		dataField : "stepperDt",
		headerText : "일자",
		width : "10%",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}

	},{
		dataField : "dday",
		headerText : "남은기간",
		width : "10%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
				return  item.ddaystyle;
		},
		labelFunction : function( rowIndex, columnIndex, value, headerText, item ) {
			if((item.cnt1 == item.cnt2) ||( item.cnt1 < item.cnt2)) {
				return "";
			}
			return value;
		}
	},{
		dataField : "chekObjCd",
		headerText : "협력사(브랜드)코드",
		visible : false
	},{
		dataField : "brofc",
		headerText : "해당점코드",
		visible : false
	},{
		dataField : "chekObjSeq",
		headerText : "점검대상순번",
		visible : false
	},{
		dataField : "chekStHhmi",
		headerText : "점검시작시분",
		visible : false
	},{
		dataField : "chekEndHhmi",
		headerText : "점검종료시분",
		visible : false
	},{
		dataField : "chekItmJ1LvlCd",
		headerText : "점검항목제1레벨코드",
		visible : false
	},{
		dataField : "chekItmJ2LvlCd",
		headerText : "점검항목제2레벨코드",
		visible : false
	},{
		dataField : "chekItmJ3LvlCd",
		headerText : "점검항목제3레벨코드",
		visible : false
	},{
		dataField : "chekItmJ4LvlCd",
		headerText : "점검항목제4레벨코드",
		visible : false
	},{
		dataField : "chekItmJ5LvlCd",
		headerText : "점검항목제5레벨코드",
		visible : false
	},{
		dataField : "chekEvalFgCd",
		headerText : "점검평가구분코드",
		visible : false
	},{
		dataField : "crterId",
		headerText : "생성자",
		visible : false
	},{
		dataField : "cnt1",
		headerText : "점검",
		width : 40,
		dataType : "numeric",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "cnt2",
		headerText : "확인",
		width : 40,
		dataType : "numeric",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "userNm",
		headerText : "점검자",
		width : "10%",

		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "limsNm",
		headerText : "개선자",
		width : "10%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	},{
		dataField : "chekProgsStepCd",
		headerText : "진행단계",
		width : "6%",
		styleFunction :  function(rowIndex, columnIndex, value, headerText, item, dataField) {
			var shlifeDt = item.subject;
			if(shlifeDt == 'N') {
				return "my-cell-style1";
			}
			return "my-cell-style2";
		}
	}
	/* ,{
		dataField : "drtoprYn",
		headerText : "그린푸드여부",
		visible : false,
		width : 90
	} */
	];
}

function initGridSc0101M (brofcLst, chekTyCdLst, banKndLst) {
	var columnLayout = createBaseColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst);
	var auiGridProps = {
		selectionMode : "multipleRows",
		enableSorting : true,
		showRowNumColumn : true,
		rowNumHeaderText:"번호",
		noDataMessage:"표시할 내용이 없습니다.",
		height:gridHeight("grid_sc0101M")
	};
	// 실제로 #grid_wrap 에 그리드 생성
	AUIGrid.create("#grid_sc0101M", columnLayout, auiGridProps);
	_changeColLayloutFlag = 'B';
	//더블클릭
	AUIGrid.bind("#grid_sc0101M", "cellDoubleClick", function( event ) {
		var sc01VO = event.item;
		sc01VO.saveType = "detail";
		//점검일자
		sc01VO.sChekDt1 = $('#sc0101Mform').find('#chekDt1').val();
		sc01VO.sChekDt2 = $('#sc0101Mform').find('#chekDt2').val();
		//점명
		sc01VO.sBrofc = $('#sc0101Mform').find('#brofc').val();
		//브랜드명
		sc01VO.sBrandNm = $('#sc0101Mform').find('#brandNm').val();
		//점검유형
		sc01VO.sChekTyCd = $('#sc0101Mform').find('#chekTyCd').val();
// 		alert(JSON.stringify(sc01VO));
		fnViewPage('sc/sc0101I.hdwp', 'sc0101MDiv', sc01VO);
	});
}
//상단 고위험군 조건 그리드 추가
function initGrid02(){
	//이미 생성되어 있는 경우
	if(AUIGrid.isCreated("#grid_wrap02")){
		AUIGrid.destroy("#grid_wrap02");
		myGridID02 = null;
	}
	var columnLayout02 = [
		{ dataField : "prdlstCd", headerText : "유형코드", width : 140, visible : false },
		{ dataField : "korNm", headerText : "유형명", style:"tbLft"}
	];
	 var myGridID02 = AUIGrid.create("#grid_wrap02", columnLayout02, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });
	return myGridID02;
}
function initGrid03(){
	//이미 생성되어 있는 경우
	if(AUIGrid.isCreated("#grid_wrap03")){
		AUIGrid.destroy("#grid_wrap03");
		myGridID03 = null;
	}
	var columnLayout03 = [
		{ dataField : "prdlstCd", headerText : "유형코드", width : 140, visible : false },
		{ dataField : "korNm", headerText : "유형명",  style:"tbLft"}
	];
	var myGridID03 = AUIGrid.create("#grid_wrap03", columnLayout03, {
    	// 선택모드 (기본값은 singleCell 임)
		selectionMode : "singleRow",
		showStateColumn : true,
		// 체크박스 표시 설정
		showRowCheckColumn : true,
		softRemoveRowMode : false,
		// 사용자가 추가한 새행은 softRemoveRowMode 적용 안함.
		// 즉, 바로 삭제함.
		//softRemovePolicy : "exceptNew",
		noDataMessage:"조회 목록이 없습니다.",
		rowNumHeaderText:"번호"
    });

    return myGridID03;
}

function searchGridSc01M () {

	//메인에서 알림 클릭하고 넘어왔을 때 최초 조회용
	var strBrofc = $('#sc0101Mform').find('#brofc').val();
	if(!fnIsEmpty($.trim($('#countAlertYn').val()))) {
		$("#chekDt1").val("");
		$("#chekDt2").val("");
		$('#sc0101Mform').find('#brofc').val("");
	}

	var check = $('#sc0101Mform').find('#brofc').prop('disabled');

	if(check){
		$('#sc0101Mform').find('#brofc').prop('disabled', false);
	}

	//고위험군 목록 조회조건 추가
	var data = $('#sc0101Mform').serializeFormJSON();
	var highRiskCd = new Array();
	var gridDt = AUIGrid.getGridData("#grid_wrap03");
	if($("#detailHighLisk").css("display") == "none"){

	}else{
		for(i in gridDt)
			highRiskCd.push(gridDt[i].prdlstCd);
		data.highRiskCd = highRiskCd;
	}

	//추가 끝

	if ( '${session.roleNo}'==16 || '${session.roleNo}'==1 || '${session.roleNo}'==23 || '${session.roleNo}'==6){
		//fn_search_grid("sc/selectChekLstList.hdwp", "sc0101Mform", "#grid_sc0101M");
		fn_search_grid_data("sc/selectChekLstList.hdwp", "#grid_sc0101M", data);
	}else {
		//고위험군에 따라 조회 수정예정
		fn_search_grid("sc/nochdSelectChekLstList.hdwp", "sc0101Mform", "#grid_sc0101M");
	}

	if(check){
		$('#sc0101Mform').find('#brofc').prop('disabled', check);
	}

	//메인에서 최초 조회용 후 empty????? HOW????
	if(!fnIsEmpty($.trim($('#countAlertYn').val()))) {
		$('#countAlertYn').val("");
		$('#chekDt1').val(fnGetToday(1, 0));
		$('#chekDt2').val(fnGetToday(0, 0));
		$('#sc0101Mform').find('#brofc').val(strBrofc);
	}

	if('${session.roleNo}'==6){
		$('#chekDt1').datepicker('option', 'disabled', true);
		$('#chekDt2').datepicker('option', 'disabled', true);
	}
}
function initBtnEventSc0101M () {
	$('#sc0101MBtn02').click(function(){
		if('${session.labSeYn}' != 'Y' && fnIsEmpty('${session.brofc}')) {
			alert("사용자정보에 점 정보를 먼저 등록해주세요");
			return;
		}
		//등록이벤트
		var sc01VO = {
				saveType : "newInsert",
				sChekDt1 : $('#sc0101Mform').find('#chekDt1').val(),
				sChekDt2 : $('#sc0101Mform').find('#chekDt2').val(),
				sBrofc : $('#sc0101Mform').find('#brofc').val(),
				sBrandNm : $('#sc0101Mform').find('#brandNm').val(),
				sChekTyCd : $('#sc0101Mform').find('#chekTyCd').val(),
				brofc:'${session.brofc}',
				chekProgsSeq: '1',
				chekProgsStepCd: 'A'
		};
		// 체크리스트 등록 버튼 누르고 저장할시 운영에서 조회페이지에 값을 전달하지 못해 전체조회되서 브라우저 뻑나는 상태 발생.. 그에 대한 처리

		fnViewPage('sc/sc0101I.hdwp', 'sc0101MDiv', sc01VO);
// 		fnViewPage('sc/sc0101I.hdwp', 'sc0101MDiv', {saveType:'newInsert', brofc:'${session.brofc}', chekProgsSeq:'1', chekProgsStepCd:'A'});
	});
	$('#sc0101MBtn01').click(function(){
		changeDetailMode();
		searchGridSc01M();
	});

	$('#BtnExcel').click(function(){
		AUIGrid.setProperty("#grid_sc0101M", "exportURL", "export.hdwp");
		var excelProps = {
 				 //현재 그리드의 히든 처리된 칼럼의 dataField 들 얻어 똑같이 동기화 시키기
 				exceptColumnFields : [
					"chekRegSeq",
					"ddaystyle",
					"chekObjCd",
					"brofc",
					"chekObjSeq",
					"chekStHhmi",
					"chekEndHhmi",
					"chekItmJ1LvlCd",
					"chekItmJ2LvlCd",
					"chekItmJ3LvlCd",
					"chekItmJ4LvlCd",
					"chekItmJ5LvlCd",
					"chekEvalFgCd",
					"crterId"
 				                      ]
		};
		AUIGrid.exportToXlsx("#grid_sc0101M", excelProps);
	});

 	$('#detailRstPrintBtn').click(function(){
 		AUIGrid.setProperty("#grid_sc0101M", "exportURL", "export.hdwp");
		var excelProps = {
 				 //현재 그리드의 히든 처리된 칼럼의 dataField 들 얻어 똑같이 동기화 시키기
 				exceptColumnFields : [
								"drtoprYn",
								"highRiskYn",
								"chekTotscVal",
								"chekTyCd",
								"chekRegSeq",
								"ddaystyle",
								"chekPerfmCfmDt",
								"dday",
								"chekObjCd",
								"brofc",
								"chekObjSeq",
								"chekStHhmi",
								"chekEndHhmi",
								"chekItmJ1LvlCd",
								"chekItmJ2LvlCd",
								"chekItmJ3LvlCd",
								"chekItmJ4LvlCd",
								"chekItmJ5LvlCd",
								"chekEvalFgCd",
								"crterId",
								"cnt1",
								"cnt2"
 				                      ]
		};
		AUIGrid.exportToXlsx("#grid_sc0101M", excelProps);
 	})

	//엔터조회 이벤트
	fn_Enter_Search("sc0101Mform", "sc0101MBtn01");

	//선택목록 추가
  	$('#sc0101MBtn05').click(function() {
    	var checks = AUIGrid.getCheckedRowItems("#grid_wrap02");
    	var gridDt = AUIGrid.getGridData("#grid_wrap03");
    	for(var i=0; i<gridDt.length; i++){
			for(var j=0; j<checks.length; j++){
				if(checks[j].item.prdlstCd == gridDt[i].prdlstCd){
					alert("이미 선택된 데이터가 포함되어 있습니다.");
					return false;
				}
			}
		}
    	var data = [];
    	//var selectedItems = AUIGrid.getSelectedItems("#grid_wrap");
   		for(i in checks){
   			var temp = checks[i].item;
   			//temp.brandMstCd = selectedItems[0].item.brandMstCd;
       		data.push(temp);
       	}
   		AUIGrid.addRow("#grid_wrap03", data, 'last');
   		AUIGrid.removeCheckedRows("#grid_wrap02");

    });

	//고위험군 목록에서 선택항목 삭제
	$('#sc0101MBtn06').click(function() {
		var checks = AUIGrid.getCheckedRowItems("#grid_wrap03");
		var data = [];
		for(i in checks){
			var temp = checks[i].item;
    		data.push(temp);
    	}
		AUIGrid.removeCheckedRows("#grid_wrap03", checks);
		AUIGrid.addRow("#grid_wrap02" ,data, 'last');
	});

}
function openHighRisk(){
	$("#detailHighLisk").show();
	myGridID02 = initGrid02();
	myGridID03 = initGrid03();
	//고위험군 목록 가져오기
	fn_search_grid_data("sm/selectHighRiskList2.hdwp", myGridID02, null);
	//선택목록 가져오기
	fn_search_grid_data("sm/selectedHighRiskList.hdwp", myGridID03, {brandMstCd:null});
}
function closeHighRisk(){
	$("#detailHighLisk").hide();
	//fn_search_grid_data("sm/selectedHighRiskList.hdwp", myGridID05, {brandMstCd:null});

}
function setItemNum(obj) {
	//console.log('부적합 추출 권한은 1과 16만 가능 | 당신의 권한 : ' , '${session.roleNo}' );
	if(obj.value != '' && obj.value != null &&  ('${session.roleNo}'== 16 || '${session.roleNo}'== 1 )){
		$("#itemNum").attr("disabled", false);

		const itemCnt = fnAjaxAction("sc/getItemNumBychekTyCd.hdwp", {comCd: obj.value});// 항목
		jsonComboForm("itemNum", "ALL", null,"sc0101Mform", itemCnt);
	}else{
		$("#itemNum").attr("disabled", true);
		hideDetailRstPrintBtn();
        //
	}
}
function showDetailRstPrintBtn(){
		const btn = document.getElementById("detailRstPrintBtn");
		btn.style.display = 'inline-block'
}
function hideDetailRstPrintBtn(){
	const btn = document.getElementById("detailRstPrintBtn");
	btn.style.display = 'none'
}

function changeDetailMode(){
	if($("#itemNum").is(":disabled") == false && $("#itemNum").val() != ''){
		showDetailRstPrintBtn();
		changeColumnLayout(_brofcLst, _chekTyCdLst, _banKndLst, 'C');
	}else{
		hideDetailRstPrintBtn();
		changeColumnLayout(_brofcLst, _chekTyCdLst, _banKndLst, 'B');
	}
}

function changeColumnLayout(brofcLst, chekTyCdLst, banKndLst, flag) {
	if(flag == 'B' && flag != _changeColLayloutFlag){
		_changeColLayloutFlag = 'B';
// 		AUIGrid.changeColumnLayout("#grid_sc0101M", createBaseColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst));
		AUIGrid.destroy("#grid_sc0101M");
		AUIGrid.create("#grid_sc0101M", createBaseColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst), {
			selectionMode : "multipleRows",
			enableSorting : true,
			showRowNumColumn : true,
			rowNumHeaderText:"번호",
			noDataMessage:"표시할 내용이 없습니다.",
			height:gridHeight("grid_sc0101M")
		});
		AUIGrid.bind("#grid_sc0101M", "cellDoubleClick", function( event ) {
			var sc01VO = event.item;
			sc01VO.saveType = "detail";
			//점검일자
			sc01VO.sChekDt1 = $('#sc0101Mform').find('#chekDt1').val();
			sc01VO.sChekDt2 = $('#sc0101Mform').find('#chekDt2').val();
			//점명
			sc01VO.sBrofc = $('#sc0101Mform').find('#brofc').val();
			//브랜드명
			sc01VO.sBrandNm = $('#sc0101Mform').find('#brandNm').val();
			//점검유형
			sc01VO.sChekTyCd = $('#sc0101Mform').find('#chekTyCd').val();
			fnViewPage('sc/sc0101I.hdwp', 'sc0101MDiv', sc01VO);
		});
	}
	if(flag === 'C' && flag != _changeColLayloutFlag) {
		_changeColLayloutFlag = 'C';
		AUIGrid.destroy("#grid_sc0101M");
		AUIGrid.create("#grid_sc0101M", createNewColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst), {
			selectionMode : "multipleRows",
			enableSorting : true,
			showRowNumColumn : true,
			rowNumHeaderText:"번호",
			noDataMessage:"표시할 내용이 없습니다.",
			height:gridHeight("grid_sc0101M")
		});
		AUIGrid.bind("#grid_sc0101M", "cellDoubleClick", function( event ) {
			var sc01VO = event.item;
			sc01VO.saveType = "detail";
			//점검일자
			sc01VO.sChekDt1 = $('#sc0101Mform').find('#chekDt1').val();
			sc01VO.sChekDt2 = $('#sc0101Mform').find('#chekDt2').val();
			//점명
			sc01VO.sBrofc = $('#sc0101Mform').find('#brofc').val();
			//브랜드명
			sc01VO.sBrandNm = $('#sc0101Mform').find('#brandNm').val();
			//점검유형
			sc01VO.sChekTyCd = $('#sc0101Mform').find('#chekTyCd').val();
			//alert(JSON.stringify(sc01VO));
			fnViewPage('sc/sc0101I.hdwp', 'sc0101MDiv', sc01VO);
		});
	}
	// 칼럼 레이아웃 변경
};

//점검 유형 선택 후 항목 선택 후 조회시 부적합 항목을 조회 할 수 있게 하는 기능 추가(2022.08.12(금))
//그에 따른 컬럼 레이아웃 변경
function createNewColumnLayoutGridSc0101M(brofcLst, chekTyCdLst, banKndLst) {
    //해당점 , 점검일자, 점검자, 브랜드명, 브랜드팀명, 영업신고, 항목, 점검내용, 확인내용, 개선자, 현황, 일자 | 나머지 히든.
    return [{
        dataField: "brofcNm",
        headerText: "해당점",
        width: "10%",
        style: "gRight",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "chekDt",
        headerText: "점검일자",
        width: "10%",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }

    }, {
        dataField: "userNm",
        headerText: "점검자",
        width: "10%",

        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "brandNm",
        headerText: "브랜드명",
        style: "tbLft",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "brandTeamNm",
        headerText: "브랜드팀명",
        style: "tbLft",
        width: 70,
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "banKnd",
        headerText: "영업신고",
        style: "tbLft", width: 130,
        labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
            return gridComboLabel(banKndLst, value);
        },
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "chekItmNm",
        headerText: "항목",
        width: 120
    }, {
        dataField: "chekEvalFgDtlNm",
        headerText: "평가",
        width: "6%",
    }, {
        dataField: "chekImproDesc",
        headerText: "점검내용",
        width: 120
    }, {
        dataField: "chekPointDesc",
        headerText: "확인내용",
        width: 120
    }, {
        dataField: "limsNm",
        headerText: "개선자",
        width: "10%",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "chekProgsStepCd",
        headerText: "현황",
        width: "6%",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        },
    }, {
        dataField: "stepperDt",
        headerText: "일자",
        width: "10%",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        }
    }, {
        dataField: "drtoprYn",
        headerText: "직영여부",
        width: 60,
        labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
            return (value == "Y") ? "직영" : "비직영";
        },
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        },
        visible: false
    }, {
        dataField: "highRiskYn",
        headerText: "고위험군",
        width: 60,
        labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
            return (value == "Y") ? "고위험" : "일반";
        },
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        },
        visible: false
    }, {
        dataField: "chekTotscVal",
        headerText: "점수",
        width: "6%",
        style: "gRight",
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        },
        visible: false
    }, {
        dataField: "chekTyCd",
        headerText: "점검유형",
        style: "tbLft",
        labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
            var retStr = "";
            for (var i in chekTyCdLst) {
                if (chekTyCdLst[i]["code"] == value) {
                    retStr = chekTyCdLst[i]["codeName"];
                    break;
                }
            }
            return retStr == "" ? value : retStr;
        },
        styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
            var shlifeDt = item.subject;
            if (shlifeDt == 'N') {
                return "my-cell-style1";
            }
            return "my-cell-style2";
        },
        visible: false
    }, {
        dataField: "chekRegSeq",
        headerText: "점검순번",
        width: "10%",
        visible: false
    }, {
            dataField: "ddaystyle",
            headerText: "ddaystyle",
            width: "10%",
            visible: false
        }, {
            dataField: "chekPerfmCfmDt",
            headerText: "확정일자",
            width: "10%",
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                var shlifeDt = item.subject;
                if (shlifeDt == 'N') {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            },
            visible: false
        }, {
            dataField: "dday",
            headerText: "남은기간",
            width: "10%",
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                return item.ddaystyle;
            },
            labelFunction: function (rowIndex, columnIndex, value, headerText, item) {
                if ((item.cnt1 == item.cnt2) || (item.cnt1 < item.cnt2)) {
                    return "";
                }
                return value;
            },
            visible: false
        }, {
            dataField: "chekObjCd",
            headerText: "협력사(브랜드)코드",
            visible: false
        }, {
            dataField: "brofc",
            headerText: "해당점코드",
            visible: false
        }, {
            dataField: "chekObjSeq",
            headerText: "점검대상순번",
            visible: false
        }, {
            dataField: "chekStHhmi",
            headerText: "점검시작시분",
            visible: false
        }, {
            dataField: "chekEndHhmi",
            headerText: "점검종료시분",
            visible: false
        }, {
            dataField: "chekItmJ1LvlCd",
            headerText: "점검항목제1레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ2LvlCd",
            headerText: "점검항목제2레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ3LvlCd",
            headerText: "점검항목제3레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ4LvlCd",
            headerText: "점검항목제4레벨코드",
            visible: false
        }, {
            dataField: "chekItmJ5LvlCd",
            headerText: "점검항목제5레벨코드",
            visible: false
        }, {
            dataField: "chekEvalFgCd",
            headerText: "점검평가구분코드",
            visible: false
        }, {
            dataField: "crterId",
            headerText: "생성자",
            visible: false
        }, {
            dataField: "cnt1",
            headerText: "점검",
            width: 40,
            dataType: "numeric",
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                var shlifeDt = item.subject;
                if (shlifeDt == 'N') {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            },
            visible: false
        }, {
            dataField: "cnt2",
            headerText: "확인",
            width: 40,
            dataType: "numeric",
            styleFunction: function (rowIndex, columnIndex, value, headerText, item, dataField) {
                var shlifeDt = item.subject;
                if (shlifeDt == 'N') {
                    return "my-cell-style1";
                }
                return "my-cell-style2";
            },
            visible: false
        }];
}
</script>

<div id="sc0101MDiv">
	<article class="subConStit">
	<h6>체크리스트 조회 (백화점)</h6>

	<div class="tbBtnBox">
		<button id="sc0101MBtn01" class="tbBtn">조회</button>
		<button id="sc0101MBtn02" class="tbBtn">등록</button>
		<button id="BtnExcel" class="tbBtn">엑셀</button>
		<button id="detailRstPrintBtn" style="display:none" class="tbBtn">세부결과추출</button>
		<!-- <button id="sc0101MBtn04" class="tbBtn">삭제</button> -->
	</div>
	</article>
	<form id="sc0101Mform" name="sc0101Mform" onsubmit="return false;">
		<input type="hidden" id="labSeYn" name="labSeYn" value="${session.labSeYn}">
		<input type="hidden" id="userId" name="userId" value="${session.userId}">
		<input type="hidden" id="roleNo" name="roleNo" value="${session.roleNo}">
		<input type="hidden" id="countAlertYn" name="countAlertYn" value="${sc01VO.countAlertYn}">
		<input type="hidden" id="viewRole" name="viewRole" />
		<table class="tb02 mgT5 mgB5">
			<tr>
				<th class="wd10p">점명</th>
				<td>
					<select id="brofc" name="brofc" class="wd120"></select>
				</td>
				<th class="wd10p">브랜드명</th>
					<td>
					<input type="text" id="brandNm" name="brandNm">
				</td>
				<th class="wd10p">점검유형</th>
				<td>
					<select id="chekTyCd" name="chekTyCd" onchange="setItemNum(this)" class="wd200"></select>
				</td>
			</tr>
			<tr>
				<th class="wd10p">점검일자</th>
				<td>
					<div id="dateBox" class="dateBox"><input type="text" id="chekDt1" name="chekDt1" /></div>&nbsp;~&nbsp;
					<div id="dateBox" class="dateBox"><input type="text" id="chekDt2" name="chekDt2" /></div>
				</td>
				<th class="wd10p">구분</th>
				<td>
					<select id="brandTeam" name="brandTeam" class="wd200"></select>
				</td>
				<th class="wd10p">영업의 종류</th>
				<td>
					<select id="banKnd" name="banKnd" class="wd200"></select>
				</td>
			</tr>
			<tr>
				<th class="wd10p">그린푸드직영</th>
	    		<td>
	    			<input type="radio" id="drtoprYn0" name="drtoprYn"  value="A" checked="checked">전체
		    		<input type="radio" id="drtoprYn1" name="drtoprYn"  value="Y">직영
		    		<input type="radio" id="drtoprYn2" name="drtoprYn"  value="N">비직영
		    	</td>
		    	<th class="wd10p">고위험군구분</th>
		    	<td>
		    		<input type="radio" id="highRiskYn0" name="highRiskYn"  value="A" checked="checked" onclick="closeHighRisk();">전체
		    		<input type="radio" id="highRiskYn1" name="highRiskYn"  value="Y" onclick="openHighRisk();">고위험
		    		<input type="radio" id="highRiskYn2" name="highRiskYn"  value="N" onclick="closeHighRisk();">일반
		    	</td>
		    	<th class="wd10p">부적합 항목</th>
		    	<td>
					<select id="itemNum" name="itemNum" disabled class="wd200"></select>
		    	</td>
			</tr>
		</table>
	</form>
	<!-- 고위험 그리드 추가 -->
	<div id="detailHighLisk" style="height:200px;">
	<div class="gd_w45p">
		<div id="grid_wrap02" class="gridResize sub_blue_01 w100p" style="height:200px; margin-top:0px;"></div>
	</div>

	<div class="w10p" style="width: 40px !important; display:block; position:absolute; left:0; margin-left:800px; margin-top:60px; right:0; margin-right:auto; ">
		<div id="tbBtnBox" style="width: 40px !important">
			<div>
				<div id="sc0101MBtn05" class="raBtn">></div>
			</div>
			<br>
			<div>
				<div id="sc0101MBtn06" class="raBtn"><</div>
			</div>
		</div>
	</div>

	<div class="gd_w45p">
		<div id="grid_wrap03" class="gridResize sub_blue_01 w100p" style="height:200px; margin-top:0px;"></div>
	</div>
	</div>
	<!-- 고위험 그리드 끝 -->
	<!-- 에이유아이 그리드가 이곳에 생성됩니다. -->
	<div id="grid_sc0101M" class="mgT5 w100p gridResize"  style="height:300px;"></div>
</div>