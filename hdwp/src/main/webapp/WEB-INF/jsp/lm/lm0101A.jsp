<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 파일업로드  -->
<link rel="stylesheet"
	href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<link rel="stylesheet"
	href="<c:url value='/css/fileUpload/uploadfile.custom.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript"
	src="<c:url value='/js/jquery.PrintArea.js'/>"></script>
<script type="text/javascript">
	var fileObj;
	$(document)
			.ready(
					function() {
						fnDatePickerImg("reqDtDl");
						//구분 콤보셋팅
						var reqSeLst = fnAjaxAction(
								"/cm01/selectCodeCombo.hdwp", {
									code : "P25"
								});
						jsonComboForm("reqSe", "${lm01VO.reqSe}", "",
								"saveForm", reqSeLst);
						initLm0101AFile();
						fnDatePickerImg("exmntDt");
						if (fnIsEmpty('${lm01VO.exmntDt}'))
							$('#saveForm').find('#exmntDt').val(
									fnGetToday(0, 0));

						//표시사항유형콤보
						var labelCdLst = fnAjaxAction(
								"lm/selectLabelCdCombo.hdwp", {});
						jsonComboForm("labelCd", "${lm01VO.labelCd}", "",
								"saveForm", labelCdLst);
						//결과콤보
						var jdgSeLst = fnAjaxAction(
								"/cm01/selectCodeCombo.hdwp", {
									code : "P24"
								});
						jsonComboForm("jdgSe", "${lm01VO.jdgSe}", "",
								"saveForm", jdgSeLst);

						initGridLm0101A();
						var modeObj = editModeSetting();
						initBtnEventLm0101A(modeObj);
						initComboChange();

						//표시사항 유형이 empty가 아닐때 표시사항의회상세테이블 가져오기
						if (!fnIsEmpty($.trim($('#saveForm').find(
								'#labelReqIdx').val())))
							searchLmLabelReqDtlList();
					});
	function editModeSetting() {
		//edit모드
		var sExmntId = $('#saveForm').find('#exmntId').val();
		//var auth = (!fnIsEmpty(sExmntId) && '${session.userId}' == sExmntId)?true:(fnIsEmpty(sExmntId) && $('#saveForm').find('#reqUserId').val()=='${session.userId}')?true:false;
		var auth = (!fnIsEmpty(sExmntId) && '${session.userId}' == sExmntId) ? true
				: false;

		var modeObj = $('#subWrap').viewMode({
			mode : 'view', //edit, view
			auth : auth
		//수정버튼 권한
		});
		//▼ ▲ 버튼 show
		$('#lm0101Abtn07').show();
		$('#lm0101Abtn08').show();

		//검토일자 잠금
		$('#exmntDt').datepicker("option", "disabled", true);

		//배정, 보고서버튼 활성, 결재 DIV 보이기
		if ('${session.labSeYn}' == 'Y' || '${session.roleNo}' == '20') {
			$('#lm0101Abtn05').show();
			$('#lm0101Abtn001').show();
			$('#lm0101Abtn04').show();
			$('#lm0101Abtn09').show();
			$('#apprArtice').show();
			$('#smsArtice').show();
		}
		//alert("session.userId:"+'${session.userId}');
		//alert("lm01VO.reqUserId:"+'${lm01VO.reqUserId}');

		//의뢰자 보고서 버튼활성화
		if ('${session.userId}' == '${lm01VO.reqUserId}') {
			$('#lm0101Abtn04').show();
			$('#lm0101Abtn09').show();
		}

		return modeObj;
	}
	function initGridLm0101A() {
		var columnLayout = [ {
			dataField : "labelCd",
			headerText : "표시사항코드",
			visible : false
		}, {
			dataField : "labelIemSeq",
			headerText : "항목코드",
			visible : false
		}, {
			dataField : "iemDiv",
			headerText : "구분",
			width : "9%",
			style : "tbLft",
			cellMerge : true,
			editable : false
		}, {
			dataField : "iemNm",
			headerText : "항목",
			width : "20%",
			style : "tbLft",
			editable : false
		}, {
			dataField : "essntlYn",
			headerText : "필수여부",
			width : 60,
			editable : false
		}, {
			dataField : "printty",
			headerText : "활자",
			width : 80,
			style : "tbLft"
		}, {
			dataField : "iemJdgSe",
			headerText : "검토",
			visible : false
		}, {
			dataField : "iemJdgSeY",
			headerText : "적합",
			width : 45,
			renderer : {
				type : "CheckBoxEditRenderer",
				showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
				editable : true,
				checkValue : 'Y', // true, false 인 경우가 기본
				unCheckValue : 'N'
			}
		}, {
			dataField : "iemJdgSeN",
			headerText : "부적합",
			width : 45,
			renderer : {
				type : "CheckBoxEditRenderer",
				showLabel : false, // 참, 거짓 텍스트 출력여부( 기본값 false )
				editable : true,
				checkValue : 'Y', // true, false 인 경우가 기본
				unCheckValue : 'N'
			}
		}, {
			dataField : "reviewDetail",
			headerText : "심의세부내용",
			style : "tbLft",
			editable : true
		}, {
			dataField : "iemCeck",
			headerText : "항목별주요체크사항",
			style : "tbLft",
			editable : false
		} ];
		var auiGridProps = {
			selectionMode : "multipleRows",
			enableSorting : true,
			showStateColumn : true,
			showRowNumColumn : true,
			enableCellMerge : true,
			rowNumHeaderText : "번호",
			noDataMessage : "표시할 내용이 없습니다."
		};
		// 실제로 #grid_wrap 에 그리드 생성
		AUIGrid.create("#grid_lm0101A", columnLayout, auiGridProps);
		// 에디팅 정상 종료 이벤트 바인딩
		AUIGrid.bind("#grid_lm0101A", "cellEditEnd", auiCellEditingHandler);
	}
	//체크 박스 편집 핸들러
	function auiCellEditingHandler(event) {
		if (event.type == "cellEditEnd"
				&& (event.dataField == 'iemJdgSeY' || event.dataField == 'iemJdgSeN')) {
			// 체크 박스에 맞는 rowItem 얻기
			var rowItem = AUIGrid.getItemByRowIndex("#grid_lm0101A",
					event.rowIndex);

			// 체크박스가 Y 로 변했다면 적합 또는 부적합이 반대로
			var value = (event.value == "Y") ? "N" : "";

			if (event.dataField == 'iemJdgSeY')
				rowItem.iemJdgSeN = value;
			else if (event.dataField == 'iemJdgSeN')
				rowItem.iemJdgSeY = value;

			// row 데이터 업데이트
			AUIGrid.updateRow("#grid_lm0101A", rowItem, event.rowIndex);

			//그리드의 적합 부적합이 모두 등록이 됐으면 최종 결과에 결과값 입력
			var items = AUIGrid.getGridData("#grid_lm0101A");
			var checkNcnt = false;
			for ( var i in items) {
				if (items[i].iemJdgSeN == 'Y') {
					checkNcnt = true;
					break;
				}
			}
			if (checkNcnt)
				$('#saveForm').find('#jdgSe').val("P24002");
			else
				$('#saveForm').find('#jdgSe').val("P24001");
		}
	}
	//파일 init
	function initLm0101AFile() {
		var fileOptions = fileUploadOpt("saveForm", "fileId", "fileuploader");
		fileObj = $("#fileuploader").uploadFile(fileOptions);
	}
	function searchLmLabelReqDtlList() {
		fn_search_grid_data("lm/selectLmLabelReqDtlList.hdwp", "#grid_lm0101A",
				{
					labelReqIdx : $('#saveForm').find('#labelReqIdx').val()
				});
	}
	function initComboChange() {
		//labelCd
		$('#saveForm').find('#labelCd').change(
				function() {
					var sLabelCd = $('#saveForm').find('#labelCd').val();

					AUIGrid.setGridData("#grid_lm0101A", []);
					$('#saveForm').find('#jdgSe').val(""); //결과 기본 셋팅

					if (!fnIsEmpty(sLabelCd)) {
						var gridData = fn_search_grid_add(
								"lm/selectLmLabelDtlList.hdwp",
								"#grid_lm0101A", {
									labelCd : sLabelCd
								});
						AUIGrid.addRow("#grid_lm0101A", gridData, 'last');
						$('#saveForm').find('#jdgSe').val('P24001'); //결과 적합 기본 셋팅
					}
				});
	}
	function lm0101ASave(apprData) {
		//데티일단 저장
		var data = $("#saveForm").serializeFormJSON();
		//판정, 로그인 아이디
		data.jdgSe = $('#saveForm').find('#jdgSe').val();
		data.userId = '${session.userId}';

		var msg = "·결재라인이 지정되어있습니다.\n 저장하시겠습니까?";

		let smsData = smsInfoSaveData();
		//결재정보
		data.cm11VO = apprData;
		//SMS 정보
		data.cm06VO = smsData;
		if(data.cm06VO.saveType == "noVali")
			return;
		if(data.cm06VO.saveType != "noData")
			msg = "·SMS 수신 사원들이 선택되었습니다.\n" + msg;
		if(!confirm(msg))
			return;
		//진행상태 → 상신
		data.reqState = 'P17004';

		//디테일단 grid 저장 - update된 데이터가 있는지 확인, update가 있으면 전체 삭제후 다시 저장
		var addedRowItems = AUIGrid.getAddedRowItems("#grid_lm0101A");
		var editedRowItems = AUIGrid.getEditedRowItems("#grid_lm0101A");
		if (editedRowItems.length > 0 || addedRowItems.length > 0) {
			data.addGridList = AUIGrid.getGridData("#grid_lm0101A");
		}
		//alert(JSON.stringify(data));
		var saveType = fnAjaxAction2("lm/lm0101ASave.hdwp", JSON
				.stringify(data), 'POST');
		if (Math.abs(saveType) > 0) {
			alert('저장이 완료되었습니다.');
			//다시 목록으로..
			$('#lm0101Abtn03').click();
		}
	}
	function initBtnEventLm0101A(modeObj) {
		//수정
		$('#lm0101Abtn01').click(function() {
			//결재
			if (!cmnApprLineDtlCheck("saveForm"))
				return;

			fnpopSet([3,4], "lm0101ADiv", "saveForm", "edit", 2);

			//edit
			modeObj = $('#subWrap').viewMode({
				mode : 'edit' //, view
			});
			//검토일자 잠금
			$('#exmntDt').datepicker("option", "disabled", false);
			//grid
			AUIGrid.setProperty("#grid_lm0101A", "editable", true);
		});
		//목록
		$('#lm0101Abtn03').click(function() {
			fnViewPage('lm/lm0101S.hdwp', 'contents', {
				saveType : "saveSearch"
			});
		});
		//저장
		$('#lm0101Abtn02')
				.click(
						function() {
							if (formValidationCheck("saveForm"))
								return;

							//결재정보
							let apprData = apprLineDtlSaveData();
							if (apprData.saveType == 'noData'
									|| apprData.saveType == 'noEdit')
								return;

							if (!confirm("·결재라인이 지정되어있습니다.\n·결재가 완료되면 의뢰자에게 알림카운트가 자동 설정됩니다.\n 저장하시겠습니까?"))
								return;

							fileObj.callBack = function() {
								lm0101ASave(apprData);
							}
							fileObj.startUpload();
						});
		//팝업(결재)
		$('#apprBtn').click(function() {
			fnpopSet([ 4 ], "lm0101ADiv", "saveForm", modeObj.getMode(), 1);
		});
		//배정
		$('#lm0101Abtn05').click(
				function() {
					//결재
					if (!cmnApprLineDtlCheck("saveForm"))
						return;
					//팝업
					gfncShowWindow("cm/cm1301P.hdwp", "연구소사용자", 500, 410, null,
							"qa01InfoForm");

				});
		//의뢰자선택
		$('#lm0101Abtn001').click(
				function() {
					//결재
					if (!cmnApprLineDtlCheck("saveForm"))
						return;
					//팝업
					gfncShowWindow("cm/cm1302P.hdwp", "연구소사용자", 500, 410, null,
							"qa01InfoForm");

				});

		$('#smsBtn').click(function(){
	  		fnpopSet([3], "lm0101ADiv", "saveForm", modeObj.getMode(), 1);
	  	});

		$('#lm0101Abtn07').click(function() {
			fnGridResize(100);
		});
		$('#lm0101Abtn08').click(function() {
			fnGridResize(-100);
		});
		//보고서 lm0101Abtn04
		$('#lm0101Abtn04').click(function() {
			var PARAM1 = "10";
			var PARAM2 = "10";
			var PARAM3 = "10";
			rdLmView(PARAM1, PARAM2, PARAM3);
		});
		//유형찾기
		$('#lm0101Abtn06').click(
				function() {
					var returnVal = gfncShowWindow("lm/lm0101P.hdwp", "자사유형관리",
							700, 460, null, "saveForm");
				});

	}

	//RD VIEW (표시사항)
	function rdLmView(PARAM1) {
		//alert("PARAM1"+"${lm01VO.labelReqIdx}");
		//LABEL_REQ_IDX
		var width = "100";
		var height = "100";
		var labelReqIdx = "${lm01VO.labelReqIdx}"
		var data = "?labelReqIdx=" + labelReqIdx;
		var pop = window
				.open(
						"cm/rdLmView.hdwp" + data,
						"lmRd",
						"width=1000px, height=800px, toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");
	}

	function fnGridResize(size) {
		if (size < 0) {
			if ($('#grid_lm0101A').height() + (size) < 300)
				return;
		}
		$('#grid_lm0101A').height($('#grid_lm0101A').height() + (size));
		AUIGrid.resize("#grid_lm0101A");
		$('.subLeft').height($('.subLeft').height() + (size));
		$('.aui-checkbox')
				.prop('disabled', $('.aui-checkbox').prop('disabled'));
	}
	//배정 팝업 리턴
	function getReturnAnswerValue(returnValue) {
		$('#saveForm').find('#exmntId').val(returnValue.userId);
		$('#saveForm').find('#exmntUserNm').val(returnValue.userNm);
		$('#saveForm').find('#exmntDt').val(fnGetToday(0, 0));

		if (!fnIsEmpty(returnValue.userId)) {
			//DB 저장
			var saveType = fnAjaxAction("lm/lmExmntIdSave.hdwp", {
				labelReqIdx : $('#saveForm').find('#labelReqIdx').val(),
				exmntId : returnValue.userId
			});
			//검토자가 지정되었습니다.
			if (saveType > 0) {
				if (confirm("검토자가 지정되었습니다. 목록으로 돌아가시겠습니까?")) {
					//다시 목록으로..
					$('#lm0101Abtn03').click();
				} else {
					//배정자가 자기자신이면 수정버튼 show
					if (returnValue.userId == '${session.userId}')
						$('#lm0101Abtn01').show();
				}
			}
		}
	}

	//의뢰자 팝업 리턴
	function getReturnAnswerValue2(returnValue) {
		$('#saveForm').find('#reqUserId').val(returnValue.userId);
		$('#saveForm').find('#reqUserNm').val(returnValue.userNm);
		$('#saveForm').find('#reqDeptCd').val(returnValue.deptCd);
		$('#saveForm').find('#reqDeptNm').val(returnValue.deptname);

		if (!fnIsEmpty(returnValue.userId)) {
			//DB 저장
			var saveType = fnAjaxAction("lm/reqUserIdSave.hdwp", {
				labelReqIdx : $('#saveForm').find('#labelReqIdx').val(),
				reqUserId : returnValue.userId,
				reqDeptCd : returnValue.deptCd
			});
		}
	}

	//식약처 유형 팝업 리턴
	function popLm01Reteun(returnVal) {
		$('#reqPrdlstNm').val(returnVal.prdlstNm);
		$('#reqPrdlstCd').val(returnVal.prdlstCd);
	}

	//RD출력
	$("#lm0101Abtn09").click(function(){
				var width = "600px";
				var height = "600px";
				var labelReqIdx = "${lm01VO.labelReqIdx}"
				var data = "?labelReqIdx=" + labelReqIdx;
				var pop = window.open("cm/rdLm0101sView.hdwp" +data , "rdLm0101sView", "width="+width+", height="+height+", toolbar=no, location=no, menubar=no, scrollbars=yes, status=yes, resizable=yes");

	});
