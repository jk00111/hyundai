<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript">
var edcList = null;
$(document).ready(function() {

	//imgResizeTo(document.getElementById('testImg'), 200);
	/* $('.matchHeight').matchHeight({
		target: $('.subRightCon')
	}); */

	var choiceList = [{code:"subject",codeName:"제목"},
	                  {code:"content",codeName:"내용"}
					 ];
	jsonComboForm("choice", "CHOICE", null, "gudlSeachForm", choiceList);
	var choiceList = [{code:"tkawyObj",codeName:"점검목적"}, {code:"tkawyInsttNm",codeName:"소속"}];
	var decDtaSeLst = fnAjaxAction("/cm01/selectCodeCombo.hdwp", {code:"P02"});
	jsonComboForm("decDtaSe", "CHOICE", null,"gudlSeachForm", decDtaSeLst);

	searchEdcLst();
	btnEvent();

	if('${session.labSeYn}'=='Y'){
		$('#in04Btn02').show();
		//in04Btn02.style.display = '';
	}else if('${session.labSeYn}'=='N'){
		$('#in04Btn02').hide();
		//in04Btn02.style.display = 'none';
	};
});

function btnEvent(){
    //조회
    $('#in04Btn01').click(function() {
    	searchEdcLst();
    });

    //등록
    $('#in04Btn02').click(function() {
    	fnViewPage('in/in0401i.hdwp', 'contents', null);
    });

    //수정
    $('#edcList').on('click', 'article .ptTbDcs',  function(){
    	var labSeYn = '${session.labSeYn}';
    	var userId = '${session.userId}';
    	var createId = $(this).parent().find('#createId').val();
    	if(labSeYn == 'Y' || userId == createId){
    		var edcDtaIdx = $(this).find('input[id=edcDtaIdx]').val();
        	var param = {edcDtaIdx:edcDtaIdx};
        		param.viewMode = 'view';
        		param.createId = createId;
        //	alert(JSON.stringify(param));
        	fnViewPage('in/in0401i.hdwp', 'contents', param);
    	}
    });

    $('.bbsPageBox').find("input").on("keypress", function(e){
    	var charCode = e.which||e.keyCode;
    	if(charCode > 31 && (charCode < 48 || charCode > 57)){
    		alert('숫자만 입력하세요');
    		return false;
    	}
    	return true;
	});

    //page
    $('.bbsPageBox').find('button').off("click").on("click", function(e){
    	var btnId =  $(this).attr("id");
    	var pageIndex = Number($(this).parent().find("input").val());
		var currentNum = 0;
    	if(btnId == "prev"){
    		currentNum = pageIndex-1;
    	}else if(btnId == "next"){
			currentNum = pageIndex+1;
		}
    	var maxPage = $(this).parent().find("#maxPage").val();
    	var pagboolean = true;
    	if(currentNum == 0){
    		alert('처음 페이지입니다.');
    		pagboolean = false;
    	}else if(currentNum > maxPage){
    		alert('마지막 페이지입니다.');
    		pagboolean = false;
    	}
    	if(pagboolean){
    		$(this).parent().find("input").val(currentNum);
    		searchEdcLst();
    	}
    });
}
//교육자료 조회
function searchEdcLst(){

	var data = $("#gudlSeachForm").serializeFormJSON();
	data.pageSize = document.getElementById('pageSize').value;
	data.pageIndex = document.getElementById('pageIndex').value;
	var list = fnAjaxAction("in/selectEdcList.hdwp", data);

	$('#pageInfo').empty();
	$('#edcList').empty();
	if(list.length > 0){
		edcBbs(list);
		edcList = list;
	}
	$(window).trigger('resize');
}

