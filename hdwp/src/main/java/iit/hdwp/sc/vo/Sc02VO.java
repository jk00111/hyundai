package iit.hdwp.sc.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc02VO extends CommonVO {
	private String diaryChckIdx;
    private String brofc;
    private String brofcNm;
    private String diaryChckDt;
    private String diaryChckId;
    private String diaryChckNm;
	private String violtFileId;
    private String managtFileId;
	private String brandMstCd;
    private String brandNm;
    private String diaryChckIem;
    private String violt;
    private String managt;
    private String tkawyState;
    private String tkawyStateNm;
	private String brandTeamNm;
    private String brandTeam;
	private String diaryChckIemNm;
    private String subject;
	private String saveType;
	private String loginBrofc;
    private String loginLabSeYn;
	private String alertCl;
	private String banKnd;
    private String banKndNm;
    private String searchDate1;
    private String searchDate2;
	private String managtId;
    private String managtNm;
    private String managtDate;
    private String drtoprYn;
	private String fileId;
    private String fileSe;
	private String labSeYn;
    private String isImageRequired;
    private String inspectionDetail;

    public String getBrandTeam() {
        return brandTeam;
    }

    public void setBrandTeam(String brandTeam) {
        this.brandTeam = brandTeam;
    }

    public String getBrofcNm() {
        return brofcNm;
    }

    public void setBrofcNm(String brofcNm) {
        this.brofcNm = brofcNm;
    }

    public String getDiaryChckIdx() {
        return diaryChckIdx;
    }

    public void setDiaryChckIdx(String diaryChckIdx) {
        this.diaryChckIdx = diaryChckIdx;
    }

    public String getBrofc() {
        return brofc;
    }

    public void setBrofc(String brofc) {
        this.brofc = brofc;
    }

    public String getDiaryChckDt() {
        return diaryChckDt;
    }

    public void setDiaryChckDt(String diaryChckDt) {
        this.diaryChckDt = diaryChckDt;
    }

    public String getDiaryChckId() {
        return diaryChckId;
    }

    public void setDiaryChckId(String diaryChckId) {
        this.diaryChckId = diaryChckId;
    }

    public String getDiaryChckNm() {
        return diaryChckNm;
    }

    public void setDiaryChckNm(String diaryChckNm) {
        this.diaryChckNm = diaryChckNm;
    }

    public String getVioltFileId() {
        return violtFileId;
    }

    public void setVioltFileId(String violtFileId) {
        this.violtFileId = violtFileId;
    }

    public String getManagtFileId() {
        return managtFileId;
    }

    public void setManagtFileId(String managtFileId) {
        this.managtFileId = managtFileId;
    }

    public String getBrandMstCd() {
        return brandMstCd;
    }

    public void setBrandMstCd(String brandMstCd) {
        this.brandMstCd = brandMstCd;
    }

    public String getBrandNm() {
        return brandNm;
    }

    public void setBrandNm(String brandNm) {
        this.brandNm = brandNm;
    }

    public String getDiaryChckIem() {
        return diaryChckIem;
    }

    public void setDiaryChckIem(String diaryChckIem) {
        this.diaryChckIem = diaryChckIem;
    }

    public String getViolt() {
        return violt;
    }

    public void setViolt(String violt) {
        this.violt = violt;
    }

    public String getManagt() {
        return managt;
    }

    public void setManagt(String managt) {
        this.managt = managt;
    }

    public String getTkawyState() {
        return tkawyState;
    }

    public void setTkawyState(String tkawyState) {
        this.tkawyState = tkawyState;
    }

    public String getTkawyStateNm() {
        return tkawyStateNm;
    }

    public void setTkawyStateNm(String tkawyStateNm) {
        this.tkawyStateNm = tkawyStateNm;
    }

    public String getBrandTeamNm() {
        return brandTeamNm;
    }

    public void setBrandTeamNm(String brandTeamNm) {
        this.brandTeamNm = brandTeamNm;
    }

    public String getDiaryChckIemNm() {
        return diaryChckIemNm;
    }

    public void setDiaryChckIemNm(String diaryChckIemNm) {
        this.diaryChckIemNm = diaryChckIemNm;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getSaveType() {
        return saveType;
    }

    public void setSaveType(String saveType) {
        this.saveType = saveType;
    }

    public String getLoginBrofc() {
        return loginBrofc;
    }

    public void setLoginBrofc(String loginBrofc) {
        this.loginBrofc = loginBrofc;
    }

    public String getLoginLabSeYn() {
        return loginLabSeYn;
    }

    public void setLoginLabSeYn(String loginLabSeYn) {
        this.loginLabSeYn = loginLabSeYn;
    }

    public String getAlertCl() {
        return alertCl;
    }

    public void setAlertCl(String alertCl) {
        this.alertCl = alertCl;
    }

    public String getBanKnd() {
        return banKnd;
    }

    public void setBanKnd(String banKnd) {
        this.banKnd = banKnd;
    }

    public String getBanKndNm() {
        return banKndNm;
    }

    public void setBanKndNm(String banKndNm) {
        this.banKndNm = banKndNm;
    }

    public String getSearchDate1() {
        return searchDate1;
    }

    public void setSearchDate1(String searchDate1) {
        this.searchDate1 = searchDate1;
    }

    public String getSearchDate2() {
        return searchDate2;
    }

    public void setSearchDate2(String searchDate2) {
        this.searchDate2 = searchDate2;
    }

    public String getManagtId() {
        return managtId;
    }

    public void setManagtId(String managtId) {
        this.managtId = managtId;
    }

    public String getManagtNm() {
        return managtNm;
    }

    public void setManagtNm(String managtNm) {
        this.managtNm = managtNm;
    }

    public String getManagtDate() {
        return managtDate;
    }

    public void setManagtDate(String managtDate) {
        this.managtDate = managtDate;
    }

    public String getDrtoprYn() {
        return drtoprYn;
    }

    public void setDrtoprYn(String drtoprYn) {
        this.drtoprYn = drtoprYn;
    }

    @Override
    public String getFileId() {
        return fileId;
    }

    @Override
    public void setFileId(String fileId) {
        this.fileId = fileId;
    }

    public String getFileSe() {
        return fileSe;
    }

    public void setFileSe(String fileSe) {
        this.fileSe = fileSe;
    }

    public String getLabSeYn() {
        return labSeYn;
    }

    public void setLabSeYn(String labSeYn) {
        this.labSeYn = labSeYn;
    }

    public String getIsImageRequired() {
        return isImageRequired;
    }

    public void setIsImageRequired(String isImageRequired) {
        this.isImageRequired = isImageRequired;
    }

    public String getInspectionDetail() {
        return inspectionDetail;
    }

    public void setInspectionDetail(String inspectionDetail) {
        this.inspectionDetail = inspectionDetail;
    }
}
