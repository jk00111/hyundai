<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9"
	charset="utf-8">
<title>시험의뢰 가접수</title>
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/main.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/jquery-ui.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style.css'/>" />
<link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/AUIGrid/AUIGrid_style_cus.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-ui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGridLicense.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/AUIGrid/AUIGrid.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.com.js'/>"></script>

<script type="text/javascript" src="<c:url value='/js/cmm/hdwp.grid.js'/>"></script>
<script type="text/javascript">
	$(document).ready(function() {
		initGrid();
		btnEvent();
		$('#reqDt').val(fnGetToday(0, 0));
		fnDatePickerImg("reqDt");

		$(window).resize(function(){
			AUIGrid.resize("#grid_wrap");
		});

		$(window).trigger("resize");

	});

	//그리드 초기세팅
	function initGrid() {
		//자사 유형 펑션
		var prdlstCdPopFuc = function(rowIndex, columnIndex, value, item) {
			prdLstPop(rowIndex);
		}
		//칼럼 레이아웃 작성
		var columnLayout = [ {
			dataField : "vrtlReqSampleSeq",
			headerText : "시료번호",
			width : 140,
			visible : false
		}, {
			dataField : "vrtlReqIdx",
			headerText : "vrtlReqIdx",
			visible : false
		}, {
			dataField : "sampleNm",
			headerText : "시료명",
			style : "tbLft"
		}, {
			dataField : "prdlstNm",
			headerText : '시료유형<span class="search-icon-header"></span>',
			width : 140,
			editable: false,
			renderer : {
        		type : "IconRenderer",
    			iconWidth : 16, // icon 사이즈, 지정하지 않으면 rowHeight에 맞게 기본값 적용됨
    			iconHeight : 16,
    			iconPosition : "aisle",
    			iconTableRef :  { // icon 값 참조할 테이블 레퍼런스
    				"default" : "../../../images/search.png" // default
    			},
    			onclick :prdlstCdPopFuc
        	}
		}, {
			dataField : "prdlstCd",
			headerText : "시료유형코드",
			width : 140,
			visible : false
		}, {
			dataField : "sampleQy",
			headerText : "시료량",
			width : 120,
			dataType : "numeric",
	        editRenderer : {type : "InputEditRenderer",onlyNumeric : true}
		}, {
			dataField : "shlifeDt",
			headerText : "유통기한",
			width : 120,
			dataType : "date",
			formatString :"yyyy-mm-dd",
			editRenderer : calendarRenderer
		}, {
			dataField : "packDt",
			headerText : "제조일/포장일",
			width : 120,
			dataType : "date",
			formatString : "yyyy-mm-dd",
			editRenderer : calendarRenderer
		}, {
			dataField : "sampleRm",
			headerText : "비고",
			width : 140,
			style : "tbLft"
		} ];
		// 실제로 #grid_wrap 에 그리드 생성
		myGridID = AUIGrid.create("#grid_wrap", columnLayout, {
			// 선택모드 (기본값은 singleCell 임)
			selectionMode : "singleRow",
			editable : true,
			softRemovePolicy : "exceptNew",
			softRemoveRowMode : false,
			showRowCheckColumn : true,
			showAutoNoDataMessage : false,
			noDataMessage : "조회 목록이 없습니다.",
			rowNumHeaderText : "번호"
		});
		AUIGrid.bind(myGridID, "headerClick", function(event){
			if(event.dataField === "prdlstNm"){
				if(AUIGrid.getCheckedRowItems(myGridID) == 0)
					alert('일괄 반영할 시료 행을 체크하세요.');
				else
					prdLstPop("ALL");
				return false;
			}
		});
	}

	function prdLstPop (rowIndex) {
		var returnVal = gfncShowWindow("/lm/lm0101P.hdwp?etc="+rowIndex,"자사유형관리",700,460,null,"wrap");
	}
	//시료유형 반영
	function popLm01Reteun(returnVal) {
		var gId = "#grid_wrap";
		var rData = {prdlstNm:returnVal.prdlstNm, prdlstCd:returnVal.prdlstCd};

		if(!fnIsEmpty($.trim(returnVal.etc)) && returnVal.etc === "ALL") {
			var item = AUIGrid.getCheckedRowItems(gId);
			for(var i in item)
				AUIGrid.updateRow(gId, rData, item[i].rowIndex);
			AUIGrid.setAllCheckedRows(gId, false);
		} else
			AUIGrid.updateRow(gId, rData, "selectedIndex");
	}

	function btnEvent() {
		//시료복사
		$('#ra02Btn02').click(function() {
			var check = AUIGrid.getCheckedRowItems("#grid_wrap");
			var data = [];
			var rowCnt = sample.value;
			var selectedItems = AUIGrid.getCheckedRowItems("#grid_wrap");
			if (selectedItems <= 0) {
				alert('복사할 시료를 선택하세요.');
			} else {
				for (var i = 0; i < rowCnt; i++) {
					var rowItem = check[0].item;
					rowItem.sampleNm = selectedItems[0].item.sampleNm;
					rowItem.prdlstNm = selectedItems[0].item.prdlstNm;
					rowItem.sampleQy = selectedItems[0].item.sampleQy;
					rowItem.shlifeDt = selectedItems[0].item.shlifeDt;
					rowItem.packDt = selectedItems[0].item.packDt;
					rowItem.sampleRm = selectedItems[0].item.sampleRm;
					data.push(rowItem);
				}
			}
			AUIGrid.addRow("#grid_wrap", data, 'last');
		});
		//시료삭제
		$('#ra02Btn04').click(function() {
			var checkedItems = AUIGrid.getCheckedRowItems("#grid_wrap");

			if (checkedItems.length <= 0) {
				alert("체크된 항목이 없습니다.");
				return;
			}
			AUIGrid.removeCheckedRows("#grid_wrap");
		});

		//시료추가
		$('#ra02Btn03').click(function() {
			var data = [];
			var rowCnt = sample.value;
			for (var i = 0; i < rowCnt; i++) {
				data.push({
					"vrtlReqSampleSeq" : "",
					"sampleNm" : "",
					"prdlstNm" : " ",
					"sampleQy" : "",
					"shlifeDt" : "",
					"packDt" : "",
					"pItemMnftNo" : "",
					"sampleRm" : ""
				});
			}
			AUIGrid.addRow("#grid_wrap", data, 'last');
		});

		//저장
		$('#ra02BtnSave').click(
				function() {
					if (!confirm("저장하시겠습니까?"))
						return;
					var selectedApprList = AUIGrid.getGridData("#grid_wrap");
					if (selectedApprList.length < 1) {
						alert("시료가 등록되지 않았습니다.");
						return;
					}
					if (formValidationCheck("saveForm")) {
						return;
					} else {
						var data = {};
						var data = $("#saveForm").serializeFormJSON();
						var addedRowItems = AUIGrid
								.getAddedRowItems("#grid_wrap");
						data.addGridData = addedRowItems;

						if (!fnIsEmpty(data)) {
							var chckCol = [ "sampleNm" ];
							if (gridValidationCheck("#grid_wrap", chckCol))
								return;
						}
						var saveType = fnAjaxActionRa("vrtlReqSaveTemp.hdwp",
								JSON.stringify(data), 'POST');
						if (saveType == 1)
							alert('저장이 완료되었습니다.');
						$('#ra02BtnAdd').click();
					}
				});

		//다시
		$('#ra02BtnAdd').click(function() {
			$('#saveForm')[0].reset();
			$('#reqDt').val(fnGetToday(0, 0));
			sample.value = '';
			AUIGrid.setGridData("#grid_wrap", []);
		});
	}
