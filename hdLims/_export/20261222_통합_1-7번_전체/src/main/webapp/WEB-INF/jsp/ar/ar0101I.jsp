<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!-- 파일업로드 -->
        <link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
        <script type="text/javascript" src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
        <script type="text/javascript" src="<c:url value='/js/layout/ar/ar0101ILayout.js'/>"></script>
        <!--
TODO 2. WIS 코드 팝업
-->
        <div id="subWrap">

            <article class="subConStit">
                <h6>의뢰정보</h6>
                <div class="tbBtnBox">
                    <button type="button" id="ar01Btn20" class="tbBtn">신규의뢰</button>
                    <button type="button" id="ar01Btn01" class="tbBtn">임시저장</button>
                    <button type="button" id="ar01Btn02" class="tbBtn">접수확정</button>
                    <button type="button" id="ar01Btn12" class="tbBtn">의뢰취소</button>
                </div>
            </article>

            <form id="hiddenForm" name="hiddenForm" onsubmit="return false;">
                <input type="hidden" id="reqSe1" name="reqSe1" value="${arReqVO.reqSe1}">
                <input type="hidden" id="reqSe2" name="reqSe2" value="${arReqVO.reqSe2}">
                <input type="hidden" id="reqSe3" name="reqSe3" value="${arReqVO.reqSe3}">
                <input type="hidden" id="reportSe" name="reportSe" value="${arReqVO.reportSe}">
                <input type="hidden" id="trsptState" name="trsptState" value="${arReqVO.trsptState}">
                <input type="hidden" id="reqFeeSe" name="reqFeeSe" value="${arReqVO.reqFeeSe}">
                <input type="hidden" id="sampleInfoSe" name="sampleInfoSe" value="${arReqVO.sampleInfoSe}">
                <input type="hidden" id="reqBrofc" name="reqBrofc" value="${arReqVO.reqBrofc}">
                <input type="hidden" id="smpDsusSe" name="smpDsusSe" value="${arReqVO.smpDsusSe}">

            </form>

            <form id="ar01InfoForm" name="ar01InfoForm" onsubmit="return false;">
                <input type="hidden" id="fileId" name="fileId" value="${arReqVO.fileId}">
                <input type="hidden" id="fileSe" name="fileSe" value="AR01">
                <input type="hidden" id="reqState" name="reqState" value="<c:out value='${arReqVO.reqState}'/>" />
                <input type="hidden" id="reqFeePay" name="reqFeePay" value="<c:out value='${arReqVO.reqFeePay}'/>" />


                <table class="tb02 mgT10 mgB20">
                    <tr>
                        <th class="wd10p ensTh">제목</th>
                        <td colspan="7">
                            <input type="text" id="reqTitle" name="reqTitle" class="wd100p inputCheck"
                                value="<c:out value='${arReqVO.reqTitle}'/>" class="wd50p">
                        </td>

                    </tr>
                    <tr>
                        <th class="ensTh">의뢰일자</th>
                        <td>
                            <!-- <div class="dateBox dateBox1">
					<input type="text" id="reqDt"  name="reqDt" class="inputCheck" value="<c:out value='${arReqVO.reqDt}'/>"  >
					</div>-->

                            <input type="text" id="reqDt" name="reqDt" value="<c:out value='${arReqVO.reqDt}'/>"
                                readonly="readonly">
                        </td>
                        <th class="wd10p">의뢰번호</th>
                        <td>
                            <input type="text" id="reqNo" name="reqNo" value="<c:out value='${arReqVO.reqNo}'/>"
                                readonly="readonly">
                        </td>
                        <th class="wd10p">의뢰점</th>
                        <td>
                            <select id="reqBrofc" name="reqBrofc" class="wd120"></select>
                        </td>

                    </tr>
                    <tr>
                        <th class="wd13p ensTh">의뢰부서</th>
                        <td>
                            <input type="hidden" id="sessionId" name="sessionId" value="${session.userId}" />
                            <input type="hidden" id="reqDeptCd" name="reqDeptCd"
                                value="<c:out value='${arReqVO.reqDeptCd}'/>" />
                            <input type="hidden" id="reqUserId" name="reqUserId"
                                value="<c:out value='${arReqVO.reqUserId}'/>" />
                            <input type="text" id="reqDeptNm" name="reqDeptNm" class="wd60p inputCheck"
                                value="<c:out value='${arReqVO.reqDeptNm}${arReqVO.reqUserNm}'/>" disabled="disabled" />
                            <button type="button" id="ar01Frm09" class="tbBtn">찾기</button>
                        </td>
                        <th>참조부서1</th>
                        <td>
                            <input type="hidden" id="refDept1Cd" name="refDept1Cd"
                                value="<c:out value='${arReqVO.refDept1Cd}'/>" />
                            <input type="hidden" id="refUser1Id" name="refUser1Id"
                                value="<c:out value='${arReqVO.refUser1Id}'/>" />
                            <input type="text" id="refDept1Nm" name="refDept1Nm" class="wd100p"
                                value="<c:out value='${arReqVO.refDept1Nm}${arReqVO.refUser1Nm}'/>" disabled="disabled">
                        </td>
                        <th>참조부서2</th>
                        <td>
                            <input type="hidden" id="refDept2Cd" name="refDept2Cd"
                                value="<c:out value='${arReqVO.refDept2Cd}'/>" />
                            <input type="hidden" id="refUser2Id" name="refUser2Id"
                                value="<c:out value='${arReqVO.refUser2Id}'/>" />
                            <input type="text" id="refDept2Nm" name="refDept2Nm" class="wd100p"
                                value="<c:out value='${arReqVO.refDept2Nm}${arReqVO.refUser2Nm}'/>" disabled="disabled">
                        </td>
                    </tr>
                    <tr>
                        <th class="thAccordion">의뢰업체명</th>
                        <td colspan="5">
                            <input type="text" id="entpNm" name="entpNm" class="wd90p"
                                value="<c:out value='${arReqVO.entpNm}'/>">
                            <button type="button" id="ar01Frm03" class="tbBtn">찾기</button>
                        </td>
                    </tr>
                    <tr>
                        <th>업체소재지</th>
                        <td colspan="5">
                            <input type="text" id="entpAddr" name="entpAddr" class="wd100p"
                                value="<c:out value='${arReqVO.entpAddr}'/>">
                        </td>
                    </tr>
                    <tr>
                        <th>담당자명</th>
                        <td>
                            <input type="text" id="entpChrg" name="entpChrg" class="wd100p"
                                value="<c:out value='${arReqVO.entpChrg}'/>">
                        </td>

                        <th class="wd10p">대표자명</th>
                        <td>
                            <input type="text" id="entpCeo" name="entpCeo" class="wd100p"
                                value="<c:out value='${arReqVO.entpCeo}'/>">
                        </td>
                        <th>영업허가/<BR>신고번호</th>
                        <td>
                            <input type="text" id="entpRegNo" name="entpRegNo" class="wd100p"
                                value="<c:out value='${arReqVO.entpRegNo}'/>">
                        </td>
                    </tr>
                    <tr>
                        <th>담당자연락처</th>
                        <td>
                            <input type="text" id="entpChrgTel" name="entpChrgTel" class="wd100p"
                                value="<c:out value='${arReqVO.entpChrgTel}'/>">
                        </td>
                        <th class="wd10p">업체FAX</th>
                        <td>
                            <input type="text" id="entpFax" name="entpFax" class="wd100p"
                                value="<c:out value='${arReqVO.entpFax}'/>">
                        </td>
                        <th>업체TEL</th>
                        <td>
                            <input type="text" id="entpTel" name="entpTel" class="wd100p"
                                value="<c:out value='${arReqVO.entpTel}'/>">
                        </td>

                    </tr>
                </table>

                <article class="subConStit">
                    <h6>의뢰 내용</h6>
                </article>

                <table class="tb02 mgT10 mgB20">
                    <tr>
                        <th class="wd10p ensTh">의뢰구분</th>
                        <td colspan="2">
                            <select id="reqSe1" name="reqSe1" class="wd30p"></select>
                            <select id="reqSe2" name="reqSe2" class="wd30p"></select>
                            <select id="reqSe3" name="reqSe3" class="wd30p"></select>
                        </td>

                        <th class="ensTh" class="wd14p">분야</th>
                        <td colspan="2">
                            <c:forEach var="labDept" items="${arReqVO.labLst}" varStatus="status">
                                <label>
                                    <input type="checkBox" id="recptDept${status.index}" name="recptDept"
                                        value="<c:out value='${labDept.labDeptCd}'/>" <c:if
                                        test="${!empty labDept.labState}"> checked="checked"</c:if> >
                                    <c:out value='${labDept.labDeptNm}' />
                                </label>
                            </c:forEach>
                        </td>

                    </tr>
                    <tr id="complain">
                        <th>클레임</th>
                        <td colspan="5">
                            <input type="hidden" id="complainIdx" name="complainIdx"
                                value="<c:out value='${arReqVO.complainIdx}'/>">
                            <input type="text" class="wd50p" id="complainNm" name="complainNm"
                                value="<c:out value='${arReqVO.complainNm}'/>" disabled="disabled">
                            <button type="button" id="ar01Frm04" name="ar01Frm04" class="tbBtn">찾기</button>
                        </td>
                    </tr>
                    <tr id="tkawy">
                        <th>대외기관</th>
                        <td colspan="5">
                            <input type="hidden" id="tkawyIdx" name="tkawyIdx"
                                value="<c:out value='${arReqVO.tkawyIdx}'/>">
                            <input type="text" class="wd50p" id="tkawyNm" name="tkawyNm"
                                value="<c:out value='${arReqVO.tkawyNm}'/>" disabled="disabled">
                            <button type="button" id="ar01Frm08" name="ar01Frm08" class="tbBtn">찾기</button>
                        </td>
                    </tr>
                    <tr>
                        <th class="wd8p">
                            <label>
                                <input type="checkbox" id="reReqChk" name="reReqChk" <c:if
                                    test="${arReqVO.reReqIdx != '' && arReqVO.reReqIdx != null}"> checked="checked"
                                </c:if>>
                                재검
                            </label>
                        </th>
                        <td>
                            <input type="hidden" id="reReqIdx" name="reReqIdx"
                                value="<c:out value='${arReqVO.reReqIdx}'/>">
                            <input type="text" id="reReqNm" name="reReqNm" value="<c:out value='${arReqVO.reReqNm}'/>"
                                disabled="disabled" class="wd75p">
                            <button type="button" id="ar01Frm05" class="tbBtn">찾기</button>
                        </td>
                        <th>온도</th>
                        <td>
                            <input type="text" id="tprt" name="tprt" value="<c:out value='${arReqVO.tprt}'/>"
                                class="wd90p">℃
                        </td>
                        <th class="wd11p">운반상태</th>
                        <td>
                            <select id="trsptState" name="trsptState" class="wd100p"></select>
                        </td>

                    </tr>
                    <tr>
                        <th>수수료</th>
                        <td class="wd30p">
                            <label>
                                <input type="radio" id="reqFeeType1" name="reqFeeType" value="1"> 직접입력
                            </label>
                            <label>
                                <input type="radio" id="reqFeeType2" name="reqFeeType" value="2"> 항목수수료
                            </label>
                            <label>
                                <input type="radio" id="reqFeeType3" name="reqFeeType" value="3"> 견적수수료
                            </label>
                        </td>
                        <th>시료 도착일</th>
                        <td>
                            <div class="dateBox dateBox1"><input type="text" id="sampleArivDt" name="sampleArivDt"
                                    value="<c:out value='${arReqVO.sampleArivDt}'/>">
                        </td>
                        <th>견적서</th>
                        <td>
                            <input type="text" id="estNm" name="estNm" class="wd60p" value="" disabled="disabled">
                            <input type="hidden" id="estIdx" name="estIdx">
                            <button type="button" id="ar01Frm07" class="tbBtn">찾기</button>
                        </td>
                    </tr>
                    <tr>
                        <th>합계금액</th>
                        <td>
                            <input type="text" id="reqFee" name="reqFee" value="<c:out value='${arReqVO.reqFee}'/>"
                                disabled="disabled" class="wd90p"> 원
                        </td>
                        <th>수수료 구분</th>
                        <td>
                            <select id="reqFeeSe" name="reqFeeSe" class="wd100p"></select>
                        </td>

                        <th>처리기한</th>
                        <td>
                            <div class="dateBox dateBox1"><input type="text" id="deadlineDt" name="deadlineDt"
                                    value="<c:out value='${arReqVO.deadlineDt}'/>">
                        </td>

                    </tr>
                    <tr>
                        <th class="wd12p">점 담당</th>
                        <td>
                            <input type="hidden" id="brofcId" name="brofcId"
                                value="<c:out value='${arReqVO.brofcId}'/>">
                            <input type="text" id="brofcNm" name="brofcNm" value="<c:out value='${arReqVO.brofcNm}'/>"
                                disabled="disabled" class="wd75p">
                            <button type="button" id="ar01Frm06" class="tbBtn">찾기</button>
                        </td>
                        <th class="wd11p ensTh">성적서양식</th>
                        <td>
                            <select id="reportSe" name="reportSe"></select>
                        </td>
                        <th class="ensTh">품질책임자</th>
                        <td>
                            <select id="qultId" name="qultId" class="inputCheck wd100p">
                                <c:forEach var="scrInfoLst" items="${arReqVO.scrInfoLst}" varStatus="status">
                                    <option value="<c:out value='${scrInfoLst.userId}'/>" <c:if
                                        test="${scrInfoLst.userId == arReqVO.qultId}"> selected="selected"</c:if> >
                                        <c:out value='${scrInfoLst.userNm}' />
                                    </option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>특이사항</th>
                        <td colspan="3">
                            <textarea id="spclCmt" name="spclCmt" style="min-height:50px;"><c:out
                            value='${arReqVO.spclCmt}'/></textarea>
                        </td>
                        <th>시료반환</th>
                        <td>
                            <select id="smpDsusSe" name="smpDsusSe"></select>
                        </td>
                    </tr>

                    <tr>
                        <th>첨부파일</th>
                        <td colspan="9">
                            <div id="fileManageDiv">
                                <div id="fileuploader">파일추가</div>
                                <div id="fileuploaderOutput"></div>

                            </div>
                        </td>
                    </tr>
                </table>
                1. 시험결과에 적합성 진술을 요청하는 경우, 적합성 진술범위와 의사결정규칙에 대해 의견 작성 부탁드립니다.<br>
                2. 별도 의사결정규칙을 제시하지 않는 경우, 연구소에서 의사결정규칙을 협의하여 결정하도록 하겠습니다.<br>
                3. '성적서 양식' 선택에서 kOLAS 성적서를 선택하지 않을시, 인정분야 및 범위 내에서 KS Q ISO/IEC 17025 및 인정기준에 따라 <br>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;성적서가 발급되지 않으며, 해당 성적서는 KOLAS 인정 및 KS Q ISO/IEC 17025와 관련된 효력이 발생 되지
                않습니다.<br><br>
                <article class="subConStit">
                    <h6>시료정보</h6>
                    <select class="mgL5 wd120" id="sampleInfoSe" name="sampleInfoSe"></select>
                    <div class="tbBtnBox">
                        <input type="text" id="smpCopyCnt" name="smpCopyCnt" value="1" class="wd60 mgR3"> 개
                        <button type="button" id="ar01Btn03" class="tbBtn mgL5">시료복사</button>
                        <button type="button" id="ar01Btn04" class="tbBtn">시료추가</button>
                        <button type="button" id="ar01Btn05" class="tbBtn">삭제</button>
                        <button type="button" id="ar01Btn06" class="tbBtn">저장</button>
                        <button type="button" id="ar01Btn13" class="tbBtn">시료구분표출력</button>
                    </div>
                </article>

            </form>

            <div id="grid_wrap" class="gridResize"></div>

            <article class="subConStit">
                <h6>시험항목</h6>
                <div class="tbBtnBox">
                    <label>
                        <input type="checkbox" id="allSmpItmChk" name="allSmpItmChk"> 일괄등록
                    </label>
                    <button type="button" id="ar01Btn07" class="tbBtn mgL5">기준적용</button>
                    <button type="button" id="ar01Btn09" class="tbBtn">추가</button>
                    <button type="button" id="ar01Btn10" class="tbBtn">삭제</button>
                    <button type="button" id="ar01Btn11" class="tbBtn">저장</button>
                </div>
            </article>

            <div id="grid2_wrap" class="gridResize"></div>
            <div id="popDiv"></div>

        </div>

        <script>
            //의뢰부서 선택 팝업
            $("#ar01Frm09").unbind("click");
            $('#ar01Frm09').click(function () {
                var param = {};
                param.reqDeptCd = $("#reqDeptCd").val();
                param.reqUserId = $("#reqUserId").val();
                param.reqDeptNm = $("#reqDeptNm").val();
                param.refDept1Cd = $("#refDept1Cd").val();
                param.refUser1Id = $("#refUser1Id").val();
                param.refDept1Nm = $("#refDept1Nm").val();
                param.refDept2Cd = $("#refDept2Cd").val();
                param.refUser2Id = $("#refUser2Id").val();
                param.refDept2Nm = $("#refDept2Nm").val();

                $('#popDiv').on("click", "input[type=reset]", function () {
                    $('.popup_bg, .popContentHalf').fadeOut(500);
                    $('.popupWrap').remove();
                });

                $('.popup_bg').fadeIn(200);

                fnPopViewHalf("popDiv", '/cm/cm0401P.lims', param);
            });
        </script>