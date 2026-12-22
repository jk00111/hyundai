package iit.hdwp.sc.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import iit.hdwp.cm.vo.CommonVO;

import java.util.List;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc08VO extends CommonVO {
	private String ppmMsrIdx, brofc, diaryChckDt, diaryChckId, diaryChckNm;
	private String brandMstCd, teamSe, teamNm, kndSe, kndNm, mrrqltSe, mrrqltNm;
	private String specVal, mimmValSe, mimmValNm, resultVal, jdgSe, jdgNm;
	private String ppmMsrSeq;
    private String location;
    private String rmk;
    private String brandTeamSe;

	private String prdNm;

	private String brandCd, brandNm;
	private String banKnd, banKndNm;

	//날짜 search
	private String searchDate1, searchDate2;
	private String saveType, labSeYn;

	//추가
	private List<Sc08VO> addGridList;
	private List<Sc08VO> updateGridList;
	private List<Sc08VO> delGridList;

    public String getBrandTeamSe() {
        return brandTeamSe;
    }

    public void setBrandTeamSe(String brandTeamSe) {
        this.brandTeamSe = brandTeamSe;
    }

    public String getRmk() {
        return rmk;
    }

    public void setRmk(String rmk) {
        this.rmk = rmk;
    }

    /**
	 * @return the banKnd
	 */
	public String getBanKnd() {
		return banKnd;
	}
	/**
	 * @param banKnd the banKnd to set
	 */
	public void setBanKnd(String banKnd) {
		this.banKnd = banKnd;
	}
	/**
	 * @return the banKndNm
	 */
	public String getBanKndNm() {
		return banKndNm;
	}
	/**
	 * @param banKndNm the banKndNm to set
	 */
	public void setBanKndNm(String banKndNm) {
		this.banKndNm = banKndNm;
	}
	/**
	 * @return the labSeYn
	 */
	public String getLabSeYn() {
		return labSeYn;
	}
	/**
	 * @param labSeYn the labSeYn to set
	 */
	public void setLabSeYn(String labSeYn) {
		this.labSeYn = labSeYn;
	}
	/**
	 * @return the ppmMsrSeq
	 */
	public String getPpmMsrSeq() {
		return ppmMsrSeq;
	}
	/**
	 * @param ppmMsrSeq the ppmMsrSeq to set
	 */
	public void setPpmMsrSeq(String ppmMsrSeq) {
		this.ppmMsrSeq = ppmMsrSeq;
	}
	/**
	 * @return the prdNm
	 */
	public String getPrdNm() {
		return prdNm;
	}
	/**
	 * @param prdNm the prdNm to set
	 */
	public void setPrdNm(String prdNm) {
		this.prdNm = prdNm;
	}
	/**
	 * @return the brandCd
	 */
	public String getBrandCd() {
		return brandCd;
	}
	/**
	 * @param brandCd the brandCd to set
	 */
	public void setBrandCd(String brandCd) {
		this.brandCd = brandCd;
	}

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    /**
	 * @return the brandNm
	 */
	public String getBrandNm() {
		return brandNm;
	}
	/**
	 * @param brandNm the brandNm to set
	 */
	public void setBrandNm(String brandNm) {
		this.brandNm = brandNm;
	}
	/**
	 * @return the ppmMsrIdx
	 */
	public String getPpmMsrIdx() {
		return ppmMsrIdx;
	}
	/**
	 * @param ppmMsrIdx the ppmMsrIdx to set
	 */
	public void setPpmMsrIdx(String ppmMsrIdx) {
		this.ppmMsrIdx = ppmMsrIdx;
	}
	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}
	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
	}
	/**
	 * @return the diaryChckDt
	 */
	public String getDiaryChckDt() {
		return diaryChckDt;
	}
	/**
	 * @param diaryChckDt the diaryChckDt to set
	 */
	public void setDiaryChckDt(String diaryChckDt) {
		this.diaryChckDt = diaryChckDt;
	}
	/**
	 * @return the diaryChckId
	 */
	public String getDiaryChckId() {
		return diaryChckId;
	}
	/**
	 * @param diaryChckId the diaryChckId to set
	 */
	public void setDiaryChckId(String diaryChckId) {
		this.diaryChckId = diaryChckId;
	}
	/**
	 * @return the diaryChckNm
	 */
	public String getDiaryChckNm() {
		return diaryChckNm;
	}
	/**
	 * @param diaryChckNm the diaryChckNm to set
	 */
	public void setDiaryChckNm(String diaryChckNm) {
		this.diaryChckNm = diaryChckNm;
	}
	/**
	 * @return the brandMstCd
	 */
	public String getBrandMstCd() {
		return brandMstCd;
	}
	/**
	 * @param brandMstCd the brandMstCd to set
	 */
	public void setBrandMstCd(String brandMstCd) {
		this.brandMstCd = brandMstCd;
	}
	/**
	 * @return the teamSe
	 */
	public String getTeamSe() {
		return teamSe;
	}
	/**
	 * @param teamSe the teamSe to set
	 */
	public void setTeamSe(String teamSe) {
		this.teamSe = teamSe;
	}
	/**
	 * @return the teamNm
	 */
	public String getTeamNm() {
		return teamNm;
	}
	/**
	 * @param teamNm the teamNm to set
	 */
	public void setTeamNm(String teamNm) {
		this.teamNm = teamNm;
	}
	/**
	 * @return the kndSe
	 */
	public String getKndSe() {
		return kndSe;
	}
	/**
	 * @param kndSe the kndSe to set
	 */
	public void setKndSe(String kndSe) {
		this.kndSe = kndSe;
	}
	/**
	 * @return the kndNm
	 */
	public String getKndNm() {
		return kndNm;
	}
	/**
	 * @param kndNm the kndNm to set
	 */
	public void setKndNm(String kndNm) {
		this.kndNm = kndNm;
	}
	/**
	 * @return the mrrqltSe
	 */
	public String getMrrqltSe() {
		return mrrqltSe;
	}
	/**
	 * @param mrrqltSe the mrrqltSe to set
	 */
	public void setMrrqltSe(String mrrqltSe) {
		this.mrrqltSe = mrrqltSe;
	}
	/**
	 * @return the mrrqltNm
	 */
	public String getMrrqltNm() {
		return mrrqltNm;
	}
	/**
	 * @param mrrqltNm the mrrqltNm to set
	 */
	public void setMrrqltNm(String mrrqltNm) {
		this.mrrqltNm = mrrqltNm;
	}
	/**
	 * @return the specVal
	 */
	public String getSpecVal() {
		return specVal;
	}
	/**
	 * @param specVal the specVal to set
	 */
	public void setSpecVal(String specVal) {
		this.specVal = specVal;
	}
	/**
	 * @return the mimmValSe
	 */
	public String getMimmValSe() {
		return mimmValSe;
	}
	/**
	 * @param mimmValSe the mimmValSe to set
	 */
	public void setMimmValSe(String mimmValSe) {
		this.mimmValSe = mimmValSe;
	}
	/**
	 * @return the mimmValNm
	 */
	public String getMimmValNm() {
		return mimmValNm;
	}
	/**
	 * @param mimmValNm the mimmValNm to set
	 */
	public void setMimmValNm(String mimmValNm) {
		this.mimmValNm = mimmValNm;
	}
	/**
	 * @return the resultVal
	 */
	public String getResultVal() {
		return resultVal;
	}
	/**
	 * @param resultVal the resultVal to set
	 */
	public void setResultVal(String resultVal) {
		this.resultVal = resultVal;
	}
	/**
	 * @return the jdgSe
	 */
	public String getJdgSe() {
		return jdgSe;
	}
	/**
	 * @param jdgSe the jdgSe to set
	 */
	public void setJdgSe(String jdgSe) {
		this.jdgSe = jdgSe;
	}
	/**
	 * @return the jdgNm
	 */
	public String getJdgNm() {
		return jdgNm;
	}
	/**
	 * @param jdgNm the jdgNm to set
	 */
	public void setJdgNm(String jdgNm) {
		this.jdgNm = jdgNm;
	}
	/**
	 * @return the searchDate1
	 */
	public String getSearchDate1() {
		return searchDate1;
	}
	/**
	 * @param searchDate1 the searchDate1 to set
	 */
	public void setSearchDate1(String searchDate1) {
		this.searchDate1 = searchDate1;
	}
	/**
	 * @return the searchDate2
	 */
	public String getSearchDate2() {
		return searchDate2;
	}
	/**
	 * @param searchDate2 the searchDate2 to set
	 */
	public void setSearchDate2(String searchDate2) {
		this.searchDate2 = searchDate2;
	}
	/**
	 * @return the saveType
	 */
	public String getSaveType() {
		return saveType;
	}
	/**
	 * @param saveType the saveType to set
	 */
	public void setSaveType(String saveType) {
		this.saveType = saveType;
	}
	/**
	 * @return the addGridList
	 */
	public List<Sc08VO> getAddGridList() {
		return addGridList;
	}
	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<Sc08VO> addGridList) {
		this.addGridList = addGridList;
	}
	/**
	 * @return the updateGridList
	 */
	public List<Sc08VO> getUpdateGridList() {
		return updateGridList;
	}
	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<Sc08VO> updateGridList) {
		this.updateGridList = updateGridList;
	}
	/**
	 * @return the delGridList
	 */
	public List<Sc08VO> getDelGridList() {
		return delGridList;
	}
	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<Sc08VO> delGridList) {
		this.delGridList = delGridList;
	}
}
