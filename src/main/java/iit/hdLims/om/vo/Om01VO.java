package iit.hdLims.om.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Om01VO extends Om07VO {
    private String notInCount;
    private String inCount;
    private String mtlrClCd;
    private String prdtCode;
    private String hMtlrCd;
    private String casNo;
    private String fileId;
    private String ordrYr;
    private String ordrMt;
    private String inMonth;
    private String outMonth;
    private String ordrMonth;
    private String bInCount;
    private String bNotInCount;
    private String fileyn;
    private String dgsYn;
    private String prhbYn;
    private String permYn;
    private String rstrYn;
    private String toxYn;
    private String acdYn;
    private String etc;
    private String prprStock;
    private String dstr;
    private String unit;
    private String prdtSpec;
    private String qtyPerUnit;
    private String dspsDt;

    /********************************************************************************/

    public String getNotInCount() {
        return notInCount;
    }

    public void setNotInCount(String notInCount) {
        this.notInCount = notInCount;
    }

    public String getInCount() {
        return inCount;
    }

    public void setInCount(String inCount) {
        this.inCount = inCount;
    }

    public String getMtlrClCd() {
        return mtlrClCd;
    }

    public void setMtlrClCd(String mtlrClCd) {
        this.mtlrClCd = mtlrClCd;
    }

    public String getPrdtCode() {
        return prdtCode;
    }

    public void setPrdtCode(String prdtCode) {
        this.prdtCode = prdtCode;
    }

    public String gethMtlrCd() {
        return hMtlrCd;
    }

    public void sethMtlrCd(String hMtlrCd) {
        this.hMtlrCd = hMtlrCd;
    }

    public String getCasNo() {
        return casNo;
    }

    public void setCasNo(String casNo) {
        this.casNo = casNo;
    }

    public String getFileId() {
        return fileId;
    }

    public void setFileId(String fileId) {
        this.fileId = fileId;
    }

    public String getOrdrYr() {
        return ordrYr;
    }

    public void setOrdrYr(String ordrYr) {
        this.ordrYr = ordrYr;
    }

    public String getOrdrMt() {
        return ordrMt;
    }

    public void setOrdrMt(String ordrMt) {
        this.ordrMt = ordrMt;
    }

    public String getInMonth() {
        return inMonth;
    }

    public void setInMonth(String inMonth) {
        this.inMonth = inMonth;
    }

    public String getOutMonth() {
        return outMonth;
    }

    public void setOutMonth(String outMonth) {
        this.outMonth = outMonth;
    }

    public String getOrdrMonth() {
        return ordrMonth;
    }

    public void setOrdrMonth(String ordrMonth) {
        this.ordrMonth = ordrMonth;
    }

    public String getbInCount() {
        return bInCount;
    }

    public void setbInCount(String bInCount) {
        this.bInCount = bInCount;
    }

    public String getbNotInCount() {
        return bNotInCount;
    }

    public void setbNotInCount(String bNotInCount) {
        this.bNotInCount = bNotInCount;
    }

    public String getFileyn() {
        return fileyn;
    }

    public void setFileyn(String fileyn) {
        this.fileyn = fileyn;
    }

    public String getDgsYn() {
        return dgsYn;
    }

    public void setDgsYn(String dgsYn) {
        this.dgsYn = dgsYn;
    }

    public String getPrhbYn() {
        return prhbYn;
    }

    public void setPrhbYn(String prhbYn) {
        this.prhbYn = prhbYn;
    }

    public String getPermYn() {
        return permYn;
    }

    public void setPermYn(String permYn) {
        this.permYn = permYn;
    }

    public String getRstrYn() {
        return rstrYn;
    }

    public void setRstrYn(String rstrYn) {
        this.rstrYn = rstrYn;
    }

    public String getToxYn() {
        return toxYn;
    }

    public void setToxYn(String toxYn) {
        this.toxYn = toxYn;
    }

    public String getAcdYn() {
        return acdYn;
    }

    public void setAcdYn(String acdYn) {
        this.acdYn = acdYn;
    }

    @Override
    public String getEtc() {
        return etc;
    }

    @Override
    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getPrprStock() {
        return prprStock;
    }

    public void setPrprStock(String prprStock) {
        this.prprStock = prprStock;
    }

    public String getDstr() {
        return dstr;
    }

    public void setDstr(String dstr) {
        this.dstr = dstr;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getPrdtSpec() {
        return prdtSpec;
    }

    public void setPrdtSpec(String prdtSpec) {
        this.prdtSpec = prdtSpec;
    }

    public String getQtyPerUnit() {
        return qtyPerUnit;
    }

    public void setQtyPerUnit(String qtyPerUnit) {
        this.qtyPerUnit = qtyPerUnit;
    }

    public String getDspsDt() {
        return dspsDt;
    }

    public void setDspsDt(String dspsDt) {
        this.dspsDt = dspsDt;
    }
}
