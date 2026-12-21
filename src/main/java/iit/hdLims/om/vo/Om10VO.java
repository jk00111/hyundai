package iit.hdLims.om.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Om10VO extends Om10SubVO {
    private String mtlrCd;
    private String prdtCode;
    private String mtlrIdx;
    private String mtlrChrgId;
    private String chngId;
    private String chngDtae;
    private String mtlrChrgNm;
    private String prdtName;
    private String prdtUnitname;
    private String prdtUnitcost;
    private String prdtInqty;
    private String prdtSpec;
    private List<Om10SubVO> addLst;
    private List<Om10SubVO> uptLst;
    private List<Om10VO> addMlst;
    private List<Om10VO> delMlst;
    private List<Om10VO> uptMlst;
    private String keyCode;
    private String userId;
    private String etc;
    private String prprStock;
    private String inCount;
    private String dstr;
    private String unit;
    private String mnfct;
    private String capacity;
    private String qtyPerUnit;

    /*******************************************************************************************************************/

    public String getMtlrCd() {
        return mtlrCd;
    }

    public void setMtlrCd(String mtlrCd) {
        this.mtlrCd = mtlrCd;
    }

    public String getPrdtCode() {
        return prdtCode;
    }

    public void setPrdtCode(String prdtCode) {
        this.prdtCode = prdtCode;
    }

    public String getMtlrIdx() {
        return mtlrIdx;
    }

    public void setMtlrIdx(String mtlrIdx) {
        this.mtlrIdx = mtlrIdx;
    }

    public String getMtlrChrgId() {
        return mtlrChrgId;
    }

    public void setMtlrChrgId(String mtlrChrgId) {
        this.mtlrChrgId = mtlrChrgId;
    }

    public String getChngId() {
        return chngId;
    }

    public void setChngId(String chngId) {
        this.chngId = chngId;
    }

    public String getChngDtae() {
        return chngDtae;
    }

    public void setChngDtae(String chngDtae) {
        this.chngDtae = chngDtae;
    }

    public String getMtlrChrgNm() {
        return mtlrChrgNm;
    }

    public void setMtlrChrgNm(String mtlrChrgNm) {
        this.mtlrChrgNm = mtlrChrgNm;
    }

    public String getPrdtName() {
        return prdtName;
    }

    public void setPrdtName(String prdtName) {
        this.prdtName = prdtName;
    }

    public String getPrdtUnitname() {
        return prdtUnitname;
    }

    public void setPrdtUnitname(String prdtUnitname) {
        this.prdtUnitname = prdtUnitname;
    }

    public String getPrdtUnitcost() {
        return prdtUnitcost;
    }

    public void setPrdtUnitcost(String prdtUnitcost) {
        this.prdtUnitcost = prdtUnitcost;
    }

    public String getPrdtInqty() {
        return prdtInqty;
    }

    public void setPrdtInqty(String prdtInqty) {
        this.prdtInqty = prdtInqty;
    }

    public String getPrdtSpec() {
        return prdtSpec;
    }

    public void setPrdtSpec(String prdtSpec) {
        this.prdtSpec = prdtSpec;
    }

    public List<Om10SubVO> getAddLst() {
        return addLst;
    }

    public void setAddLst(List<Om10SubVO> addLst) {
        this.addLst = addLst;
    }

    public List<Om10SubVO> getUptLst() {
        return uptLst;
    }

    public void setUptLst(List<Om10SubVO> uptLst) {
        this.uptLst = uptLst;
    }

    public List<Om10VO> getAddMlst() {
        return addMlst;
    }

    public void setAddMlst(List<Om10VO> addMlst) {
        this.addMlst = addMlst;
    }

    public List<Om10VO> getDelMlst() {
        return delMlst;
    }

    public void setDelMlst(List<Om10VO> delMlst) {
        this.delMlst = delMlst;
    }

    public List<Om10VO> getUptMlst() {
        return uptMlst;
    }

    public void setUptMlst(List<Om10VO> uptMlst) {
        this.uptMlst = uptMlst;
    }

    public String getKeyCode() {
        return keyCode;
    }

    public void setKeyCode(String keyCode) {
        this.keyCode = keyCode;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getPrprStock() {
        return prprStock;
    }

    public void setPrprStock(String prprStock) {
        this.prprStock = prprStock;
    }

    public String getInCount() {
        return inCount;
    }

    public void setInCount(String inCount) {
        this.inCount = inCount;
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

    public String getMnfct() {
        return mnfct;
    }

    public void setMnfct(String mnfct) {
        this.mnfct = mnfct;
    }

    public String getCapacity() {
        return capacity;
    }

    public void setCapacity(String capacity) {
        this.capacity = capacity;
    }

    public String getQtyPerUnit() {
        return qtyPerUnit;
    }

    public void setQtyPerUnit(String qtyPerUnit) {
        this.qtyPerUnit = qtyPerUnit;
    }
}