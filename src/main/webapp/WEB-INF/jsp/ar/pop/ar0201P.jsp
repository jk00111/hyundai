<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE HTML>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=IE9" charset="utf-8">
    <title>의뢰정보</title>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/reset.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/theme.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/common.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/contents.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/sub.css'/>"/>
    <link rel="stylesheet" media="screen" type="text/css" href="<c:url value='/css/layout.css'/>"/>

    <script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>
    <script type="text/javascript" src="<c:url value='/js/cmm/lims.com.js'/>"></script>
    <script type="text/javascript">
        $(document).ready(() => {
            initFile("fileManageDiv", '${arReqVO.fileId}');
            initEvent();
        });

        function initFile(divId, fileId) {
            var json = fnAjaxAction("/selectFileList.lims", {fileId: fileId});
            var html = "";
            if (json != null && json.length > 0) {
                for (var idx in json) {
                    var fileIdx = Number(idx) + 1;
                    html += "<a href='/downLoadFile.lims?fileId=" + json[idx].fileId + "&fileSeq=" + json[idx].fileSeq + "' download>";
                    html += fileIdx + ". " + json[idx].fileNm + "<br>";
                    html += "</a>";
                }
                $('#' + divId).html(html);
            }
        }

        function initEvent() {
            $('#popBtn').click(() => {
                window.close();
            });
        }
    </script>
</head>

<body>

<div id="popWrap" style="background-color: white;">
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
            <th class="wd10p">클레임</th>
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
                <c:if test="${not empty arReqVO.tprt}">
                    <c:out value='${arReqVO.tprt}'/>&nbsp;℃
                </c:if>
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
                <c:choose>
                    <c:when test="${empty arReqVO.itmCnt}">
                        <c:out value="${arReqVO.testItmNmLst}"/>
                    </c:when>
                    <c:otherwise>
                        <c:out value="${arReqVO.itmCnt}"/>
                    </c:otherwise>
                </c:choose>
            </td>
            <th>시료갯수</th>
            <td>
                <input type="hidden" id="smpCnt" name="smpCnt" value="<c:out value='${arReqVO.smpCnt}'/>">
                <c:if test="${arReqVO.smpCnt > 0}">
                    <c:out value='${arReqVO.smpCnt}'/> 개
                </c:if>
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
            <td>
                <label><c:out value='${arReqVO.qultNm}'/></label>
            </td>
            <th>의뢰점</th>
            <td>
                <label><c:out value='${arReqVO.reqBrofcNm}'/></label>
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
                            <input type="hidden" id="recptDept${status.index}" name="recptDept"
                                   value="<c:out value='${labDept.labDeptCd}'/>"/>
                        </c:if>
                        <label><c:out value='${labDept.labDeptNm}'/></label>
                    </td>
                    <th>기술책임자</th>
                    <td>
                        <c:if test="${labDept.labCd eq arReqVO.rceptDeptCd}">
                            <select id="skilId" name="skilId">
                                <option value="">선택</option>
                                <c:forEach var="scrInfoLst" items="${arReqVO.scrInfoLst}" varStatus="status">
                                    <option value="<c:out value='${scrInfoLst.userId}'/>" <c:if
                                            test="${scrInfoLst.userId == labDept.skilId}"> selected="selected"</c:if>>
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

    <article class="subConStit">
        <div class="tbBtnBox">
            <button type="button" id="popBtn" class="tbBtn">닫기</button>
        </div>
    </article>


</div>

</body>