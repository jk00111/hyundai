package iit.hdLims.rs.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Rs05SubVO {
    private String mdumDiarIdx;
    private String diarSeq;
    private String analsDt;
    private String mdumMakeIdx;
    private String etc;
    private String substId;
    private String subst2Id;
    private String skilId;
    private String skil2Id;
    private String strinDiarIdx;

    public String getMdumDiarIdx() {
        return mdumDiarIdx;
    }

    public void setMdumDiarIdx(String mdumDiarIdx) {
        this.mdumDiarIdx = mdumDiarIdx;
    }

    public String getDiarSeq() {
        return diarSeq;
    }

    public void setDiarSeq(String diarSeq) {
        this.diarSeq = diarSeq;
    }

    public String getAnalsDt() {
        return analsDt;
    }

    public void setAnalsDt(String analsDt) {
        this.analsDt = analsDt;
    }

    public String getMdumMakeIdx() {
        return mdumMakeIdx;
    }

    public void setMdumMakeIdx(String mdumMakeIdx) {
        this.mdumMakeIdx = mdumMakeIdx;
    }

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getSubstId() {
        return substId;
    }

    public void setSubstId(String substId) {
        this.substId = substId;
    }

    public String getSubst2Id() {
        return subst2Id;
    }

    public void setSubst2Id(String subst2Id) {
        this.subst2Id = subst2Id;
    }

    public String getSkilId() {
        return skilId;
    }

    public void setSkilId(String skilId) {
        this.skilId = skilId;
    }

    public String getSkil2Id() {
        return skil2Id;
    }

    public void setSkil2Id(String skil2Id) {
        this.skil2Id = skil2Id;
    }

    public String getStrinDiarIdx() {
        return strinDiarIdx;
    }

    public void setStrinDiarIdx(String strinDiarIdx) {
        this.strinDiarIdx = strinDiarIdx;
    }
}
