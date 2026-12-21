package iit.hdLims.ad.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Ad01SubVO {
    private String diarSeq;
    private String mdumMakeIdx;
    private String fileIdDtl;
    private String mcrnDiarIdx;
    private String etc;
    private String smpNo;
    private String itmSeq;
    private String reqNo;
    private String rstVal;
    private String cmplDt;

    public String getDiarSeq() {
        return diarSeq;
    }

    public void setDiarSeq(String diarSeq) {
        this.diarSeq = diarSeq;
    }

    public String getMdumMakeIdx() {
        return mdumMakeIdx;
    }

    public void setMdumMakeIdx(String mdumMakeIdx) {
        this.mdumMakeIdx = mdumMakeIdx;
    }

    public String getFileIdDtl() {
        return fileIdDtl;
    }

    public void setFileIdDtl(String fileIdDtl) {
        this.fileIdDtl = fileIdDtl;
    }

    public String getMcrnDiarIdx() {
        return mcrnDiarIdx;
    }

    public void setMcrnDiarIdx(String mcrnDiarIdx) {
        this.mcrnDiarIdx = mcrnDiarIdx;
    }

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getSmpNo() {
        return smpNo;
    }

    public void setSmpNo(String smpNo) {
        this.smpNo = smpNo;
    }

    public String getItmSeq() {
        return itmSeq;
    }

    public void setItmSeq(String itmSeq) {
        this.itmSeq = itmSeq;
    }

    public String getReqNo() {
        return reqNo;
    }

    public void setReqNo(String reqNo) {
        this.reqNo = reqNo;
    }

    public String getRstVal() {
        return rstVal;
    }

    public void setRstVal(String rstVal) {
        this.rstVal = rstVal;
    }

    public String getCmplDt() {
        return cmplDt;
    }

    public void setCmplDt(String cmplDt) {
        this.cmplDt = cmplDt;
    }
}
