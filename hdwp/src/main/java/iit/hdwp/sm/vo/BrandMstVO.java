package iit.hdwp.sm.vo;

import iit.hdwp.cm.vo.CommonVO;

import java.util.List;

public class BrandMstVO extends CommonVO {
    private Integer brandMstCd;
    private String brofc;
    private String brandTeamSe;
    private Integer brandCd;
    private String inDt;
    private String outDt;
    private String drtoprYn;
    private String highRiskYn;
    private String delYn;

    private String banKnd;
    private String brandNm;

    private boolean banKndChange;

    private String highRiskYnS;
    List<String> highRiskCd;
    private String eduYnS;
    private String eduYn;
    private String fileId;
    private String saniGrade;
    private String saniGradeDt;
    private String saniGradeExpDt;

    public Integer getBrandMstCd() {
        return brandMstCd;
    }

    public void setBrandMstCd(Integer brandMstCd) {
        this.brandMstCd = brandMstCd;
    }

    public String getBrofc() {
        return brofc;
    }

    public void setBrofc(String brofc) {
        this.brofc = brofc;
    }

    public String getBrandTeamSe() {
        return brandTeamSe;
    }

    public void setBrandTeamSe(String brandTeamSe) {
        this.brandTeamSe = brandTeamSe;
    }

    public Integer getBrandCd() {
        return brandCd;
    }

    public void setBrandCd(Integer brandCd) {
        this.brandCd = brandCd;
    }

    public String getInDt() {
        return inDt;
    }

    public void setInDt(String inDt) {
        this.inDt = inDt;
    }

    public String getOutDt() {
        return outDt;
    }

    public void setOutDt(String outDt) {
        this.outDt = outDt;
    }

    public String getDrtoprYn() {
        return drtoprYn;
    }

    public void setDrtoprYn(String drtoprYn) {
        this.drtoprYn = drtoprYn;
    }

    public String getHighRiskYn() {
        return highRiskYn;
    }

    public void setHighRiskYn(String highRiskYn) {
        this.highRiskYn = highRiskYn;
    }

    public String getDelYn() {
        return delYn;
    }

    public void setDelYn(String delYn) {
        this.delYn = delYn;
    }

    public String getBanKnd() {
        return banKnd;
    }

    public void setBanKnd(String banKnd) {
        this.banKnd = banKnd;
    }

    public String getBrandNm() {
        return brandNm;
    }

    public void setBrandNm(String brandNm) {
        this.brandNm = brandNm;
    }

    public boolean isBanKndChange() {
        return banKndChange;
    }

    public void setBanKndChange(boolean banKndChange) {
        this.banKndChange = banKndChange;
    }

    public String getHighRiskYnS() {
        return highRiskYnS;
    }

    public void setHighRiskYnS(String highRiskYnS) {
        this.highRiskYnS = highRiskYnS;
    }

    public List<String> getHighRiskCd() {
        return highRiskCd;
    }

    public void setHighRiskCd(List<String> highRiskCd) {
        this.highRiskCd = highRiskCd;
    }

    public String getEduYnS() {
        return eduYnS;
    }

    public void setEduYnS(String eduYnS) {
        this.eduYnS = eduYnS;
    }

    public String getEduYn() {
        return eduYn;
    }

    public void setEduYn(String eduYn) {
        this.eduYn = eduYn;
    }

    @Override
    public String getFileId() {
        return fileId;
    }

    @Override
    public void setFileId(String fileId) {
        this.fileId = fileId;
    }

    public String getSaniGrade() {
        return saniGrade;
    }

    public void setSaniGrade(String saniGrade) {
        this.saniGrade = saniGrade;
    }

    public String getSaniGradeDt() {
        return saniGradeDt;
    }

    public void setSaniGradeDt(String saniGradeDt) {
        this.saniGradeDt = saniGradeDt;
    }

    public String getSaniGradeExpDt() {
        return saniGradeExpDt;
    }

    public void setSaniGradeExpDt(String saniGradeExpDt) {
        this.saniGradeExpDt = saniGradeExpDt;
    }
}