</script>
<div id="lm0101ADiv">
	<div id="subWrap">
		<article class="subConStit">
			<h6>검토담당자배정</h6>

			<div class="tbBtnBox">
				<button type="submit" id="lm0101Abtn001" class="tbBtn">의뢰자선택</button>
				<button type="submit" id="lm0101Abtn05" class="tbBtn">배정</button>
				<button type="submit" id="lm0101Abtn04" class="tbBtn">보고서</button>
				<button type="button" id="lm0101Abtn09" class="tbBtn">표시사항구분표출력</button>
			</div>

		</article>

		<form id="saveForm">
			<input type="hidden" id="labelReqIdx" name="labelReqIdx"
				value="${lm01VO.labelReqIdx}"> <input type="hidden"
				id="apprId" name="apprId" value="${lm01VO.apprId}" /> <input
				type="hidden" id="alertId" name="alertId" value="${lm01VO.alertId}" />
			<input type="hidden" id="smsId" name="smsId" value="${lm01VO.smsId}"/>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh">의뢰일자</th>
					<td><input type="text" id="reqDt" name="reqDt"
						class="wd150 inputCheck" readonly="readonly"
						value="${lm01VO.reqDt}" /></td>
					<th class="ensTh">의뢰부서</th>
					<td><input type="hidden" id="reqDeptCd" name="reqDeptCd"
						value="${lm01VO.reqDeptCd}" /> <input type="text" id="reqDeptNm"
						name="reqDeptNm" class="wd190 inputCheck" readonly="readonly"
						value="${lm01VO.reqDeptNm}" /></td>
					<th class="ensTh">의뢰자</th>
					<td><input type="hidden" id="reqUserId" name="reqUserId"
						value="${lm01VO.reqUserId}" /> <input type="text" id="reqUserNm"
						name="reqUserNm" class="wd120 inputCheck" readonly="readonly"
						value="${lm01VO.reqUserNm}" /></td>
				</tr>
				<tr>
					<th class="ensTh">제품명</th>
					<td><input type="text" id="produtNm" name="produtNm"
						class="wd150 inputCheck" value="${lm01VO.produtNm}" /></td>
					<th>업체명</th>
					<td><input type="text" id="entpNm" name="entpNm" class="wd190"
						value="${lm01VO.entpNm}" /></td>
					<th class="ensTh">검토자</th>
					<td><input type="hidden" id="exmntId" name="exmntId"
						value="${lm01VO.exmntId}" /> <input type="text" id="exmntUserNm"
						name="exmntUserNm" class="wd120 inputCheck" readonly="readonly"
						value="${lm01VO.exmntUserNm}" /></td>
				</tr>
				<tr>
					<th class="ensTh">구분</th>
					<td><select id="reqSe" name="reqSe" class="wd150 inputCheck"
						disabled="disabled"></select></td>
					<th>유형</th>
					<td><input type="hidden" id="reqPrdlstCd"
						name="reqPrdlstCd" value="${lm01VO.reqPrdlstCd}" /> <input
						type="text" id="reqPrdlstNm" name="reqPrdlstNm" class="wd190"
						value="${lm01VO.reqPrdlstNm}"></input>
						<button type="button" id="lm0101Abtn06" class="tbBtn">찾기</button>
					</td>
					<th class="wd10p">검토기한</th>
				    <td colspan="3">
				    <div class="dateBox wd120"><input type="text" id="reqDtDl" name="reqDtDl" class="wd120" value="${lm01VO.reqDtDl}"/></div>

				</tr>
				<tr>
					<th class="ensTh">검토구분</th>
					<td>
					<c:set var="review" value="${lm01VO.reviewYn}" />
					<c:choose>
						<c:when test="${review eq '신규검토'}">
							<input type="radio" id="reviewY" name="reviewYn" checked  value="Y">신규
				    		<input type="radio" id="reviewN" name="reviewYn"  value="N">재검토
						</c:when>
					   <c:when test="${review eq '재검토'}">
							<input type="radio" id="reviewY" name="reviewYn" value="Y">신규
				    		<input type="radio" id="reviewN" name="reviewYn" checked value="N">재검토
					    </c:when>
					    <c:otherwise>
					        <input type="radio" id="reviewY" name="reviewYn" value="Y">신규
				    		<input type="radio" id="reviewN" name="reviewYn" value="N">재검토
					    </c:otherwise>
					</c:choose>
					</td>
					<th>파일첨부</th>
					<td colspan="3"><input type="hidden" id="fileId" name="fileId"
						value="${lm01VO.fileId}" /> <input type="hidden" id="fileSe"
						name="fileSe" value="LM01" />
						<div id="fileManageDiv">
							<div id="fileuploader">파일추가</div>
							<div id="fileuploaderOutput"></div>
						</div></td>
				</tr>
			</table>
			<table class="tb02 mgT5 mgB5">
				<tr>
					<th class="ensTh">표시사항유형</th>
					<td><select id="labelCd" name="labelCd"
						class="wd160 inputCheck"></select></td>
					<th class="ensTh">검토일자</th>
					<td>
						<div class="dateBox">
							<input type="text" id="exmntDt" name="exmntDt" class="wd120"
								value="${lm01VO.exmntDt}" />
						</div>
					</td>
					<th class="ensTh">결과</th>
					<td><select id="jdgSe" name="jdgSe"
						class="wd150 anAble inputCheck"></select></td>
				</tr>
				<tr>
					<th>검토결과요약</th>
					<td colspan="7"><textarea id="exmntVal" name="exmntVal">${lm01VO.exmntVal}</textarea>
					</td>
				</tr>
			</table>

			<article class="subConStit">
				<div class="tbBtnBox">
					<button type="button" id="lm0101Abtn07" class="oneBtn">
						<span style="font-weight: bold; font-size: 20px">+</span>
					</button>
					<button type="button" id="lm0101Abtn08" class="oneBtn">
						<span style="font-weight: bold; font-size: 25px">-</span>
					</button>
				</div>
			</article>
			<div id="grid_lm0101A" class="w100p gridResize"></div>
		</form>

		<!-- SMS페이지 펼침 -->
		<article id="smsArtice">
			<div class="w100p" style="margin-top: 10px;">
				<div id="smsBtn" class="alertBtn">문자발송</div>
				<form id="smsForm" onsubmit="return false;">
					<input type="hidden" id="smsSe" name="smsSe" value="LM01"/>
					<input type="hidden" id="smsId" name="smsId"/>
				</form>
				</div>
				<div id="smsDiv"></div>
		</article>

		<!--결재페이지 펼침 -->
		<article id="apprArtice">
			<div class="w100p" style="margin-top: 10px;">
				<div id="apprBtn" class="alertBtn">결재</div>
				<form id="apprForm" onsubmit="return false;">
					<input type="hidden" id="apprSe" name="apprSe" value="LM01" /> <input
						type="hidden" id="apprId" name="apprId" />
				</form>
			</div>
			<div id="apprDiv" class=""></div>
		</article>

		<article class="subConStit">
			<div class="tbBtnBox">
				<button type="submit" id="lm0101Abtn01" class="tbBtn">수정</button>
				<button type="submit" id="lm0101Abtn02" class="tbBtn">저장</button>
				<button type="submit" id="lm0101Abtn03" class="tbBtn">목록</button>
			</div>
		</article>
	</div>
</div>