</script>
<body>
<div id="wrap">
	<section id="subConUpper" class="subConUpper02">
		<div class="subConUpperInner">
			<img src="../img/logo.png" class="mgT6">
			<article class="subConTit mgL10">
				<h3 style="position: relative; top: -3px;">시험의뢰 가접수</h3>
			</article>
		</div>
	</section>
	<section class="subCon">
		<div class="subConInner wd100P">
			<article class="subRightCon wd100P mgL0">
				<div class="subRightConbox">
					<article class="subConStit">
						<h6>의뢰정보</h6>
					</article>

					<!-- 테이블 시작 -->
					<article class="mgT16 mgB16">
						<form id="saveForm">
							<input type="hidden" id=vrtlReqIdx name="vrtlReqIdx" /> <input
								type="hidden" id="reqDeptCd" name="reqDeptCd"
								value="${vo.deptCd}" />
							<table class="tb02">
								<tbody>
									<tr>
										<th class="ensTh wd10p">제목</th>
										<td><input type="text" id="reqTitle" name="reqTitle" class="wd100p inputCheck" /></td>
										<th class="wd10p">의뢰부서</th>
										<td colspan="5"><input type="text" id="reqDeptNm" name="reqDeptNm" class="wd60p" disabled="disabled" value="${vo.deptNm}" />
										<input type="text" id="userName" name="userName" class="wd30p" disabled="disabled" value="${vo.userNm}" />
										<input type="hidden" id="reqUserId" name="reqUserId" value="${vo.userId}" /></td>
									</tr>

									<tr>
										<th class="wd10p">업체명</th>
										<td><input type="text" id="entpNm" name="entpNm" class="wd100p" /></td>
										<th class="wd10p">담당자명</th>
										<td><input type="text" id="entpChrg" name="entpChrg" class="wd100p" /></td>
										<th class="wd10p">연락처</th>
										<td><input type="text" id="entpChrgTel" name="entpChrgTel" class="wd100p" /></td>
										<th class="wd10p">의뢰일자</th>
										<td>
											<div class="dateBox dateBox1">
												<input type="text" id="reqDt" name="reqDt" />
											</div>
										</td>
									</tr>

									<tr>
										<th class="wd10p">대표자명</th>
										<td><input type="text" id="entpCeo" name="entpCeo" class="wd100p" /></td>
										<th class="wd10p">업체전화번호</th>
										<td><input type="text" id="entpTel" name="entpTel" class="wd100p" /></td>
										<th class="wd10p">업체FAX</th>
										<td><input type="text" id="entpFax" name="entpFax" class="wd100p" /></td>
										<th class="wd12p">영업허가/신고번호</th>
										<td><input type="text" id="entpRegNo" name="entpRegNo" class="wd100p" /></td>

									</tr>

									<tr>
										<th class="wd10p">업체소재지</th>
										<td colspan="7"><input type="text" id="entpAddr" name="entpAddr" class="wd100p" /></td>
									</tr>

									<tr>
										<th class="wd10p">요청사항</th>
										<td colspan="7"><textarea rows="15" name="spclCmt" id="spclCmt" class="w100p"></textarea></td>
									</tr>

								</tbody>

							</table>
						</form>
					</article>

					<article class="subConStit">
						<h6>시료정보</h6>
						<div class="tbBtnBox">
							<label class="mgR10">
								<input type="text" id="sample"name="sample" class="wd50" value="1"/>개
							</label>
							<button id="ra02Btn02" class="tbBtn">시료복사</button>
							<button id="ra02Btn03" class="tbBtn">시료추가</button>
							<button id="ra02Btn04" class="tbBtn">시료삭제</button>
						</div>
					</article>

					<div id="grid_wrap" class="gridResize"></div>

					<article class="subConStit mgT16">
						<span class="ftSz13">시험·검사결과에 대해 당연구소의 잘못인 경우 고객피해에 대해 손해배상책임을 집니다.<br>시료 반환이나 KOLAS성적서가 필요하신 경우 요청사항에 기재 바랍니다. </span>
						<div class="tbBtnBox">
							<button id="ra02BtnSave" class="tbBtn">저장</button>
							<button id="ra02BtnAdd" class="tbBtn" style="display: none">다시</button>
						</div>
					</article>
				</div>
			</article>
		</div>
	</section>
</div>
<footer id="footer">

<div class="footerInner">
<div class="copyright">
	COPYRIGHT@ 2016 HYUNDAI GREENFOOD ALL RIGHTS RESERVED
	<a class="linkRight" href="https://support.microsoft.com/ko-kr/help/17621/internet-explorer-downloads" target="_blank">
		익스플로러 10이상 사용을 권장합니다.
	</a>
</div>
<div class="moveTop"> <img class="psCtMd" src="<c:url value='/img/topMoveArrow.png'/>" alt=""> </div>
</div>
</footer>
</body>