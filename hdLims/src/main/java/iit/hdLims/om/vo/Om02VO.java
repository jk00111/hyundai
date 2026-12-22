package iit.hdLims.om.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Om02VO {
	//fix
	private String ordrIdx;
    private String mtlrClCd;
    private String fixAmut;
	//ordr
	private String ordrYr;
    private String ordrMt;
    private String mdatAmut;
    private String sumAmut;
    private String chngId;
    private String chngDate;
    private String title;
	//info
	private String ordrNo;
    private String beginDate;
    private String endDate;
    private String state;
    private String beginDate2;
    private String endDate2;
    private String state2;
	private String beginH;
    private String beginH2;
    private String endH;
    private String endH2;
	private String userId;
    private String saveType;
    private String searchType;
	//구매발주 수량, 실험단품코드
	private String ordrReqQy;
    private String mtlrCd;
    private List<Om02SubVO> saveLst;
    private String prdtName;

    public String getOrdrIdx() {
        return ordrIdx;
    }

    public void setOrdrIdx(String ordrIdx) {
        this.ordrIdx = ordrIdx;
    }

    public String getMtlrClCd() {
        return mtlrClCd;
    }

    public void setMtlrClCd(String mtlrClCd) {
        this.mtlrClCd = mtlrClCd;
    }

    public String getFixAmut() {
        return fixAmut;
    }

    public void setFixAmut(String fixAmut) {
        this.fixAmut = fixAmut;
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

    public String getMdatAmut() {
        return mdatAmut;
    }

    public void setMdatAmut(String mdatAmut) {
        this.mdatAmut = mdatAmut;
    }

    public String getSumAmut() {
        return sumAmut;
    }

    public void setSumAmut(String sumAmut) {
        this.sumAmut = sumAmut;
    }

    public String getChngId() {
        return chngId;
    }

    public void setChngId(String chngId) {
        this.chngId = chngId;
    }

    public String getChngDate() {
        return chngDate;
    }

    public void setChngDate(String chngDate) {
        this.chngDate = chngDate;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getOrdrNo() {
        return ordrNo;
    }

    public void setOrdrNo(String ordrNo) {
        this.ordrNo = ordrNo;
    }

    public String getBeginDate() {
        return beginDate;
    }

    public void setBeginDate(String beginDate) {
        this.beginDate = beginDate;
    }

    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getBeginDate2() {
        return beginDate2;
    }

    public void setBeginDate2(String beginDate2) {
        this.beginDate2 = beginDate2;
    }

    public String getEndDate2() {
        return endDate2;
    }

    public void setEndDate2(String endDate2) {
        this.endDate2 = endDate2;
    }

    public String getState2() {
        return state2;
    }

    public void setState2(String state2) {
        this.state2 = state2;
    }

    public String getBeginH() {
        return beginH;
    }

    public void setBeginH(String beginH) {
        this.beginH = beginH;
    }

    public String getBeginH2() {
        return beginH2;
    }

    public void setBeginH2(String beginH2) {
        this.beginH2 = beginH2;
    }

    public String getEndH() {
        return endH;
    }

    public void setEndH(String endH) {
        this.endH = endH;
    }

    public String getEndH2() {
        return endH2;
    }

    public void setEndH2(String endH2) {
        this.endH2 = endH2;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getSaveType() {
        return saveType;
    }

    public void setSaveType(String saveType) {
        this.saveType = saveType;
    }

    public String getSearchType() {
        return searchType;
    }

    public void setSearchType(String searchType) {
        this.searchType = searchType;
    }

    public String getOrdrReqQy() {
        return ordrReqQy;
    }

    public void setOrdrReqQy(String ordrReqQy) {
        this.ordrReqQy = ordrReqQy;
    }

    public String getMtlrCd() {
        return mtlrCd;
    }

    public void setMtlrCd(String mtlrCd) {
        this.mtlrCd = mtlrCd;
    }

    public List<Om02SubVO> getSaveLst() {
        return saveLst;
    }

    public void setSaveLst(List<Om02SubVO> saveLst) {
        this.saveLst = saveLst;
    }

    public String getPrdtName() {
        return prdtName;
    }

    public void setPrdtName(String prdtName) {
        this.prdtName = prdtName;
    }
}
