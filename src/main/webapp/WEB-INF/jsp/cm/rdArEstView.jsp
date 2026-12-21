<%
	String svrAddr = request.getServerName();
	int    svrPort = request.getServerPort();
	String context = request.getContextPath();

	String serverRul = "http://" + svrAddr +":"+ svrPort + "/rd/";
	String rdAgentServer = " /rf [http://10.100.10.70:19756/RDServer/rdagent.jsp]  /rui [admin] /rpw [admin ] /rsn [LIMSConnection]";
	//String rdAgentServer = " /rf [http://ro.hyundaigreenfood.com/RDServer/rdagent.jsp]  /rui [admin] /rpw [admin ] /rsn [GFConnection]";
	if(svrAddr.equals("limspt.hyundaigreenfood.com")){
		//운영
		rdAgentServer = " /rf [http://ro.hyundaigreenfood.com/RDServer/rdagent.jsp]  /rui [admin] /rpw [admin ] /rsn [LIMSConnection]";
	}

	if(svrAddr.equals("webpt.hyundaigreenfood.com")){
		//운영
		rdAgentServer = " /rf [http://ro.hyundaigreenfood.com/RDServer/rdagent.jsp]  /rui [admin] /rpw [admin ] /rsn [LIMSConnection]";
	}

%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE HTML>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=5,chrome=IE9" charset="utf-8">
<title>상세보기</title>
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.3.min.js'/>"></script>
<script type="text/javascript">
var timer = null;
$(document).ready(function() {
	var estIdx = "${estIdx}";
	var fileName = "${reportNm}";
	var serverUrl = "<%=serverRul%>";
	var rdAgentServer = "<%=rdAgentServer%>";
	var openFileName = serverUrl + fileName;
	var param = "/rcontype [RDAGENT]"+rdAgentServer;
				param = param + "/riprnmargin /rv ";
				param = param + "EST_IDX[" + estIdx + "] ";
	rdViewer.AutoAdjust = false;
	rdViewer.ZoomRatio = 100;
	rdViewer.disabletoolbar (0);    //저장
	rdViewer.disabletoolbar (13);   //엑셀
	rdViewer.disabletoolbar (14);   //한글
	//rdViewer.disabletoolbar (15); //pdf
	rdViewer.disabletoolbar (16);   //ppt
	rdViewer.disabletoolbar (17);   //워드
	rdViewer.FileOpen(openFileName,param);
});
</script>
</head>
<body>
<span style="font-size:9pt;">이 문서는 <B>조선일보명조</B> 폰트에 최적화 되어 있습니다  <a href="http://software.naver.com/software/summary.nhn?softwareId=MFS_109604#" target="_blank">[폰트다운로드]</a></span>
<OBJECT id=rdViewer
   classid="clsid:5A7B56B3-603D-4953-9909-1247D41967F8"
  codebase="./cab/rdviewer50u.cab#VERSION=5,0,0,388"
	  name=rdViewer width=100% height=100%>
</OBJECT>

</body>