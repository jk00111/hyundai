<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 파일업로드 -->
<link rel="stylesheet" href="<c:url value='/css/fileUpload/uploadfile.css'/>">
<script src="<c:url value='/js/fileUpload/jquery.uploadfile.fix.js'/>"></script>
<script type="text/javascript">
    var fileObj;
    $(document).ready(function () {
        initAdFile();
    });

    function resetOm0101D() {
        if (!!fileObj) {
            fileObj.reset();
        }
        $('#om0101DForm input').each(function () {
            var id = $(this).prop("id");
            if (id !== 'fileSe')
                $('#' + id).val("");
        });
    }

    function saveOm0101D() {
        if ($('#prhbYn').prop('checked')) {
            $('#prhbYn').val('Y');
        }
        if ($('#permYn').prop('checked')) {
            $('#permYn').val('Y');
        }
        if ($('#rstrYn').prop('checked')) {
            $('#rstrYn').val('Y');
        }
        if ($('#toxYn').prop('checked')) {
            $('#toxYn').val('Y');
        }
        if ($('#acdYn').prop('checked')) {
            $('#acdYn').val('Y');
        }

        if (!$('#casNo').val() && !!fileObj) {
            alert("저장할 MSDS 정보가 없습니다.");
            return;
        }
        var data = $("#om0101DForm").serializeFormJSON();
        data.userId = '${session.userId}';
        var rSave = fnAjaxAction2("om/saveOm0101D.lims", JSON.stringify(data), 'POST');

        if (!!rSave && rSave > 0) {
            alert("MSDS 정보가 저장되었습니다.");
        }
    }

    function searchOm0101D(items) {
        var data = fnAjaxAction2("om/selectOm0101D.lims", JSON.stringify({mtlrCd: items.mtlrCd}), 'POST');
        if (!data.dgsYn) {
            data.dgsYn = "null";
            fn_form_bind("om0101DForm", data);
        }
        if (!data.mtlrCd) {
            $('#hMtlrCd').val(items.mtlrCd);
            return;
        }
        fn_form_bind("om0101DForm", data);
        if (!!fileObj) {
            fileObj.reset();
        }
        initAdFile();
    }

    function initAdFile() {
        var fileOptions = fileUploadOpt("om0101DForm", "fileId", "fileuploader");
        fileObj = $("#fileuploader").uploadFile(fileOptions);
    }
</script>
<div id="subWrap">
    <form id="om0101DForm" name="om0101DForm" onsubmit="return false;">
        <table class="tb02 mgT5 mgB5">
            <tr>
                <th>CAS번호</th>
                <td>
                    <input type="text" id="casNo" name="casNo" class="wd30p"/>
                    <input type="hidden" id="mtlrCd" name="mtlrCd"/>
                    <input type="hidden" id="hMtlrCd" name="hMtlrCd"/>
                </td>
            </tr>
            <tr>
                <th>첨부파일</th>
                <td>
                    <div id="fileManageDiv">
                        <input type="hidden" id="fileId" name="fileId"/>
                        <input type="hidden" id="fileSe" name="fileSe" value="OM01"/>
                        <div id="fileuploader">파일추가</div>
                        <div id="fileuploaderOutput"></div>
                    </div>
                </td>
            </tr>
            <tr>
                <th>위험물 지정 시약</th>
                <td>
                    <input type="radio" id="dgsYn" name="dgsYn" value="A" style="display:none"/>
                    <label>
                        <input type="radio" id="dgsYn" name="dgsYn" value="Y" checked/> Yes
                    </label>
                    <label>
                        <input type="radio" id="dgsYn" name="dgsYn" value="N"/> No
                    </label>
                </td>
            </tr>
            <tr>
                <th>물질 분류</th>
                <td>
                    <label>
                        <input type="checkbox" id="prhbYn" name="prhbYn" value="Y"/>금지물질
                    </label>
                    <label>
                        <input type="checkbox" id="permYn" name="permYn" value="Y"/>허가물질
                    </label>
                    <label>
                        <input type="checkbox" id="rstrYn" name="rstrYn" value="Y"/>제한물질
                    </label>
                    <label>
                        <input type="checkbox" id="toxYn" name="toxYn" value="Y"/>유독물질
                    </label>
                    <label>
                        <input type="checkbox" id="acdYn" name="acdYn" value="Y"/>사고대비물질
                    </label>
                </td>
            </tr>
        </table>
    </form>
</div>