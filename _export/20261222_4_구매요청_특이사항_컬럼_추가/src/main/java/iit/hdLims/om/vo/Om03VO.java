package iit.hdLims.om.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Om03VO {
    private String ordrIdx;
    private String ordrNo;
    private String mtlrCd;
    private String prdtCode;
    private String prdtName;
    private String mtlrClCd;
    private String mtlrClNm;
    private String ordrReqQy;
    private String prdtUnitname;
    private String prdtUnitcost;
    private String state;
    private List<Om03VO> addGrid;
    private List<Om03VO> uptGrid;
    private List<Om03VO> delGrid;
    private String prprStock;
    private String inCount;
    private String etc;
    private String ordrReqId;
    private String dstr;
    private String unit;
    private String prdtSpec;
    private String spclCmt; // 구매요청 특이사항 (OM_ORDR_REQ.SPCL_CMT)

    /************************************************************************************/

    public String getOrdrIdx() {
        return ordrIdx;
    }

    public void setOrdrIdx(String ordrIdx) {
        this.ordrIdx = ordrIdx;
    }

    public String getOrdrNo() {
        return ordrNo;
    }

    public void setOrdrNo(String ordrNo) {
        this.ordrNo = ordrNo;
    }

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

    public String getPrdtName() {
        return prdtName;
    }

    public void setPrdtName(String prdtName) {
        this.prdtName = prdtName;
    }

    public String getMtlrClCd() {
        return mtlrClCd;
    }

    public void setMtlrClCd(String mtlrClCd) {
        this.mtlrClCd = mtlrClCd;
    }

    public String getMtlrClNm() {
        return mtlrClNm;
    }

    public void setMtlrClNm(String mtlrClNm) {
        this.mtlrClNm = mtlrClNm;
    }

    public String getOrdrReqQy() {
        return ordrReqQy;
    }

    public void setOrdrReqQy(String ordrReqQy) {
        this.ordrReqQy = ordrReqQy;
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

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public List<Om03VO> getAddGrid() {
        return addGrid;
    }

    public void setAddGrid(List<Om03VO> addGrid) {
        this.addGrid = addGrid;
    }

    public List<Om03VO> getUptGrid() {
        return uptGrid;
    }

    public void setUptGrid(List<Om03VO> uptGrid) {
        this.uptGrid = uptGrid;
    }

    public List<Om03VO> getDelGrid() {
        return delGrid;
    }

    public void setDelGrid(List<Om03VO> delGrid) {
        this.delGrid = delGrid;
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

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getOrdrReqId() {
        return ordrReqId;
    }

    public void setOrdrReqId(String ordrReqId) {
        this.ordrReqId = ordrReqId;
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

    public String getSpclCmt() {
        return spclCmt;
    }

    public void setSpclCmt(String spclCmt) {
        this.spclCmt = spclCmt;
    }
}
