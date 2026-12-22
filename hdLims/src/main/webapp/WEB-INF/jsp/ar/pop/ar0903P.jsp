<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<body>
<section class="popupWrap">
    <div class="popup popContent wd60p">
        <div id="popContent">
            <article class="subConStit">
                <h6><label for="rstValTextArea">결과값 서술형 입력</label></h6>
            </article>
            <form name="rstValForm" id="rstValForm">
                <input type="text" id="popUpReqNo" name="reqNo" style="display: none;"
                       value="<c:out value='${vo.reqNo}'/>">
                <textarea name="rstVal" id="rstValTextArea"><c:out value='${vo.rstVal}'/></textarea>
            </form>
            <article class="subConStit">
                <div class="tbBtnBox">
                    <button type="button" id="inputResultValue" class="tbBtn">입력</button>
                    <input type="reset" id="closePopUp" value="닫기">
                </div>
            </article>
        </div>
    </div>
</section>
</body>

<script>
    $(() => {
        setEventOnAr0903PButtons();
    });

    function setEventOnAr0903PButtons() {
        // 입력 버튼 클릭
        document.getElementById("inputResultValue").addEventListener("click", () => {
            const rstVal = document.getElementById("rstValTextArea").value;
            const param = {rstVal};
            getDescriptionRstValPopUpParam(param);
            document.getElementById("closePopUp").click();
        });

        // 닫기 버튼 클릭
        document.getElementById("closePopUp").addEventListener("click", () => {
        });
    }
</script>