//교육자료 리스트 생성
function edcBbs(list){
	var bbsHtml = "";
	$('#pageInfo').text("Total: "+list[0].total+", Page: "+list[0].pageIndex+"/"+list[0].maxPage);
	var maxPage =  (list[0].maxPage != null && fnIsNumeric(list[0].maxPage))?list[0].maxPage:0;
	$('#maxPage').val(maxPage);
	for(var idx in list){
		bbsHtml += "<article class='ptTb mgT20'>";
		// 상세 S
		bbsHtml += "<div class='ptTbDcs wd100p'><table class='tb02'>";
		bbsHtml += "<input type='hidden' id='edcDtaIdx' name='edcDtaIdx' value='"+list[idx].edcDtaIdx+"'> </div>";
		bbsHtml += "<input type='hidden' id='createId' name='edcDtaIdx' value='"+list[idx].createId+"'><tbody>";
		//제목
		bbsHtml += "<tr><th>제목</th><td colspan='4'><span id='subject' style='cursor:pointer;'>"+list[idx].subject;
		//공개여부
		bbsHtml += list[idx].openYnKor+"</span></td></tr>";
		//등록일, 등록자
		bbsHtml += "<tr><th>등록일</th><td colspan='2'>"+list[idx].createDate+"</td>";
		bbsHtml += "<th>등록자</th><td colspan='2'>"+list[idx].userNm+"</td></tr>";
		//내용
		bbsHtml += "<tr><th>내용</th><td colspan='4'>"+list[idx].content+"</td></tr>";

		//파일첨부
		bbsHtml += "<tr><th>첨부파일</th><td>";
		if(list[idx].fileList != null && list[idx].fileList.length > 0){
			for(var i in list[idx].fileList){
				var fileIdx = Number(i) + 1;
				bbsHtml += "<a href='/downLoadFile.hdwp?fileId="+list[idx].fileList[i].fileId+"&fileSeq="+list[idx].fileList[i].fileSeq+"' download>";
				bbsHtml += fileIdx+". "+list[idx].fileList[i].fileNm+"<br>";
				bbsHtml += "</a>";
			}
		}
		bbsHtml += "</td></tr>";

		bbsHtml += "</tbody></table></div>";
		// 상세 E
		bbsHtml += "</article>";
	}
	$('#edcList').html(bbsHtml);
}

//이미지 리사이즈
function imgResizeTo(obj, limitHeight){
	var imgWidth  = 0;
	var imgHeight = 0;
	var imgRatio  = 0;
	var i = 0;

	if(obj == null) return;

	imgWidth   = obj.width;
	imgHeight  = obj.height;
	imgRatio   = 0

	if(limitHeight > limitHeight){
		imgRatio   = imgWidth * limitHeight / imgHeight;
		obj.height = limitHeight;
		obj.width  = imgRatio;
	}
}

</script>
<div id="in0401mDiv">

<article class="subConStit">
<h6>교육자료 조회</h6>
<div class="tbBtnBox">
	<button type = "button" id="in04Btn01" class="tbBtn">조회</button>
	<c:if test="${labSeYn eq 'Y'}">
	<button type = "button" id="in04Btn02" class="tbBtn">등록</button>
	</c:if>
</div>
</article>

<form id="gudlSeachForm" onsubmit="return false;">
<table class="tb02 mgT5 mgB5">
	<tr>
    <th class="wd10p">조회</th>
    <td colspan = "3">
    <select id="choice" name="choice" class="wd140"></select>
    <input type="text" id="choiceTx" name="choiceTx" class="wd360"/>
    </td>
    <th class="wd10p">분류</th>
    <td>
		 <select id="decDtaSe" name="decDtaSe" class="wd140">
	</td>
</table>
</form>

<article class="bbsPageBox">
<span id="pageInfo">Total: 215, Page: 1/8</span>

<div class="bbsPageBtnBox">
<span>page</span>
<button id="prev" class="bbsPageBtn mgL3"> ◀ </button>
<input type="text" id="pageIndex" class="bbsPageView mgL3 wd30" value="1">
<input type="hidden" id="maxPage" name="maxPage">
<button id="next" class="bbsPageBtn mgL3 mgR3"> ▶ </button>
<select id ="pageSize">
	<option>10</option>
	<option>20</option>
	<option>30</option>
	<option>40</option>
	<option>50</option>
</select>
</div>
</article>

<div id="edcList">
<article class="ptTb mgT15">
	<div class="ptTbDcs">
		<table class="tb02">
			<tbody>
				<tr>
					<th>제목</th>
					<td>내용</td>
				</tr>
				<tr>
					<th>등록일</th>
					<td>2015.12.30</td>
				</tr>
				<tr>
					<th>내용</th>
					<td>내용</td>
				</tr>
				<tr>
					<th>첨부파일</th>
					<td></td>
				</tr>
			</tbody>
		</table>
	</div>
</article>
</div>

</div>
